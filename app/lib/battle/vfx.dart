import 'dart:convert';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flame/cache.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/services.dart';

/// One clip of a VFX pack (`assets/vfx/<id>/pack/manifest.json`, C1 §6):
/// frames laid out in sheets of columns × rows, drawn so that `offset` is the
/// frame's top-left relative to the anchor (feet or origin).
class VfxClip {
  VfxClip({
    required this.name,
    required this.frames,
    required this.frameW,
    required this.frameH,
    required this.offsetX,
    required this.offsetY,
    required this.frameMs,
    required this.loop,
    required this.sheets,
    this.startFrame = 0,
  });

  final String name;
  final int frames;
  final int frameW;
  final int frameH;
  final int offsetX;
  final int offsetY;
  final int frameMs;
  final bool loop;
  final List<VfxSheet> sheets;

  /// Where this clip starts on the pack's shared timeline (`start_frame`):
  /// a pack's behind and front clips can begin on different frames.
  final int startFrame;

  /// Play time of one pass in ms at 1x.
  int get durationMs => frames * frameMs;

  /// The frame at [ms] into the clip, or null once a one-shot has ended.
  int? frameAt(double ms) {
    if (frames <= 0 || frameMs <= 0) return frames > 0 ? 0 : null;
    final i = ms ~/ frameMs;
    if (loop) return i % frames;
    return i < frames ? i : null;
  }

  /// This clip's frame at [ms] on the pack's shared timeline, or null
  /// when it isn't showing (before its start, or after a one-shot ends).
  /// Loops wrap on their own length.
  int? layerFrame(double ms) {
    if (frames <= 0) return null;
    if (frameMs <= 0) return 0;
    final g = ms ~/ frameMs;
    if (loop) return g % frames;
    final i = g - startFrame;
    return i >= 0 && i < frames ? i : null;
  }

  /// Frame [ms] into a flight: projectiles always cycle their frames while
  /// they fly, even when the manifest says loop: false (style §5.2:
  /// "4, looping").
  int cycleFrame(double ms) =>
      frameMs <= 0 || frames <= 1 ? 0 : (ms ~/ frameMs) % frames;

  /// End of the clip on the shared timeline, ms.
  int get endMs => (startFrame + frames) * frameMs;
}

class VfxSheet {
  VfxSheet(this.path, this.firstFrame, this.frames, this.columns);
  final String path;
  final int firstFrame;
  final int frames;
  final int columns;
}

/// A pack: its anchor and the clips the view uses.
class VfxPack {
  VfxPack(this.id, this.clips);
  final String id;
  final Map<String, VfxClip> clips;

  /// The effect without the unit sprite in it.
  VfxClip? get whole =>
      clips['whole'] ?? clips['front'] ?? clips.values.firstOrNull;

  /// Drawn under the fighters (style §5.2: packs export behind / front).
  VfxClip? get behind => clips['behind'];

  /// Drawn over the fighters: `front` when the pack splits its depth,
  /// else the whole effect.
  VfxClip? get over => clips['behind'] != null && clips['front'] != null
      ? clips['front']
      : whole;

  /// When a one-shot has fully played (ms), over every layer drawn.
  int get endMs => math.max(over?.endMs ?? 0, behind?.endMs ?? 0);

  /// The flying object of a ranged basic (vfx-list §3).
  VfxClip? get projectile => clips['part-projectile'] ?? clips['whole'];

  static VfxPack parse(String id, String dir, Map<String, dynamic> j) {
    final frameMs = (j['frame_ms'] as num?)?.toInt() ?? 0;
    final anchor = j['anchor'] as Map<String, dynamic>? ?? const {};
    final ax = (anchor['x'] as num?)?.toInt() ?? 0;
    final ay = (anchor['y'] as num?)?.toInt() ?? 0;
    final packLoop = j['loop'] as bool? ?? false;
    final clips = <String, VfxClip>{};
    for (final c in (j['clips'] as List).cast<Map<String, dynamic>>()) {
      final frame = c['frame'] as Map<String, dynamic>;
      final off = c['offset'] as Map<String, dynamic>?;
      final sheets = [
        for (final s in (c['sheets'] as List).cast<Map<String, dynamic>>())
          VfxSheet(
            '$dir/${s['file']}',
            (s['first_frame'] as num?)?.toInt() ?? 0,
            (s['frames'] as num?)?.toInt() ?? 1,
            (s['columns'] as num?)?.toInt() ?? 1,
          ),
      ];
      clips[c['name'] as String] = VfxClip(
        name: c['name'] as String,
        frames: (c['frames'] as num?)?.toInt() ?? 1,
        frameW: (frame['w'] as num).toInt(),
        frameH: (frame['h'] as num).toInt(),
        offsetX: (off?['x'] as num?)?.toInt() ?? -ax,
        offsetY: (off?['y'] as num?)?.toInt() ?? -ay,
        frameMs: frameMs,
        loop: c['loop'] as bool? ?? packLoop,
        sheets: sheets,
        startFrame: (c['start_frame'] as num?)?.toInt() ?? 0,
      );
    }
    return VfxPack(id, clips);
  }
}

/// Loads packs and their sheets on first use; drawing skips what isn't ready.
class VfxLibrary {
  VfxLibrary(this._images, {AssetBundle? bundle})
    : _bundle = bundle ?? rootBundle;

  final Images _images;
  final AssetBundle _bundle;
  final Map<String, VfxPack?> _packs = {};
  final Set<String> _loadingPacks = {};
  final Map<String, ui.Image?> _sheets = {};
  final Set<String> _loadingSheets = {};

  /// The pack for [id], or null while it loads (or if it doesn't exist).
  VfxPack? pack(String id) {
    if (_packs.containsKey(id)) return _packs[id];
    if (_loadingPacks.add(id)) _load(id);
    return null;
  }

  Future<Set<String>>? _assets;

  /// Every bundled asset path, so a pack is fetched from the one place it
  /// exists (no 404 probes on web).
  Future<Set<String>> get _assetList =>
      _assets ??= AssetManifest.loadFromAssetBundle(
        _bundle,
      ).then((m) => m.listAssets().toSet(), onError: (Object _) => <String>{});

  /// The manifest path for [id]: a full pack (`vfx/<id>/pack/manifest.json`)
  /// or a single-frame projectile (`vfx/<id>/<id>.json`).
  static List<(String dir, String file)> layouts(String id) => [
    ('vfx/$id/pack', 'manifest.json'),
    ('vfx/$id', '$id.json'),
  ];

  Future<void> _load(String id) async {
    final known = await _assetList;
    for (final (dir, file) in layouts(id)) {
      final path = 'assets/$dir/$file';
      if (known.isNotEmpty && !known.contains(path)) continue;
      try {
        final raw = await _bundle.loadString(path);
        _packs[id] = VfxPack.parse(
          id,
          dir,
          jsonDecode(raw) as Map<String, dynamic>,
        );
        return;
      } catch (_) {
        // Try the next layout.
      }
    }
    _packs[id] = null;
  }

  /// Loads [ids] and decodes every sheet they use before they're needed, so
  /// the first cast of an ultimate doesn't stall a frame on decoding.
  Future<void> warm(Iterable<String> ids) async {
    for (final id in ids.toSet()) {
      if (!_packs.containsKey(id)) {
        _loadingPacks.add(id);
        await _load(id);
      }
      final p = _packs[id];
      if (p == null) continue;
      for (final clip in p.clips.values) {
        for (final s in clip.sheets) {
          if (_sheets.containsKey(s.path)) continue;
          _loadingSheets.add(s.path);
          try {
            _sheets[s.path] = await _images.load(s.path);
          } catch (_) {
            _sheets[s.path] = null;
          }
        }
      }
    }
  }

  ui.Image? sheet(String path) {
    if (_sheets.containsKey(path)) return _sheets[path];
    if (_loadingSheets.add(path)) {
      _images
          .load(path)
          .then<void>(
            (i) => _sheets[path] = i,
            onError: (Object _) => _sheets[path] = null,
          );
    }
    return null;
  }

  /// Draws [frame] of [clip] with its anchor at ([x], [y]) in world pixels.
  void draw(
    Canvas canvas,
    VfxClip clip,
    int frame,
    double x,
    double y, {
    required Paint paint,
    bool flipX = false,
    double angle = 0,
  }) {
    VfxSheet? sh;
    for (final s in clip.sheets) {
      if (frame >= s.firstFrame && frame < s.firstFrame + s.frames) sh = s;
    }
    sh ??= clip.sheets.firstOrNull;
    if (sh == null) return;
    final img = sheet(sh.path);
    if (img == null) return;
    final local = frame - sh.firstFrame;
    final col = local % math.max(1, sh.columns);
    final row = local ~/ math.max(1, sh.columns);
    final src = Rect.fromLTWH(
      (col * clip.frameW).toDouble(),
      (row * clip.frameH).toDouble(),
      clip.frameW.toDouble(),
      clip.frameH.toDouble(),
    );
    canvas.save();
    canvas.translate(x.roundToDouble(), y.roundToDouble());
    if (angle != 0) canvas.rotate(angle);
    if (flipX) canvas.scale(-1, 1);
    final dst = Rect.fromLTWH(
      clip.offsetX.toDouble(),
      clip.offsetY.toDouble(),
      clip.frameW.toDouble(),
      clip.frameH.toDouble(),
    );
    canvas.drawImageRect(img, src, dst, paint);
    canvas.restore();
  }
}

/// A playing effect (presentation only; C2 §2).
class VfxInstance {
  VfxInstance({
    required this.packId,
    required this.x,
    required this.y,
    this.clipName,
    this.followId,
    this.loopWhile,
    this.flipX = false,
    this.delayMs = 0,
    this.toX,
    this.toY,
    this.flightMs = 0,
    this.onArrive,
    this.trail,
  });

  final String packId;
  double x;
  double y;

  /// Clip to play; null picks the pack's `whole` (or `part-projectile` for a
  /// flight).
  final String? clipName;

  /// Stays on this actor's feet while it moves (status overlays).
  final String? followId;

  /// A looping overlay plays while this holds.
  final bool Function()? loopWhile;
  final bool flipX;

  /// Battle-time ms before it starts (Aegis Storm bolts 0.2 s apart).
  double delayMs;

  /// Projectile flight: from (x, y) to (toX, toY) over [flightMs].
  final double? toX;
  final double? toY;
  final double flightMs;
  void Function()? onArrive;

  /// Colour of the short fading trail a projectile leaves (vfx-list §3:
  /// "its own short fading trail in the unit's colour").
  final Color? trail;

  double ageMs = 0;
  bool done = false;

  bool get isFlight => toX != null && toY != null && flightMs > 0;
}
