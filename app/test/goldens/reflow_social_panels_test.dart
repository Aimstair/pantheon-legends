// Social, Profile, Login rewards, the update modals and the account-link prompt under the
// Q59 scale model (handoff-check Q59): the UI grid is 960 wide and 432
// (20:9), 443 (19.5:9), 540 (16:9) or 720 (4:3) tall. On each the screen
// must lay out without overflow or exceptions, every key part must lie
// inside the grid, and parts that sit side by side or stacked must not
// overlap. At 540 the goldens (panels_golden_test, preview_screens_golden_
// test) hold each screen to its mockup; here the 432 renders go to
// test/goldens/out/<name>_432_render.png for review.
@Tags(['golden'])
library;

import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/app.dart';
import 'package:pantheon_legends/core/boot.dart';
import 'package:pantheon_legends/save/player_save.dart';
import 'package:pantheon_legends/state/game.dart';
import 'package:pantheon_legends/ui/kit.dart';
import 'package:pantheon_legends/ui/login_screen.dart';
import 'package:pantheon_legends/ui/profile_modal.dart';
import 'package:pantheon_legends/ui/side_panel.dart';
import 'package:pantheon_legends/ui/social_screen.dart';
import 'package:pantheon_legends/ui/update_modals.dart';
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart' show Slot;

import 'golden_kit.dart' show loadGoldenFonts;

class _Host extends StatefulWidget {
  const _Host(this.open);
  final Future<Object?> Function(BuildContext) open;

  @override
  State<_Host> createState() => _HostState();
}

class _HostState extends State<_Host> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => widget.open(context));
  }

  @override
  Widget build(BuildContext context) =>
      const ColoredBox(color: Color(0xFF151A33), child: SizedBox.expand());
}

/// A screen to check: how to open it, the keys that must lie on the grid,
/// groups of keys that must not overlap each other, and containers whose
/// listed parts must lie inside them.
typedef _Spec = ({
  String name,
  Future<Object?> Function(BuildContext)? open,
  Widget? home,
  List<String> onGrid,
  List<List<String>> disjoint,
  Map<String, List<String>> inside,
});

void main() {
  late Content content;
  late Strings t;

  setUpAll(() async {
    content = await Content.load((f) => File('assets/data/$f').readAsString());
    t = await Strings.load();
    await loadGoldenFonts();
  });

  GameModel game() {
    final g = GameModel(
      content: content,
      store: MemorySaveStore(),
      save: PlayerSave()
        ..tutorial = TutorialStep.done
        ..birthYear = 1990
        ..summonerLevel = 23
        ..chapter = 1
        ..act = 3
        ..offerings = 12400,
      random: math.Random(3),
    );
    for (final (i, id) in ['zeus', 'hoplite', 'heracles', 'odysseus'].indexed) {
      g.s.roster.add(OwnedUnit(iid: i + 1, unitId: id, level: 30, stars: 1));
    }
    g.s.squad[Slot.bl] = 1;
    g.s.squad[Slot.br] = 2;
    g.s.squad[Slot.fl] = 3;
    g.s.squad[Slot.fr] = 4;
    g.s.nextIid = 5;
    return g;
  }

  final specs = <_Spec>[
    (
      name: 'social_18',
      open: null,
      home: const SocialScreen(),
      onGrid: [
        'social.left',
        'social.list',
        'social.shop',
        'social.tab.4',
        'social.dm.0',
      ],
      disjoint: [
        [
          'social.code',
          'social.copy',
          'social.note',
          'social.statrow.friends',
          'social.statrow.fp',
          'social.statrow.lent',
          'social.statrow.support',
          'social.shop',
        ],
        ['social.invite', 'social.note'],
        ['social.tab.0', 'social.left', 'social.list'],
      ],
      inside: {
        'social.left': [
          'social.code',
          'social.copy',
          'social.invite',
          'social.note',
          'social.statrow.support',
          'social.shop',
        ],
        'social.list': ['social.list_title', 'social.dm.0', 'social.remove.0'],
      },
    ),
    // Quests, Mail and Chat (14, 15, 19) moved to the tall stage (Q59
    // revised): tall_pass_event_panels_test.dart.
    (
      name: 'profile_22',
      open: openProfile,
      home: null,
      onGrid: ['profile.card', 'profile.close', 'profile.settings'],
      disjoint: [
        [
          'profile.stat.power',
          'profile.stat.story',
          'profile.stat.collection',
          'profile.stat.support',
          'profile.copy',
          'profile.link',
          'profile.settings',
        ],
        ['profile.rename', 'profile.link'],
      ],
      inside: {
        'profile.card': [
          'profile.stat.power',
          'profile.stat.support',
          'profile.rename',
          'profile.copy',
          'profile.link',
          'profile.settings',
        ],
      },
    ),
    // The Helper picker (24) too.
    (
      name: 'login_13',
      open: (c) => showLoginRewards(c, t: t, content: content),
      home: null,
      onGrid: ['login.day.1', 'login.day.7', 'login.claim'],
      disjoint: [
        ['login.day.1', 'login.claim'],
        ['login.day.3', 'login.day.4', 'login.claim'],
      ],
      inside: {},
    ),
    (
      name: 'update_30',
      open: (c) => showUpdateRequired(c, t: t, required: '1.4.0'),
      home: null,
      onGrid: ['update.go'],
      disjoint: [],
      inside: {},
    ),
    (
      name: 'update_31',
      open: (c) => showUpdateAvailable(c, t: t),
      home: null,
      onGrid: ['update.later', 'update.go'],
      disjoint: [
        ['update.later', 'update.go'],
      ],
      inside: {},
    ),
    (
      name: 'account_link',
      open: (c) => showAccountLink(c, t: t),
      home: null,
      onGrid: ['account.later', 'account.link'],
      disjoint: [
        ['account.later', 'account.link'],
      ],
      inside: {},
    ),
  ];

  for (final (label, px, dpr, gridH) in const [
    ('432', Size(2400, 1080), 2.5, 432.0), // 20:9, Galaxy A73
    ('443', Size(2340, 1080), 2.4375, 443.0769), // 19.5:9
    ('540', Size(1920, 1080), 2.0, 540.0), // 16:9
    ('720', Size(1440, 1080), 1.5, 720.0), // 4:3 tablet
  ]) {
    for (final s in specs) {
      testWidgets('${s.name} fits a 960 × $label grid (Q59)', (tester) async {
        tester.view.physicalSize = px;
        tester.view.devicePixelRatio = dpr;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        final key = GlobalKey();
        await tester.pumpWidget(
          RepaintBoundary(
            key: key,
            child: ProviderScope(
              overrides: [
                gameProvider.overrideWithValue(game()),
                stringsProvider.overrideWithValue(t),
              ],
              child: PantheonLegendsApp(home: s.home ?? _Host(s.open!)),
            ),
          ),
        );
        for (var round = 0; round < 3; round++) {
          await tester.runAsync(() async {
            for (final e in find.byType(Image).evaluate()) {
              await precacheImage((e.widget as Image).image, e);
            }
            await Future<void>.delayed(const Duration(milliseconds: 100));
          });
          await tester.pump(const Duration(milliseconds: 300));
        }
        expect(tester.takeException(), isNull);

        final logical = px / dpr;
        final u = logical.width / 960; // logical px per grid unit
        expect(logical.height / u, closeTo(gridH, 1e-3));

        // Helper cards are keyed by id; '@n' picks the n-th on screen.
        final cards = find
            .byWidgetPredicate(
              (w) =>
                  w.key is ValueKey<String> &&
                  (w.key! as ValueKey<String>).value.startsWith('helper.card.'),
            )
            .evaluate()
            .map((e) => (e.widget.key! as ValueKey<String>).value)
            .toList();
        Rect rect(String k) {
          final id = k.startsWith('helper.card.@')
              ? cards[int.parse(k.substring('helper.card.@'.length))]
              : k;
          final f = find.byKey(ValueKey(id));
          expect(f, findsOneWidget, reason: '$k on ${s.name}');
          final r = tester.getRect(f);
          return Rect.fromLTRB(
            r.left / u,
            r.top / u,
            r.right / u,
            r.bottom / u,
          );
        }

        final grid = Rect.fromLTWH(0, 0, 960, gridH).inflate(0.5);
        for (final k in s.onGrid) {
          final r = rect(k);
          expect(
            grid.contains(r.topLeft) && grid.contains(r.bottomRight),
            isTrue,
            reason: '$k at $r is off the 960 × $label grid',
          );
        }
        for (final group in s.disjoint) {
          for (var i = 0; i < group.length; i++) {
            for (var j = i + 1; j < group.length; j++) {
              final a = rect(group[i]), b = rect(group[j]);
              final o = a.intersect(b);
              expect(
                o.width <= 0.5 || o.height <= 0.5,
                isTrue,
                reason: '${group[i]} $a overlaps ${group[j]} $b',
              );
            }
          }
        }
        for (final MapEntry(key: box, value: parts) in s.inside.entries) {
          final b = rect(box).inflate(0.5);
          for (final k in parts) {
            final r = rect(k);
            expect(
              b.contains(r.topLeft) && b.contains(r.bottomRight),
              isTrue,
              reason: '$k at $r is outside $box $b',
            );
          }
        }
        // Side panels run the grid's full height.
        if (find
            .byKey(const ValueKey('side_panel.panel'))
            .evaluate()
            .isNotEmpty) {
          final p = rect('side_panel.panel');
          expect(p.height, closeTo(gridH, 0.01));
          expect(p.width, closeTo(sidePanelWidth, 0.01));
        }
        // The UiGrid below the stage is the Q59 grid.
        final anyKey = find.byKey(ValueKey(s.onGrid.first));
        final g = UiGrid.of(tester.element(anyKey));
        expect(g.width, closeTo(960, 1e-6));
        expect(g.height, closeTo(gridH, 1e-3));

        if (label == '432') {
          final boundary =
              key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
          final shot = (await tester.runAsync(
            () => boundary.toImage(pixelRatio: dpr),
          ))!;
          final png = (await tester.runAsync(
            () => shot.toByteData(format: ui.ImageByteFormat.png),
          ))!;
          final out = Directory('test/goldens/out')
            ..createSync(recursive: true);
          File('${out.path}/${s.name}_432_render.png')
              .writeAsBytesSync(png.buffer.asUint8List());
        }
      });
    }
  }
}
