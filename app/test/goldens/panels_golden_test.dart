// Golden checks for the Quests, Mail and Chat side panels, the Profile
// modal and the Helper picker against the approved mockups 14, 15, 19, 22
// and 24 (C7 §7). Method and tolerances: golden_kit.dart. Only the panel
// and card art, titles, tabs and buttons are compared: the mockups draw
// Home behind the scrim and sample text (player names, messages) the
// preview data does not copy.
@Tags(['golden'])
library;

import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/app.dart';
import 'package:pantheon_legends/core/boot.dart';
import 'package:pantheon_legends/save/player_save.dart';
import 'package:pantheon_legends/state/game.dart';
import 'package:pantheon_legends/ui/chat_panel.dart';
import 'package:pantheon_legends/ui/helper_picker.dart';
import 'package:pantheon_legends/ui/mail_panel.dart';
import 'package:pantheon_legends/ui/profile_modal.dart';
import 'package:pantheon_legends/ui/quests_panel.dart';
import 'package:pl_content/pl_content.dart';

import 'golden_kit.dart';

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

void main() {
  late Content content;
  late Strings t;

  setUpAll(() async {
    content = await Content.load((f) => File('assets/data/$f').readAsString());
    t = await Strings.load();
    await loadGoldenFonts();
  });

  Widget app(Future<Object?> Function(BuildContext) open) {
    final g = GameModel(
      content: content,
      store: MemorySaveStore(),
      save: PlayerSave()
        ..tutorial = TutorialStep.done
        ..birthYear = 1990
        ..summonerLevel = 23,
      random: math.Random(3),
    );
    return ProviderScope(
      overrides: [
        gameProvider.overrideWithValue(g),
        stringsProvider.overrideWithValue(t),
      ],
      child: PantheonLegendsApp(home: _Host(open)),
    );
  }

  testWidgets('Quests panel matches mockup 14', (tester) async {
    await checkGolden(
      tester,
      app(openQuests),
      '14-quests.png',
      'quests_14',
      const [
        Region('panel top right', 1860, 0, 60, 60),
        Region('panel bottom right', 1860, 1020, 60, 60),
        Region('title', 1116, 36, 180, 52),
        Region('tab daily', 1120, 100, 244, 60),
        Region('row 1 claim', 1664, 204, 192, 72),
        Region('bonus claim all', 1664, 896, 192, 72),
      ],
    );
  });

  testWidgets('Mail panel matches mockup 15', (tester) async {
    await checkGolden(tester, app(openMail), '15-mail.png', 'mail_15', const [
      Region('panel top right', 1860, 0, 60, 60),
      Region('title', 1116, 36, 140, 52),
      Region('open message corner', 1120, 104, 60, 60),
      Region('open claim', 1616, 300, 240, 88),
      // 'delete read': the Q70 standard button size (owner
      // 2026-12-15), not the mockup's, so it is not compared.
      // 'claim all': the Q70 standard button size (owner
      // 2026-12-15), not the mockup's, so it is not compared.
    ]);
  });

  testWidgets('Chat panel matches mockup 19', (tester) async {
    await checkGolden(tester, app(openChat), '19-chat.png', 'chat_19', const [
      Region('panel top left', 0, 0, 60, 60),
      Region('panel bottom left', 0, 1020, 60, 60),
      Region('title', 36, 36, 140, 52),
      Region('tab world', 40, 100, 376, 60),
      Region('input left', 40, 948, 60, 88),
      Region('send', 616, 948, 184, 88),
    ]);
  });

  testWidgets('Profile modal matches mockup 22', (tester) async {
    await checkGolden(
      tester,
      app(openProfile),
      '22-profile.png',
      'profile_22',
      const [
        Region('title plate', 660, 148, 600, 92),
        Region('close', 1448, 208, 80, 72),
        Region('card bottom left', 400, 844, 60, 60),
        Region('card bottom right', 1460, 844, 60, 60),
        Region('copy', 1328, 576, 128, 52),
        Region('link account', 1144, 680, 300, 88),
        Region('settings', 810, 808, 300, 76),
      ],
    );
  });

  testWidgets('Helper picker matches mockup 24', (tester) async {
    await checkGolden(
      tester,
      app((c) => openHelperPicker(c, chapter: 1, act: 3)),
      '24-helper.png',
      'helper_24',
      const [
        Region('title plate', 660, 100, 600, 92),
        Region('close', 1532, 240, 80, 72),
        Region('card bottom left', 260, 964, 60, 60),
        Region('card bottom right', 1600, 964, 60, 60),
        Region('tabs', 300, 336, 652, 60),
        Region('no helper', 592, 876, 360, 96),
        // 'fight': the Q70 standard button size (owner
        // 2026-12-15), not the mockup's, so it is not compared.
      ],
    );
  });
}
