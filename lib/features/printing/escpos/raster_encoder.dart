import 'dart:typed_data';

import 'raster_bitmap.dart';

/// How gray levels become black or white dots.
enum DitherMode {
  /// Plain cut-off: crisp text and lines.
  threshold,

  /// Floyd-Steinberg error diffusion: best for photos and logos.
  floydSteinberg,

  /// 4x4 Bayer ordered dither: regular pattern, stable between prints.
  ordered,
}

/// Converts RGBA or luminance buffers into [RasterBitmap]s. Transparent pixels count as white paper.
class RasterEncoder {
  const RasterEncoder._();

  static const List<List<int>> _bayer4 = [
    [0, 8, 2, 10],
    [12, 4, 14, 6],
    [3, 11, 1, 9],
    [15, 7, 13, 5],
  ];

  /// 8-bit luminance of straight-alpha RGBA pixels composited over white.
  static Uint8List luminanceFromRgba(Uint8List rgba, int width, int height) {
    final lum = Uint8List(width * height);
    for (var i = 0; i < lum.length; i++) {
      final o = i * 4;
      final a = rgba[o + 3];
      final y = (rgba[o] * 299 + rgba[o + 1] * 587 + rgba[o + 2] * 114) / 1000;
      lum[i] = a == 255 ? y.round() : (y * a / 255 + 255 * (255 - a) / 255).round();
    }
    return lum;
  }

  /// Converts an RGBA buffer (`width * height * 4` bytes).
  static RasterBitmap fromRgba(
    Uint8List rgba,
    int width,
    int height, {
    DitherMode mode = DitherMode.floydSteinberg,
    int threshold = 128,
  }) =>
      fromLuminance(luminanceFromRgba(rgba, width, height), width, height, mode: mode, threshold: threshold);

  /// Converts an 8-bit luminance buffer (0 = black, 255 = white, `width * height` bytes). [threshold] is the
  /// cut-off of [DitherMode.threshold]: luminance below it prints black.
  static RasterBitmap fromLuminance(
    Uint8List lum,
    int width,
    int height, {
    DitherMode mode = DitherMode.floydSteinberg,
    int threshold = 128,
  }) {
    if (lum.length != width * height) throw ArgumentError('luminance buffer must hold ${width * height} bytes');
    final bpr = (width + 7) >> 3;
    final out = Uint8List(bpr * height);

    void setBlack(int x, int y) => out[y * bpr + (x >> 3)] |= 0x80 >> (x & 7);

    switch (mode) {
      case DitherMode.threshold:
        for (var y = 0; y < height; y++) {
          for (var x = 0; x < width; x++) {
            if (lum[y * width + x] < threshold) setBlack(x, y);
          }
        }
      case DitherMode.ordered:
        for (var y = 0; y < height; y++) {
          for (var x = 0; x < width; x++) {
            final limit = (_bayer4[y & 3][x & 3] + 0.5) * 16;
            if (lum[y * width + x] < limit) setBlack(x, y);
          }
        }
      case DitherMode.floydSteinberg:
        final work = Float32List(width * height);
        for (var i = 0; i < work.length; i++) {
          work[i] = lum[i].toDouble();
        }
        for (var y = 0; y < height; y++) {
          for (var x = 0; x < width; x++) {
            final i = y * width + x;
            final old = work[i];
            final black = old < 128;
            if (black) setBlack(x, y);
            final err = old - (black ? 0 : 255);
            if (x + 1 < width) work[i + 1] += err * 7 / 16;
            if (y + 1 < height) {
              if (x > 0) work[i + width - 1] += err * 3 / 16;
              work[i + width] += err * 5 / 16;
              if (x + 1 < width) work[i + width + 1] += err * 1 / 16;
            }
          }
        }
    }
    return RasterBitmap(width, height, out);
  }
}
