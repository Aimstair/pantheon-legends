// The Pilgrimage Pass (16), the Event (17), the Quests / Mail / Chat side
// panels (14, 15, 19) and the Helper picker (24) on the tall stage
// (handoff-check Q59, revised by the owner 2026-12-15): the UI grid is 540
// tall on every phone and 540 × aspect wide (1200 on 20:9, 960 on 16:9),
// tablets 960 wide and taller. Each screen keeps its full mockup layout
// centred, with the header across the full width and side panels on the
// real screen edge.
//
// On each size: no exceptions or overflow, the key parts on screen, every
// mockup part present at its mockup size (the parts the 432-tall pass
// shrank or dropped are back), parts side by side clear of each other,
// contained parts inside their frames, and every label on one line inside
// its button, tab or plate and centred in it (the ui-spec §9 Large-text
// step is on at 20:9). The 1200 × 540 renders go to
// test/goldens/out/<name>_tall_render.png for review against the mockups.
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
import 'package:pantheon_legends/preview/panels_preview.dart';
import 'package:pantheon_legends/preview/pass_preview.dart';
import 'package:pantheon_legends/save/player_save.dart';
import 'package:pantheon_legends/state/game.dart';
import 'package:pantheon_legends/ui/chat_panel.dart';
import 'package:pantheon_legends/ui/event_screen.dart';
import 'package:pantheon_legends/ui/helper_picker.dart';
import 'package:pantheon_legends/ui/kit.dart';
import 'package:pantheon_legends/ui/mail_panel.dart';
import 'package:pantheon_legends/ui/pass_screen.dart';
import 'package:pantheon_legends/ui/quests_panel.dart';
import 'package:pantheon_legends/ui/side_panel.dart';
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

/// A screen to check. Rects are in grid units, relative to the centred
/// 960 × 540 mockup frame (x − sideInset, y − the tablet's top margin), so
/// [size] holds mockup sizes; [edge] keys pin to the real screen edge.
typedef _Spec = ({
  String name,
  Widget? home,
  Future<Object?> Function(BuildContext)? open,
  List<String> on,
  Map<String, Size> size,
  List<(String, String)> inside,
  List<(String, String)> apart,
});

Future<void> main() async {
  // The specs read the preview data, so content loads before the tests.
  final content = await Content.load(
    (f) => File('assets/data/$f').readAsString(),
  );
  late Strings t;

  setUpAll(() async {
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
        ..offerings = 12400
        ..gold = 86100,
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

  List<_Spec> specs() {
    // The daily quests (mockup 14: five rows above the bonus card).
    final questRows = [
      for (final r in PanelsPreview(content).quests(QuestTab.daily).rows) r.id,
    ];
    final pass = PassPreview(content);
    final price = 'pass.price.${pass.product!.id}';
    final n = pass.tiers
        .firstWhere(
          (x) => x.tier >= pass.tier && x.free.isNotEmpty && x.paid.isNotEmpty,
        )
        .tier;
    return [
      (
        name: 'pass_16',
        home: const PassScreen(),
        open: null,
        on: [
          'pass.band',
          'pass.tier',
          'pass.xp_bar',
          'pass.quests',
          'pass.track',
          'pass.free.$n',
          'pass.paid.$n',
          'pass.season_unit',
          'pass.season_unit_shiny',
          'pass.perks',
          price,
        ],
        // The 432 pass cut the track to 178, the perks to 86 and the tier-50
        // portraits to 56; all are back at the mockup's size.
        size: {
          'pass.band': const Size(928, 60),
          'pass.track': const Size(640, 262),
          'pass.perks': const Size(928, 110),
          'pass.season_unit': const Size(72, 72),
          'pass.season_unit_shiny': const Size(72, 72),
          'pass.free.$n': const Size(56, 56),
          price: const Size(220, 60),
        },
        inside: [
          (price, 'pass.perks'),
          ('pass.tier', 'pass.band'),
          ('pass.xp_bar', 'pass.band'),
          ('pass.quests', 'pass.band'),
          ('pass.free.$n', 'pass.track'),
          for (var i = 0; i < 5; i++) ('pass.perk.$i', 'pass.perks'),
          ('pass.paid.$n', 'pass.track'),
        ],
        apart: [
          ('pass.band', 'pass.track'),
          ('pass.track', 'pass.perks'),
          ('pass.track', 'pass.season_unit'),
          ('pass.season_unit', 'pass.season_unit_shiny'),
          ('pass.season_unit_shiny', 'pass.perks'),
          ('pass.free.$n', 'pass.paid.$n'),
          ('pass.tier', 'pass.xp_bar'),
          ('pass.xp_bar', 'pass.quests'),
          // Each perk line clear of the next star, the next row and Unlock.
          for (var i = 0; i < 5; i++) ...[
            for (var j = 0; j < 5; j++)
              if (j != i) ('pass.perk.$i', 'pass.star.$j'),
            for (var j = i + 1; j < 5; j++) ('pass.perk.$i', 'pass.perk.$j'),
            ('pass.perk.$i', price),
          ],
        ],
      ),
      for (final tab in EventTab.values)
        () {
          final inPanel = switch (tab) {
            EventTab.milestones => [
              for (var k = 0; k < 7; k++) 'event.milestone.$k',
            ],
            EventTab.story => ['event.stage.0', 'event.stage.5'],
            EventTab.shop => ['event.shop.0', 'event.buy.0'],
          };
          return (
            name: 'event_17_${tab.name}',
            home: EventScreen(initialTab: tab) as Widget,
            open: null,
            on: [
              'event.banner',
              'event.ends',
              'event.tab.story',
              'event.tab.shop',
              'event.points',
              'event.unit_card',
              'event.unit',
              'event.earnable',
              'event.details',
              'event.panel',
              ...inPanel,
              if (tab != EventTab.shop) 'event.play',
            ],
            // The 432 pass slimmed the banner to 64 and the portrait to 72.
            size: {
              'event.banner': const Size(928, 92),
              'event.unit_card': const Size(270, 316),
              'event.panel': const Size(650, 316),
              'event.unit': const Size(96, 96),
              // Q70 standard buttons (owner 2026-12-15), not the mockup sizes.
              'event.details': const Size(140, 44),
              if (tab != EventTab.shop) 'event.play': const Size(140, 44),
            },
            inside: [
              ('event.ends', 'event.banner'),
              ('event.unit', 'event.unit_card'),
              ('event.earnable', 'event.unit_card'),
              ('event.details', 'event.unit_card'),
              for (final k in inPanel) (k, 'event.panel'),
              if (tab != EventTab.shop) ('event.play', 'event.panel'),
            ],
            apart: [
              ('event.banner', 'event.tab.story'),
              ('event.tab.story', 'event.unit_card'),
              ('event.tab.shop', 'event.points'),
              ('event.unit_card', 'event.panel'),
              ('event.unit', 'event.earnable'),
              ('event.earnable', 'event.details'),
              if (tab != EventTab.shop)
                for (final k in inPanel) (k, 'event.play'),
            ],
          );
        }(),
      (
        name: 'quests_14',
        home: null,
        open: (c) => openQuests(c),
        on: [
          'side_panel.panel',
          'quests.tab.daily',
          'quests.tab.achievements',
          'quests.reset',
          for (final r in questRows) 'quests.row.$r',
          'quests.bonus',
          'quests.claim_all',
        ],
        size: {
          'side_panel.panel': const Size(420, 540),
          'quests.bonus': const Size(380, 80),
          for (final r in questRows) 'quests.row.$r': const Size(380, 64),
        },
        inside: [
          for (final r in questRows) ('quests.row.$r', 'side_panel.panel'),
          ('quests.bonus', 'side_panel.panel'),
          ('quests.claim_all', 'quests.bonus'),
        ],
        apart: [
          ('quests.tab.daily', 'quests.tab.weekly'),
          ('quests.reset', 'quests.tab.achievements'),
          ('quests.row.${questRows.last}', 'quests.bonus'),
        ],
      ),
      (
        name: 'mail_15',
        home: null,
        open: openMail,
        on: [
          'side_panel.panel',
          'mail.unread',
          'mail.open',
          'mail.claim',
          'mail.delete_read',
          'mail.claim_all',
        ],
        size: {
          'side_panel.panel': const Size(420, 540),
          'mail.open': const Size(380, 176),
          // Q70 wide standard buttons (owner 2026-12-15).
          'mail.delete_read': const Size(170, 44),
          'mail.claim_all': const Size(170, 44),
        },
        inside: [
          ('mail.open', 'side_panel.panel'),
          ('mail.claim', 'mail.open'),
          ('mail.delete_read', 'side_panel.panel'),
          ('mail.claim_all', 'side_panel.panel'),
        ],
        apart: [
          ('mail.unread', 'mail.open'),
          ('mail.open', 'mail.delete_read'),
          ('mail.delete_read', 'mail.claim_all'),
        ],
      ),
      (
        name: 'chat_19',
        home: null,
        open: openChat,
        on: [
          'side_panel.panel',
          'chat.channel',
          'chat.tab.world',
          'chat.tab.dms',
          'chat.row.0',
          'chat.note',
          'chat.input',
          'chat.send',
        ],
        size: {
          'side_panel.panel': const Size(420, 540),
          'chat.row.0': const Size(380, 70),
          'chat.send': const Size(92, 44),
        },
        inside: [
          ('chat.channel', 'side_panel.panel'),
          ('chat.note', 'side_panel.panel'),
          ('chat.send', 'side_panel.panel'),
        ],
        apart: [
          ('chat.tab.dms', 'chat.channel'),
          ('chat.note', 'chat.input'),
          ('chat.input', 'chat.send'),
          ('chat.note', 'chat.send'),
        ],
      ),
      (
        name: 'helper_24',
        home: null,
        open: (c) => openHelperPicker(c, chapter: 1, act: 3),
        on: [
          'helper.card',
          'helper.close',
          'helper.rp',
          'helper.tab.0',
          'helper.tab.1',
          'helper.card.@0',
          'helper.card.@3',
          'helper.rules',
          'helper.fpline',
          'helper.none',
          'helper.fight',
        ],
        // The 432 pass cut the card to 394 tall and the helper cards to 61.
        size: {
          'helper.card': const Size(700, 440),
          'helper.card.@0': const Size(326, 84),
          'helper.card.@3': const Size(326, 84),
          // Q70 standard buttons (owner 2026-12-15).
          'helper.none': const Size(140, 44),
          'helper.fight': const Size(140, 44),
        },
        inside: [
          for (final k in [
            'helper.rp',
            'helper.close',
            'helper.card.@0',
            'helper.card.@3',
            'helper.rules',
            'helper.fpline',
            'helper.none',
            'helper.fight',
          ])
            (k, 'helper.card'),
        ],
        apart: [
          ('helper.tab.0', 'helper.card.@0'),
          ('helper.card.@0', 'helper.card.@2'),
          ('helper.card.@1', 'helper.card.@3'),
          ('helper.card.@2', 'helper.rules'),
          // The mockup's rules and FP boxes share 2 units; their text doesn't.
          ('helper.fpline', 'helper.none'),
          ('helper.none', 'helper.fight'),
          ('helper.rp', 'helper.close'),
        ],
      ),
    ];
  }

  for (final (label, px, dpr, gridW, gridH) in const [
    ('20x9', Size(2400, 1080), 2.625, 1200.0, 540.0), // Galaxy A73
    ('16x9', Size(1920, 1080), 2.0, 960.0, 540.0),
    ('4x3', Size(1440, 1080), 1.5, 960.0, 720.0), // tablet
  ]) {
    for (final s in specs()) {
      testWidgets('${s.name} keeps its mockup layout on $label (Q59 revised)', (
        tester,
      ) async {
        tester.view.physicalSize = px;
        tester.view.devicePixelRatio = dpr;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        final boundary = GlobalKey();
        await tester.pumpWidget(
          RepaintBoundary(
            key: boundary,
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
        final ex = tester.takeException();
        if (ex != null) {
          for (final e in find.byType(Row).evaluate()) {
            final ro = e.renderObject! as RenderFlex;
            var sum = 0.0;
            ro.visitChildren((c) => sum += (c as RenderBox).size.width);
            if (sum > ro.size.width + 0.5) {
              final txt = find
                  .descendant(
                    of: find.byWidget(e.widget),
                    matching: find.byType(RichText),
                  )
                  .evaluate()
                  .map((t) => (t.widget as RichText).text.toPlainText())
                  .join('|');
              debugPrint('OVERFLOW ${ro.size.width} < $sum: $txt');
            }
          }
        }
        expect(ex, isNull);

        // The tall grid: 540 tall on phones, 540 × aspect wide.
        final anyKey = find.byKey(ValueKey(s.on.first)).first;
        final g = UiGrid.of(tester.element(anyKey));
        expect(g.width, closeTo(gridW, 0.01));
        expect(g.height, closeTo(gridH, 0.01));
        expect(g.smallTextStep, gridW > 961);
        final u = g.scale;
        final ox = g.sideInset.roundToDouble();
        final oy = math.max(0.0, (g.height - 540) / 2).floorToDouble();

        final cards = find
            .byWidgetPredicate(
              (w) =>
                  w.key is ValueKey<String> &&
                  (w.key! as ValueKey<String>).value.startsWith('helper.card.'),
            )
            .evaluate()
            .map((e) => (e.widget.key! as ValueKey<String>).value)
            .toList();
        Rect grid(Rect r) =>
            Rect.fromLTRB(r.left / u, r.top / u, r.right / u, r.bottom / u);
        Rect rect(String k) {
          final id = k.startsWith('helper.card.@')
              ? cards[int.parse(k.substring('helper.card.@'.length))]
              : k;
          final f = find.byKey(ValueKey(id));
          expect(f, findsOneWidget, reason: '$k on ${s.name}');
          return grid(tester.getRect(f));
        }

        final screen = Rect.fromLTWH(0, 0, g.width, g.height).inflate(0.5);
        for (final k in s.on) {
          final r = rect(k);
          expect(
            screen.contains(r.topLeft) && screen.contains(r.bottomRight),
            isTrue,
            reason: '$k at $r is off the $label screen',
          );
        }
        for (final MapEntry(key: k, value: sz) in s.size.entries) {
          final r = rect(k);
          var want = sz;
          // Side panels and their lists run the grid's full height.
          if (k == 'side_panel.panel') want = Size(sz.width, g.height);
          // The Helper picker widens 30 each side with the text step.
          if (g.smallTextStep && k == 'helper.card') {
            want = Size(sz.width + 60, sz.height);
          } else if (g.smallTextStep && k.startsWith('helper.card.')) {
            want = Size(sz.width + 30, sz.height);
          }
          expect(r.width, closeTo(want.width, 0.5), reason: '$k width');
          expect(r.height, closeTo(want.height, 0.5), reason: '$k height');
        }
        for (final (a, b) in s.inside) {
          final ra = rect(a), rb = rect(b).inflate(0.5);
          expect(
            rb.contains(ra.topLeft) && rb.contains(ra.bottomRight),
            isTrue,
            reason: '$a at $ra is not inside $b at $rb',
          );
        }
        for (final (a, b) in s.apart) {
          final ra = rect(a).deflate(0.5), rb = rect(b).deflate(0.5);
          expect(ra.overlaps(rb), isFalse, reason: '$a $ra overlaps $b $rb');
        }

        if (s.name == 'event_17_shop') {
          // Item names (two lines with the text step) stay clear of the
          // buy buttons below them.
          for (var i = 0; i < 6; i++) {
            final buy = rect('event.buy.$i');
            final tile = rect('event.shop.$i');
            final names = find.descendant(
              of: find.byKey(ValueKey('event.shop.$i')),
              matching: find.byType(RichText),
            );
            for (final e in names.evaluate()) {
              final r = grid(tester.getRect(find.byWidget(e.widget).first));
              if (r.top < tile.bottom) continue; // the amount on the plate
              expect(
                r.bottom,
                lessThanOrEqualTo(buy.top - 1),
                reason: 'item $i name $r reaches its buy button $buy',
              );
            }
          }
        }

        final panel = find.byKey(const ValueKey('side_panel.panel'));
        if (panel.evaluate().isNotEmpty) {
          // Side panels sit on the real screen edge (Q59 (f)), 420 wide.
          final p = rect('side_panel.panel');
          final left = s.name == 'chat_19';
          expect(left ? p.left : p.right, closeTo(left ? 0 : g.width, 0.5));
          final scrim = rect('side_panel.scrim');
          expect(scrim.width, closeTo(g.width - sidePanelWidth, 0.5));
        } else if (s.home != null) {
          // Full screens: the 960 layout centred, the header across the
          // full width (back coin on the left edge, currency on the right).
          final band = rect(s.on.first);
          expect(band.left, closeTo(ox + 16, 0.5));
          expect(band.top, closeTo(oy + 72, 0.5));
          final coin = find.byWidgetPredicate(
            (w) => w is Kit && w.path.endsWith('coin_back.png'),
          );
          expect(grid(tester.getRect(coin)).left, closeTo(12, 0.5));
          final tablet = find.byWidgetPredicate(
            (w) => w is Kit && w.path.endsWith('tablet_282x32.png'),
          );
          expect(grid(tester.getRect(tablet)).right, closeTo(g.width - 12, 1));
          final hdr = find.byWidgetPredicate(
            (w) => w is Kit && w.path.endsWith('hdr_960x64.png'),
          );
          expect(grid(tester.getRect(hdr)).width, closeTo(g.width, 0.5));
        } else {
          // The helper card: centred on the mockup frame.
          final c = rect('helper.card');
          expect(c.left, closeTo(ox + 130 - (g.smallTextStep ? 30 : 0), 0.5));
          expect(c.top, closeTo(oy + 72, 0.5));
        }

        // Every label: one line where it was set as one, and inside and
        // centred in its button, tab or plate (rule 6), at the stepped size.
        final frames = find.byWidgetPredicate(
          (w) => w is KitButton || w is Framed,
        );
        for (final fe in frames.evaluate()) {
          final fr = grid(tester.getRect(find.byWidget(fe.widget).first));
          final texts = find.descendant(
            of: find.byWidget(fe.widget).first,
            matching: find.byType(RichText),
          );
          for (final te in texts.evaluate()) {
            final ro = te.renderObject! as RenderParagraph;
            final tr = grid(tester.getRect(find.byWidget(te.widget).first));
            final text = ro.text.toPlainText();
            expect(
              ro.getMaxIntrinsicWidth(double.infinity) <= ro.size.width + 0.5,
              isTrue,
              reason: '"$text" wraps or is cut in its frame on ${s.name}',
            );
            expect(
              fr.inflate(0.5).contains(tr.topLeft) &&
                  fr.inflate(0.5).contains(tr.bottomRight),
              isTrue,
              reason: '"$text" $tr is outside its frame $fr on ${s.name}',
            );
          }
          // The label (text and any icon beside it) centred across the
          // frame.
          final parts = [
            for (final te in texts.evaluate())
              grid(tester.getRect(find.byWidget(te.widget).first)),
            for (final ie
                in find
                    .descendant(
                      of: find.byWidget(fe.widget).first,
                      matching: find.byType(Image),
                    )
                    .evaluate())
              grid(tester.getRect(find.byWidget(ie.widget).first)),
          ].where((r) => r.width < fr.width - 4).toList();
          if (texts.evaluate().isNotEmpty) {
            final c = parts.reduce((a, b) => a.expandToInclude(b)).center;
            expect(
              (c.dx - fr.center.dx).abs(),
              lessThan(1.5),
              reason: 'the label of $fr is off centre on ${s.name}',
            );
          }
        }
        // Amounts on item-frame tiles stay on the tile.
        final tiles = [
          for (final e
              in find
                  .byWidgetPredicate(
                    (w) => w is Kit && w.path.contains('/itf_A'),
                  )
                  .evaluate())
            grid(tester.getRect(find.byWidget(e.widget).first)),
        ];
        for (final te in find.byType(RichText).evaluate()) {
          final tr = grid(tester.getRect(find.byWidget(te.widget).first));
          for (final f in tiles) {
            if (!f.contains(tr.center) || tr.height > f.height) continue;
            final text = (te.widget as RichText).text.toPlainText();
            expect(
              tr.left >= f.left - 0.5 && tr.right <= f.right + 0.5,
              isTrue,
              reason: '"$text" $tr runs off its tile $f on ${s.name}',
            );
          }
        }

        // No two labels on screen overlap (each text's laid-out box).
        final labels = <(String, Rect)>[];
        for (final te in find.byType(RichText).evaluate()) {
          final ro = te.renderObject! as RenderParagraph;
          if (!ro.hasSize || ro.size.isEmpty || !ro.attached) continue;
          var r = grid(tester.getRect(find.byWidget(te.widget).first))
              .deflate(1);
          // Only the part a scroll view's clip lets through is drawn.
          for (RenderObject? p = ro.parent; p != null; p = p.parent) {
            if (p is RenderClipRect) {
              final box = MatrixUtils.transformRect(
                p.getTransformTo(null),
                Offset.zero & p.size,
              );
              r = r.intersect(grid(box));
            }
          }
          if (r.width <= 0 || r.height <= 0 || !screen.overlaps(r)) continue;
          // The glyphs' own width, not the box a centred label sits in.
          final w = ro.getMaxIntrinsicWidth(double.infinity);
          final ink = w < r.width
              ? Rect.fromCenter(center: r.center, width: w, height: r.height)
              : r;
          labels.add((ro.text.toPlainText(), ink));
        }
        for (var i = 0; i < labels.length; i++) {
          for (var j = i + 1; j < labels.length; j++) {
            final (ta, ra) = labels[i];
            final (tb, rb) = labels[j];
            expect(
              ra.overlaps(rb),
              isFalse,
              reason: '"$ta" $ra overlaps "$tb" $rb on ${s.name} ($label)',
            );
          }
        }
        // Single-line labels anywhere (no maxLines > 1) never wrap.
        for (final te in find.byType(RichText).evaluate()) {
          final w = te.widget as RichText;
          if ((w.maxLines ?? 1) > 1 || w.softWrap == false) continue;
          final ro = te.renderObject! as RenderParagraph;
          final text = ro.text.toPlainText();
          if (w.maxLines == 2) continue;
          if (!ro.hasSize || ro.size.isEmpty) continue;
          expect(
            ro.getMaxIntrinsicWidth(double.infinity) <= ro.size.width + 0.5,
            isTrue,
            reason: '"$text" wraps on ${s.name} ($label)',
          );
        }

        if (label == '20x9') {
          final ro =
              boundary.currentContext!.findRenderObject()!
                  as RenderRepaintBoundary;
          // 1200 × 540 grid units at ×2 (the mockups' 2× scale).
          final shot = (await tester.runAsync(
            () => ro.toImage(pixelRatio: dpr * 2 * u / dpr),
          ))!;
          final png = (await tester.runAsync(
            () => shot.toByteData(format: ui.ImageByteFormat.png),
          ))!;
          final out = Directory('test/goldens/out')
            ..createSync(recursive: true);
          File('${out.path}/${s.name}_tall_render.png')
              .writeAsBytesSync(png.buffer.asUint8List());
        }
        // Let toasts and timers finish.
        await tester.pumpWidget(const SizedBox());
        await tester.pump(const Duration(seconds: 3));
      });
    }
  }
}
