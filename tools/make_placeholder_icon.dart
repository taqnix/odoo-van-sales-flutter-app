// Draws the neutral placeholder icon and splash image (a delivery van and a map pin) into assets/branding/.
// No copyrighted artwork, no external tools: pure Dart with the `image` package.
//
//   dart run tools/make_placeholder_icon.dart [--color "#0f766e"]
//
// Replace the generated PNGs with your own brand artwork (or use `tools/setup.dart --icon your.png`).

import 'dart:io';
import 'dart:math' as math;

import 'package:image/image.dart' as img;

void main(List<String> args) {
  var hex = '#0F766E';
  final i = args.indexOf('--color');
  if (i >= 0 && i + 1 < args.length) hex = args[i + 1];
  final base = int.parse(hex.replaceFirst('#', ''), radix: 16);
  final bg = img.ColorRgba8((base >> 16) & 0xFF, (base >> 8) & 0xFF, base & 0xFF, 255);

  Directory('assets/branding').createSync(recursive: true);

  // 1. Launcher icon: full-bleed background with the mark (iOS applies its own rounded mask).
  final icon = _canvas(bg, background: true, scale: 1.0);
  File('assets/branding/icon.png').writeAsBytesSync(img.encodePng(icon));

  // 2. Adaptive icon foreground (Android): transparent, mark inside the 66 % safe zone.
  final fg = _canvas(bg, background: false, scale: 0.62);
  File('assets/branding/icon_foreground.png').writeAsBytesSync(img.encodePng(fg));

  // 3. Splash: the white mark on transparent.
  final splash = _canvas(bg, background: false, scale: 0.8);
  File('assets/branding/splash.png').writeAsBytesSync(img.encodePng(img.copyResize(splash, width: 512, interpolation: img.Interpolation.average)));

  stdout.writeln('Wrote assets/branding/icon.png, icon_foreground.png and splash.png');
}

img.Image _canvas(img.ColorRgba8 bg, {required bool background, required double scale}) {
  const out = 1024;
  const ss = 2; // supersampling for smooth edges
  const size = out * ss;
  final base = img.Image(width: size, height: size, numChannels: 4);
  if (background) {
    // Soft vertical gradient: lighter at the top.
    for (var y = 0; y < size; y++) {
      final t = y / size;
      final c = img.ColorRgba8(
        (bg.r + (255 - bg.r) * 0.18 * (1 - t)).round(),
        (bg.g + (255 - bg.g) * 0.18 * (1 - t)).round(),
        (bg.b + (255 - bg.b) * 0.18 * (1 - t)).round(),
        255,
      );
      for (var x = 0; x < size; x++) {
        base.setPixel(x, y, c);
      }
    }
  }

  final white = img.ColorRgba8(255, 255, 255, 255);
  final s = size * scale / 1024.0; // drawing unit: 1024-space scaled
  final ox = (size - 1024 * s) / 2;
  final oy = (size - 1024 * s) / 2;
  int px(double v) => (ox + v * s).round();
  int py(double v) => (oy + v * s).round();
  int len(double v) => (v * s).round();
  img.Point pt(double x, double y) => img.Point(px(x), py(y));

  // --- Van layer (delivery van, side view, lower left) ---
  final wrench = img.Image(width: size, height: size, numChannels: 4);
  void box(double x1, double y1, double x2, double y2, double r) {
    img.fillPolygon(wrench, vertices: [pt(x1 + r, y1), pt(x2 - r, y1), pt(x2 - r, y2), pt(x1 + r, y2)], color: white);
    img.fillPolygon(wrench, vertices: [pt(x1, y1 + r), pt(x2, y1 + r), pt(x2, y2 - r), pt(x1, y2 - r)], color: white);
    for (final c in [(x1 + r, y1 + r), (x2 - r, y1 + r), (x1 + r, y2 - r), (x2 - r, y2 - r)]) {
      img.fillCircle(wrench, x: px(c.$1), y: py(c.$2), radius: len(r), color: white, antialias: true);
    }
  }

  box(100, 470, 640, 800, 40); // cargo box
  img.fillPolygon(wrench, vertices: [pt(600, 560), pt(790, 560), pt(925, 690), pt(940, 800), pt(600, 800)], color: white); // cab
  _clearPolygon(wrench, [pt(700, 610), pt(770, 610), pt(850, 690), pt(700, 690)]); // windscreen
  _clearPolygon(wrench, [pt(170, 560), pt(560, 560), pt(560, 600), pt(170, 600)]); // stripe on the box
  for (final cx in [290.0, 790.0]) {
    img.fillCircle(wrench, x: px(cx), y: py(800), radius: len(112), color: white, antialias: true);
    _clearCircle(wrench, px(cx), py(800), len(96)); // wheel arch gap
    img.fillCircle(wrench, x: px(cx), y: py(800), radius: len(78), color: white, antialias: true);
    _clearCircle(wrench, px(cx), py(800), len(32)); // hub
  }

  // --- Pin layer ---
  final pin = img.Image(width: size, height: size, numChannels: 4);
  const cx = 700.0, cy = 300.0, r = 175.0;
  void shape(img.Image target, double grow, img.Color color) {
    img.fillCircle(target, x: px(cx), y: py(cy), radius: len(r + grow), color: color, antialias: true);
    final h = r + grow;
    img.fillPolygon(target, vertices: [pt(cx - h * 0.87, cy + h * 0.5), pt(cx, cy + 290 + grow), pt(cx + h * 0.87, cy + h * 0.5)], color: color);
  }

  // Cut a ring around the pin out of the van, so the two shapes stay readable.
  final ring = img.Image(width: size, height: size, numChannels: 4);
  shape(ring, 30, white);
  for (var y = 0; y < size; y++) {
    for (var x = 0; x < size; x++) {
      if (ring.getPixel(x, y).a > 0) wrench.setPixelRgba(x, y, 0, 0, 0, 0);
    }
  }
  shape(pin, 0, white);
  _clearCircle(pin, px(cx), py(cy), len(72));

  img.compositeImage(base, wrench);
  img.compositeImage(base, pin);
  return img.copyResize(base, width: out, height: out, interpolation: img.Interpolation.average);
}

void _clearPolygon(img.Image image, List<img.Point> pts) {
  final minY = pts.map((p) => p.y).reduce(math.min).toInt();
  final maxY = pts.map((p) => p.y).reduce(math.max).toInt();
  final minX = pts.map((p) => p.x).reduce(math.min).toInt();
  final maxX = pts.map((p) => p.x).reduce(math.max).toInt();
  bool inside(num x, num y) {
    var c = false;
    for (var i = 0, j = pts.length - 1; i < pts.length; j = i++) {
      final xi = pts[i].x, yi = pts[i].y, xj = pts[j].x, yj = pts[j].y;
      if (((yi > y) != (yj > y)) && (x < (xj - xi) * (y - yi) / (yj - yi) + xi)) c = !c;
    }
    return c;
  }

  for (var y = math.max(0, minY); y <= math.min(image.height - 1, maxY); y++) {
    for (var x = math.max(0, minX); x <= math.min(image.width - 1, maxX); x++) {
      if (inside(x, y)) image.setPixelRgba(x, y, 0, 0, 0, 0);
    }
  }
}

void _clearCircle(img.Image image, int cx, int cy, int r) {
  for (var y = cy - r; y <= cy + r; y++) {
    for (var x = cx - r; x <= cx + r; x++) {
      if (x < 0 || y < 0 || x >= image.width || y >= image.height) continue;
      if ((x - cx) * (x - cx) + (y - cy) * (y - cy) <= r * r) image.setPixelRgba(x, y, 0, 0, 0, 0);
    }
  }
}
