import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/core/assets/assets_manifest.g.dart';
import 'package:pantheon_legends/ui/squad_screen.dart';

void main() {
  final units =
      (jsonDecode(File('assets/data/units.json').readAsStringSync())['units']
              as List)
          .map((u) => u['id'] as String)
          .toList();

  test('every unit has the 72 px tile the roster card crops', () {
    for (final id in units) {
      expect(kAssetFiles, contains(rosterTileArt(id)), reason: id);
    }
  });

  test('shiny cards use shiny art when it exists, else the normal tile', () {
    for (final id in units) {
      final art = rosterTileArt(id, shiny: true);
      expect(kAssetFiles, contains(art), reason: id);
      final hasShiny = kAssetFiles.contains(
        'assets/ui/built/tile_${id}_shiny_72.png',
      );
      expect(art.contains('_shiny_'), hasShiny, reason: id);
    }
  });

  test('the face window stays inside the 72 px tile', () {
    expect(rosterFaceOffset.dx + 54, lessThanOrEqualTo(72));
    expect(rosterFaceOffset.dy + 50, lessThanOrEqualTo(72));
  });
}
