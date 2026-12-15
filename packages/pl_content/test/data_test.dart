// T-DATA-* (C7 §2) on the typed models. The full port of the Python
// validator (schemas, art files, string keys, T-DATA-6) is in
// tools/test/data_test.dart; these checks prove the typed content agrees.
import 'package:pl_content/pl_content.dart';
import 'package:test/test.dart';

import 'support.dart';

/// Items a purchase may never grant: Fate Threads, Essence, eggs, Raid
/// Tickets and every evolution material (C3 §2, GDD §8, C5 §2).
const _firewall = {
  'fate_thread', 'essence', 'egg', 'raid_ticket', 'sigil', 'relic', //
  'crest', 'dust', 'core', 'event_relic',
};

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  test('T-DATA-1 every file names its schema and data version', () {
    final semver = RegExp(r'^\d+\.\d+\.\d+$');
    c.toJson().forEach((file, json) {
      expect(json[r'$schema'], 'schemas/$file.schema.json', reason: file);
      expect(json['data_version'], matches(semver), reason: file);
    });
  });

  group('T-DATA-2 references resolve', () {
    test('evolution links', () {
      for (final u in c.units.units) {
        if (u.evolvesTo != null) {
          expect(c.unitById[u.evolvesTo]?.evolvedFrom, u.id, reason: u.id);
        }
        if (u.evolvedFrom != null) {
          expect(c.unitById[u.evolvedFrom]?.evolvesTo, u.id, reason: u.id);
          expect(u.evolved, isTrue, reason: u.id);
        }
      }
      for (final e in c.evolutions.evolutions) {
        expect(c.unitById[e.from], isNotNull, reason: e.from);
        expect(c.unitById[e.to]?.tier, e.toTier, reason: e.to);
        expect(c.evolutions.lines, contains(e.line));
      }
    });

    test('bosses, unlocks and chapters', () {
      for (final u in c.units.units.where((u) => u.unlock != null)) {
        expect(c.bossById[u.unlock!.boss]?.unlocksUnit, u.id, reason: u.id);
      }
      for (final ch in c.stages.chapters) {
        expect(c.bossById[ch.act5Boss], isNotNull, reason: ch.act5Boss);
        expect(c.bossById[ch.act10Boss], isNotNull, reason: ch.act10Boss);
        expect(c.evolutions.lines, containsAll(ch.legendLines));
      }
      for (final r in c.stages.raids) {
        expect(c.bossById[r.boss]?.raid, r.id, reason: r.id);
        expect(c.gear.sets[r.set]?.raid, r.id, reason: r.set);
      }
    });

    test('every wave slot names a known enemy or boss', () {
      final waves = [
        ...c.waves.acts.expand((a) => a.waves),
        ...c.stages.legend.stages.expand((s) => s.waves),
        ...c.stages.tutorial.coldOpen.waves,
      ];
      for (final s in waves.expand((w) => w.slots)) {
        expect(
          (s.enemy == null) != (s.boss == null),
          isTrue,
          reason: 'slot has exactly one of enemy, boss',
        );
        if (s.enemy != null) expect(c.enemyById[s.enemy], isNotNull);
        if (s.boss != null) expect(c.bossById[s.boss], isNotNull);
        if (s.eliteSkill != null) {
          expect(c.enemies.eliteSkills.keys, contains(s.eliteSkill));
        }
      }
      for (final ch in c.stages.infinite.perChapter.values) {
        for (final id in ch.enemies) {
          expect(c.enemyById[id], isNotNull, reason: id);
        }
        for (final id in ch.bossPool) {
          expect(c.bossById[id], isNotNull, reason: id);
        }
      }
      for (final e in c.enemies.enemies) {
        expect(c.enemies.archetypes.keys, contains(e.archetype));
      }
    });

    test('pools, eggs, squads and cosmetics name known units', () {
      final unitIds = {
        ...c.gacha.pools.launchGods,
        ...c.gacha.pools.tutorialDemigods,
        ...?c.gacha.banners.featured.rotation,
        ...c.stages.tutorial.coldOpen.squad.units.values,
        ...c.rewards.pass.seasons.values.map((s) => s.unit),
        ...c.shop.skins.values.map((s) => s.unit),
      };
      for (final id in unitIds) {
        expect(c.unitById[id], isNotNull, reason: id);
      }
      for (final egg in c.pets.eggs.values) {
        for (final id in egg.pets.keys) {
          expect(c.petById[id], isNotNull, reason: id);
        }
      }
      for (final s in c.rewards.pass.seasons.values) {
        expect(c.shop.skins.keys, contains(s.skin));
      }
    });
  });

  group('T-DATA-3 rates, odds and weights sum to 1', () {
    void sumsToOne(Iterable<double> xs, String what) =>
        expect(xs.fold(0.0, (a, b) => a + b), closeTo(1, 1e-9), reason: what);

    test(
      'summon tier rates',
      () => sumsToOne(c.gacha.tierRates.values, 'tiers'),
    );
    test(
      'Blessing rarity odds',
      () => sumsToOne(c.blessings.rules.rarityOdds.values, 'rarity'),
    );
    test('egg weights', () {
      c.pets.eggs.forEach((id, egg) => sumsToOne(egg.pets.values, id));
    });
  });

  test('T-DATA-4 counts', () {
    final summonable = c.units.units.where((u) => u.summonable).toList();
    expect(c.units.units, hasLength(39));
    expect(summonable, hasLength(24));
    expect(summonable.where((u) => u.tier == 4), hasLength(8));
    expect(summonable.where((u) => u.tier == 5), hasLength(4));
    expect(c.waves.acts, hasLength(40));
    expect(c.waves.acts.map((a) => a.waves.length).toSet(), {15});
    expect(c.evolutions.evolutions, hasLength(13));
  });

  group('T-DATA-5 currency firewall', () {
    test('no product grants an earned-only firewall item', () {
      for (final p in c.shop.products) {
        for (final g in p.grants) {
          expect(_firewall, isNot(contains(g.item)), reason: p.id);
        }
      }
    });

    test('Offerings are sold only in the pl_offerings_* packs', () {
      for (final p in c.shop.products) {
        if (p.grants.any((g) => g.item == 'offerings')) {
          expect(p.id, startsWith('pl_offerings_'));
        }
      }
    });

    test('no paid pass tier grants a firewall item', () {
      for (final t in c.rewards.pass.tiers) {
        for (final g in t.paid) {
          expect(_firewall, isNot(contains(g.item)), reason: 'tier ${t.tier}');
        }
      }
    });

    test('the firewall items really are earned-only in items.json', () {
      for (final id in _firewall) {
        expect(c.items.items[id]?.wall, Wall.earned, reason: id);
      }
    });
  });
}
