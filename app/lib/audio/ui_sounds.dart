import 'audio_backend.dart';
import 'audio_data.dart';
import 'audio_rules.dart';
import 'music_manager.dart';
import 'sfx_manager.dart';
import 'summon_cues.dart';

/// Screen sounds (art/audio.md §4 UI, rewards, progression, summon, controls
/// and §5 Summon). Every call is safe before audio has started: it does
/// nothing.
class UiSounds {
  UiSounds({required this._sfx, required this._music, Schedule? schedule})
    : _schedule = schedule ?? timerSchedule;

  final SfxManager? Function() _sfx;
  final MusicManager? Function() _music;
  final Schedule _schedule;

  void _play(String id) => _sfx()?.play(id);

  // ---- UI
  void tap() => _play('ui_tap');
  void back() => _play('ui_back');
  void open() => _play('ui_open');
  void close() => _play('ui_close');
  void tab() => _play('ui_tab');
  void toggle(bool on) => _play(on ? 'ui_toggle_on' : 'ui_toggle_off');
  void popup() => _play('ui_popup');
  void error() => _play('ui_error');
  void insufficient() => _play('ui_insufficient');
  void scrollTick() => _play('ui_scroll_tick');

  /// Typewriter caption: call every 2 characters (§5 Typewriter).
  void textTick() => _play('ui_text_tick');
  void panelAdvance() => _play('ui_panel_advance');

  /// Hold-to-confirm fill; call [confirmHoldEnd] on release.
  void confirmHoldStart() => _play('ui_confirm_hold');
  void confirmHoldEnd() => _sfx()?.stopId('ui_confirm_hold');

  // ---- controls
  void nodeSelect() => _play('node_select');
  void notification() => _play('notification');
  void speedToggle() => _play('speed_toggle');
  void autoToggle() => _play('auto_toggle');

  // ---- rewards and economy
  /// Claim of a single small reward, or a large / multi reward.
  void rewardClaim({bool big = false}) =>
      _play(big ? 'reward_big' : 'reward_small');
  void badgeDot() => _play('badge_dot');
  void questComplete() => _play('quest_complete');
  void currencyTick() => _play('currency_tick');
  void currencyEnd() => _play('currency_end');
  void purchaseOk() => _play('purchase_ok');
  void loginStamp({bool day7 = false}) =>
      _play(day7 ? 'login_day7' : 'login_stamp');
  void coinPickup() => _play('coin_pickup');
  void unlock() => _play('unlock');
  void passTierUp() => _play('pass_tier_up');
  void achievement() => _play('achievement');
  void marketListed() => _play('market_listed');
  void marketSold() => _play('market_sold');

  /// Offline chest claim modal opens (sting) / the chest opens.
  void offlineRewardsOpen() =>
      _music()?.playSting(MusicIds.stingOfflineRewards);
  void offlineChestOpen() => _play('offline_chest_open');

  /// New chapter / realm unlocked.
  void realmUnlock() => _music()?.playSting(MusicIds.stingRealmUnlock);

  // ---- progression
  void levelUp() => _play('level_up');
  void evolutionBuild() => _play('evolution_build');
  void evolutionResolve() => _play('evolution_resolve');
  void ascensionBuild() => _play('ascension_build');
  void ascensionResolve() => _play('ascension_resolve');
  void gearEquip() => _play('gear_equip');
  void gearAscend() => _play('gear_ascend');
  void petFeed() => _play('pet_feed');
  void petLevel() => _play('pet_level');
  void blessingRoll() => _play('blessing_roll');

  /// Blessing lands: rarity 1 Common … 5 Mythic.
  void blessingLand(int rarity) => _play('blessing_land_${rarity.clamp(1, 5)}');

  // ---- summon (§5 Summon; honest: only after the server rolled)
  /// Every pull, identical for all tiers.
  void summonInvoke() => _play('summon_invoke');
  void summonSkip() => _play('summon_skip');
  void summonAutoTick() => _play('summon_auto_tick');
  void summonBatchSummary() => _play('summon_batch_summary');

  /// One card's reveal, one by one (no Summon Skip): the previous stinger
  /// fades over 0.15 s, then this tier's sounds. God and Primordial play
  /// their full cue sheet ([playCutscene]).
  void summonCard(
    SummonTier tier, {
    bool shiny = false,
    String? element,
    int? nameLength,
    int? stars,
  }) {
    final music = _music();
    music?.fadeRevealStings();
    if (tier.index >= SummonTier.god.index) {
      playCutscene(
        primordial: tier == SummonTier.primordial,
        shiny: shiny,
        element: element,
        nameLength: nameLength,
        stars: stars,
      );
      return;
    }
    music?.summonRevealDuck(tier);
    switch (tier) {
      case SummonTier.demigod:
        _play('summon_build_1');
        music?.revealSting(MusicIds.summonDemigod);
      case SummonTier.hero:
        _play('summon_card_settle');
        music?.revealSting(MusicIds.summonHero);
      case SummonTier.mortal:
      default:
        _play('summon_card_settle');
        music?.revealSting(MusicIds.summonMortal);
    }
    if (shiny) {
      music?.revealSting(MusicIds.summonShiny, replace: false);
      _play('summon_shiny_sparkle');
    }
  }

  /// With Summon Skip: only the rarest pull's sound, then the summary
  /// (§5 Summon).
  void summonSkipped(
    SummonTier best, {
    bool shiny = false,
    String? element,
    int? nameLength,
    int? stars,
  }) {
    if (best.index >= SummonTier.god.index) {
      playCutscene(
        primordial: best == SummonTier.primordial,
        shiny: shiny,
        element: element,
        nameLength: nameLength,
        stars: stars,
        then: summonBatchSummary,
      );
      return;
    }
    summonCard(best, shiny: shiny);
    summonBatchSummary();
  }

  /// The reveal is over (results shown): the altar returns.
  void summonRevealEnd() {
    _music()?.summonRevealEnd();
  }

  /// Plays a God / Primordial cutscene cue sheet (§5.1). The altar fades out
  /// over the first 0.6 s and `bed_in` brings it back.
  void playCutscene({
    required bool primordial,
    bool shiny = false,
    String? element,
    int? nameLength,
    int? stars,
    void Function()? then,
  }) {
    final sfx = _sfx();
    final music = _music();
    music?.summonRevealDuck(
      primordial ? SummonTier.primordial : SummonTier.god,
    );
    final sheet = cutsceneSheet(
      primordial: primordial,
      element: element,
      nameLength: nameLength,
      stars: stars,
      shiny: shiny,
    );
    var endS = 0.0;
    for (final c in sheet) {
      if (c.atS > endS) endS = c.atS;
      final at = Duration(microseconds: (c.atS * 1e6).round());
      switch (c.kind) {
        case CueKind.sfx:
          sfx?.play(
            c.id,
            gainDb: c.gainDb,
            delay: at,
            force: true,
            onPlayed: c.cutAfterS == null
                ? null
                : (r) {
                    final s = r.sound;
                    if (s == null) return;
                    _schedule(
                      Duration(microseconds: (c.cutAfterS! * 1e6).round()),
                      () => sfx.stop(
                        s,
                        fade: const Duration(
                          milliseconds: AudioRules.cueCutFadeMs,
                        ),
                      ),
                    );
                  },
          );
        case CueKind.sting:
          _schedule(at, () => music?.revealSting(c.id, replace: false));
        case CueKind.bedIn:
          _schedule(at, () => music?.bedIn());
        case CueKind.heartbeat:
          break; // No file yet (open question).
      }
    }
    if (then != null) {
      _schedule(Duration(microseconds: (endS * 1e6).round()), then);
    }
  }
}
