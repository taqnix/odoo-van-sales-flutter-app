import 'dart:typed_data';

/// A 1-bit image ready for the printer: rows packed MSB first, `1` = black (ink), each row padded with white bits
/// to a whole number of bytes.
class RasterBitmap {
  /// Wraps already packed [data]; its length must be `bytesPerRow * height`.
  RasterBitmap(this.width, this.height, this.data)
      : assert(width >= 0 && height >= 0),
        assert(data.length == ((width + 7) >> 3) * height, 'data does not match ${width}x$height');

  /// An all white bitmap.
  factory RasterBitmap.blank(int width, int height) => RasterBitmap(width, height, Uint8List(((width + 7) >> 3) * height));

  /// Width in pixels (the last byte of a row may carry white padding bits).
  final int width;

  /// Height in pixels (rows).
  final int height;

  /// Packed rows, MSB first, 1 = black.
  final Uint8List data;

  /// Bytes in one packed row.
  int get bytesPerRow => (width + 7) >> 3;

  /// True when the pixel at [x], [y] is black.
  bool isBlack(int x, int y) => (data[y * bytesPerRow + (x >> 3)] & (0x80 >> (x & 7))) != 0;

  /// Number of black pixels.
  int get blackCount {
    var count = 0;
    for (var i = 0; i < data.length; i++) {
      var v = data[i];
      while (v != 0) {
        v &= v - 1;
        count++;
      }
    }
    return count;
  }

  /// True when nothing is black.
  bool get isBlank => data.every((b) => b == 0);

  /// Rows [start] (inclusive) to [end] (exclusive) as a new bitmap.
  RasterBitmap rows(int start, int end) {
    final s = start.clamp(0, height);
    final e = end.clamp(s, height);
    return RasterBitmap(width, e - s, Uint8List.fromList(data.sublist(s * bytesPerRow, e * bytesPerRow)));
  }

  /// Stacks bitmaps of the same width on top of each other.
  static RasterBitmap vstack(List<RasterBitmap> parts) {
    if (parts.isEmpty) return RasterBitmap.blank(0, 0);
    final w = parts.first.width;
    final out = BytesBuilder(copy: false);
    var h = 0;
    for (final p in parts) {
      if (p.width != w) throw ArgumentError('all bitmaps must be $w pixels wide');
      out.add(p.data);
      h += p.height;
    }
    return RasterBitmap(w, h, out.toBytes());
  }

  /// A copy with [margin] white pixels added on every side.
  RasterBitmap withMargin(int margin) {
    if (margin <= 0) return this;
    final nw = width + 2 * margin;
    final nh = height + 2 * margin;
    final out = RasterBitmap.blank(nw, nh);
    final obpr = out.bytesPerRow;
    for (var y = 0; y < height; y++) {
      for (var x = 0; x < width; x++) {
        if (isBlack(x, y)) {
          final ox = x + margin;
          out.data[(y + margin) * obpr + (ox >> 3)] |= 0x80 >> (ox & 7);
        }
      }
    }
    return out;
  }

  /// A multi-line `#` / `.` drawing, handy in test failures.
  String toAscii() {
    final b = StringBuffer();
    for (var y = 0; y < height; y++) {
      for (var x = 0; x < width; x++) {
        b.write(isBlack(x, y) ? '#' : '.');
      }
      if (y < height - 1) b.writeln();
    }
    return b.toString();
  }
}
