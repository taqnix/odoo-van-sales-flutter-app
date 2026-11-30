import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../decoder/decoded_receipt.dart';
import '../escpos/escpos.dart';
import '../escpos/paper_width.dart';
import '../escpos/raster_bitmap.dart';

/// A thermal paper sheet showing what a printer would print: monospace text on the paper's column grid, 1-bit
/// bitmaps scaled with nearest-neighbour filtering (crisp black on white), QR codes, cut marks, a torn zig-zag
/// bottom edge and a soft shadow. 58 mm paper is drawn proportionally narrower than 80 mm (384 : 576 dots).
///
/// The widget holds no text of its own, so it needs no localization.
class ReceiptPaperView extends StatefulWidget {
  const ReceiptPaperView(this.receipt, this.paper, {super.key, this.width});

  /// The decoded print job to show (`EscPosDecoder.decode`).
  final DecodedReceipt receipt;
  final PaperWidth paper;

  /// Sheet width in logical pixels. Default: 0.6 logical pixels per printer dot, limited to the available width.
  final double? width;

  /// Printer dots per logical pixel of the default width.
  static const double defaultScale = 0.6;

  @override
  State<ReceiptPaperView> createState() => _ReceiptPaperViewState();
}

class _ReceiptPaperViewState extends State<ReceiptPaperView> {
  static const Color _ink = Color(0xFF16181A);
  static const double _lineDots = 30;
  static const double _cellDots = 12;

  final Map<DecodedBlock, ui.Image> _images = {};
  int _generation = 0;

  @override
  void initState() {
    super.initState();
    unawaited(_loadImages());
  }

  @override
  void didUpdateWidget(ReceiptPaperView old) {
    super.didUpdateWidget(old);
    if (!identical(old.receipt, widget.receipt)) unawaited(_loadImages());
  }

  @override
  void dispose() {
    _generation++;
    _disposeImages(_images.values.toList());
    super.dispose();
  }

  void _disposeImages(List<ui.Image> images) {
    for (final i in images) {
      i.dispose();
    }
  }

  Future<void> _loadImages() async {
    final generation = ++_generation;
    final loaded = <DecodedBlock, ui.Image>{};
    for (final block in widget.receipt.blocks) {
      if (block is DecodedBitmap) {
        loaded[block] = await _toImage(block.bitmap.width, block.bitmap.height, _bitmapPixels(block.bitmap));
      } else if (block is DecodedQr) {
        final n = block.matrix.size;
        final pixels = Uint8List(n * n * 4);
        for (var r = 0; r < n; r++) {
          for (var c = 0; c < n; c++) {
            _setPixel(pixels, (r * n + c) * 4, block.matrix.isDark(r, c));
          }
        }
        loaded[block] = await _toImage(n, n, pixels);
      }
    }
    if (!mounted || generation != _generation) {
      _disposeImages(loaded.values.toList());
      return;
    }
    final old = _images.values.toList();
    setState(() {
      _images
        ..clear()
        ..addAll(loaded);
    });
    _disposeImages(old);
  }

  static void _setPixel(Uint8List px, int o, bool black) {
    final v = black ? 0x11 : 0xFF;
    px[o] = v;
    px[o + 1] = v;
    px[o + 2] = v;
    px[o + 3] = 0xFF;
  }

  static Uint8List _bitmapPixels(RasterBitmap bm) {
    final px = Uint8List(bm.width * bm.height * 4);
    for (var y = 0; y < bm.height; y++) {
      for (var x = 0; x < bm.width; x++) {
        _setPixel(px, (y * bm.width + x) * 4, bm.isBlack(x, y));
      }
    }
    return px;
  }

  static Future<ui.Image> _toImage(int w, int h, Uint8List pixels) {
    final completer = Completer<ui.Image>();
    ui.decodeImageFromPixels(pixels, w, h, ui.PixelFormat.rgba8888, completer.complete);
    return completer.future;
  }

  @override
  Widget build(BuildContext context) {
    final paper = widget.paper;
    return LayoutBuilder(builder: (context, constraints) {
      final available = constraints.maxWidth.isFinite ? constraints.maxWidth : 360.0;
      final sheetWidth = widget.width ?? (paper.dots * ReceiptPaperView.defaultScale).clamp(0.0, available).toDouble();
      final pad = sheetWidth * 0.05;
      final contentWidth = sheetWidth - 2 * pad;
      final scale = contentWidth / paper.dots;
      const tooth = 7.0;

      return Center(
        child: SizedBox(
          width: sheetWidth,
          child: PhysicalShape(
            clipper: const _TornEdgeClipper(depth: tooth),
            color: Colors.white,
            elevation: 4,
            shadowColor: Colors.black54,
            child: Padding(
              padding: EdgeInsets.fromLTRB(pad, pad * 1.2, pad, pad * 1.2 + tooth),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [for (final block in widget.receipt.blocks) _block(block, contentWidth, scale)],
              ),
            ),
          ),
        ),
      );
    });
  }

  Alignment _alignment(PrintAlign a) => switch (a) {
        PrintAlign.left => Alignment.centerLeft,
        PrintAlign.center => Alignment.center,
        PrintAlign.right => Alignment.centerRight,
      };

  Widget _block(DecodedBlock block, double contentWidth, double scale) {
    switch (block) {
      case DecodedTextLine():
        return _textLine(block, contentWidth, scale);
      case DecodedFeed():
        return SizedBox(height: block.lines * _lineDots * scale);
      case DecodedBitmap():
        final image = _images[block];
        final w = block.bitmap.width * scale;
        final h = block.bitmap.height * scale;
        return Align(
          alignment: _alignment(block.align),
          child: SizedBox(
            width: w,
            height: h,
            child: image == null ? null : RawImage(image: image, width: w, height: h, fit: BoxFit.fill, filterQuality: FilterQuality.none),
          ),
        );
      case DecodedQr():
        final image = _images[block];
        final side = block.dots * scale;
        return Align(
          alignment: _alignment(block.align),
          child: SizedBox(
            width: side,
            height: side,
            child: image == null ? null : RawImage(image: image, width: side, height: side, fit: BoxFit.fill, filterQuality: FilterQuality.none),
          ),
        );
      case DecodedBarcode():
        return Align(
          alignment: _alignment(block.align),
          child: Text(block.data, style: TextStyle(fontFamily: 'monospace', fontSize: _cellDots * scale / 0.6, color: _ink, letterSpacing: 2)),
        );
      case DecodedCut():
        return SizedBox(height: 26 * scale + 10, child: CustomPaint(painter: _CutMarkPainter(), size: Size(contentWidth, 26 * scale + 10)));
      case DecodedDrawerPulse():
        return const SizedBox.shrink();
    }
  }

  Widget _textLine(DecodedTextLine line, double contentWidth, double scale) {
    final cell = _cellDots * scale;
    final text = line.text.trimRight();
    final height = _lineDots * scale * line.heightMul;
    if (text.isEmpty) return SizedBox(height: height);
    return Align(
      alignment: _alignment(line.align),
      child: SizedBox(
        width: text.length * cell * line.widthMul,
        height: height,
        // BoxFit.fill pins every character to its printer cell whatever monospace font the platform provides.
        child: FittedBox(
          fit: BoxFit.fill,
          child: Text(
            text,
            softWrap: false,
            maxLines: 1,
            style: TextStyle(
              fontFamily: 'monospace',
              fontFamilyFallback: const ['Menlo', 'Courier New', 'Courier', 'Roboto Mono', 'DejaVu Sans Mono'],
              fontSize: cell / 0.6,
              height: 1.2,
              color: _ink,
              fontWeight: line.bold ? FontWeight.w800 : FontWeight.w500,
              decoration: line.underline ? TextDecoration.underline : TextDecoration.none,
            ),
          ),
        ),
      ),
    );
  }
}

/// Clips the sheet with a saw-tooth bottom edge, like paper torn off at the printer's blade.
class _TornEdgeClipper extends CustomClipper<Path> {
  const _TornEdgeClipper({required this.depth});

  final double depth;

  @override
  Path getClip(Size size) {
    final path = Path()..moveTo(0, 0);
    path.lineTo(size.width, 0);
    path.lineTo(size.width, size.height - depth);
    final teeth = (size.width / 9).round().clamp(4, 200);
    final step = size.width / teeth;
    for (var i = 0; i < teeth; i++) {
      final xRight = size.width - i * step;
      path.lineTo(xRight - step / 2, size.height);
      path.lineTo(xRight - step, size.height - depth);
    }
    path.close();
    return path;
  }

  @override
  bool shouldReclip(_TornEdgeClipper old) => old.depth != depth;
}

/// A dashed horizontal line where the printer cut the paper.
class _CutMarkPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF9AA0A6)
      ..strokeWidth = 1;
    final y = size.height / 2;
    for (double x = 0; x < size.width; x += 10) {
      canvas.drawLine(Offset(x, y), Offset(x + 5, y), paint);
    }
  }

  @override
  bool shouldRepaint(_CutMarkPainter old) => false;
}
