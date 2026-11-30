import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/painting.dart';

import '../domain/receipt_data.dart';
import '../escpos/paper_width.dart';
import '../escpos/qr_matrix.dart';
import '../escpos/raster_bitmap.dart';
import '../escpos/raster_encoder.dart';
import 'receipt_format.dart';

/// Draws a [ReceiptData] with Flutter's text engine into a 1-bit [RasterBitmap] exactly [PaperWidth.dots] pixels
/// wide: any script (Arabic is shaped and laid out right to left, the table is mirrored), the company logo, a crisp
/// QR code and a double-size total. One logical pixel is one printer dot.
///
/// Dithering: text, rules and the QR code are cut off with a plain threshold, which keeps strokes sharp (error
/// diffusion would speckle thin glyphs). Only the rows holding the logo use Floyd-Steinberg, which keeps its gray
/// levels. The threshold is deliberately high (170) so anti-aliased edges turn black: thermal heads print light.
class ReceiptRasterRenderer {
  const ReceiptRasterRenderer({
    this.fontFamily,
    this.fontFamilyFallback = const ['Roboto', 'Noto Sans', 'Noto Sans Arabic', 'Geeza Pro', 'Arial', 'Tahoma', 'sans-serif'],
    this.textThreshold = 170,
  });

  /// Primary font family; null uses the platform default font.
  final String? fontFamily;

  /// Fonts tried after the primary font.
  final List<String> fontFamilyFallback;

  /// Luminance below which text pixels print black.
  final int textThreshold;

  /// Rows rendered per GPU image; very tall receipts are drawn in slices to stay below texture size limits.
  static const int _sliceRows = 2048;

  /// Renders [data] for [paper]. [copyIndex] > 0 adds the "COPY" marker.
  Future<RasterBitmap> render(ReceiptData data, PaperWidth paper, {int copyIndex = 0}) async {
    final width = paper.dots;
    final body = paper == PaperWidth.mm58 ? 22.0 : 24.0;
    final doc = _Doc(width: width, margin: paper == PaperWidth.mm58 ? 8 : 12, rtl: data.isRtl, fonts: fontFamilyFallback, family: fontFamily, body: body);

    ui.Image? logo;
    try {
      logo = await _decodeLogo(data.logoPng, (width * 0.5).round(), (width * 0.4).round());
      _compose(doc, data, copyIndex, logo);
      final rgba = await _rasterize(doc);
      return _encode(rgba, width, doc.height, doc.ditherFrom, doc.ditherTo);
    } finally {
      logo?.dispose();
      doc.dispose();
    }
  }

  // ---------------------------------------------------------------------------------------------------------------

  Future<ui.Image?> _decodeLogo(Uint8List? png, int maxWidth, int maxHeight) async {
    if (png == null || png.isEmpty) return null;
    try {
      final probe = await ui.instantiateImageCodec(png);
      final frame = await probe.getNextFrame();
      final w = frame.image.width;
      final h = frame.image.height;
      frame.image.dispose();
      probe.dispose();
      if (w <= 0 || h <= 0) return null;
      final scale = math.min(maxWidth / w, maxHeight / h);
      final tw = math.max(1, (w * scale).round());
      final codec = await ui.instantiateImageCodec(png, targetWidth: tw);
      final scaled = await codec.getNextFrame();
      codec.dispose();
      return scaled.image;
    } catch (_) {
      return null;
    }
  }

  void _compose(_Doc d, ReceiptData data, int copyIndex, ui.Image? logo) {
    final l = data.labels;
    final body = d.body;
    final money = data.money;

    if (logo != null) {
      d.logo(logo);
      d.space(6);
    }
    d.paragraph(data.companyName, body * 1.25, _Side.center, bold: true);
    for (final t in [data.companyStreet, data.companyCity, data.companyPhone, data.companyEmail]) {
      d.paragraph(t, body * 0.9, _Side.center);
    }
    d.paragraph(ReceiptFormat.vatLine(data.vatLabel, data.vat), body * 0.9, _Side.center);
    for (final t in data.headerLines) {
      d.paragraph(t, body * 0.9, _Side.center);
    }
    d.space(6);
    d.rule(thick: true);
    d.space(6);
    d.paragraph(ReceiptFormat.title(data), body * 1.35, _Side.center, bold: true);
    for (final m in ReceiptFormat.markers(data, copyIndex)) {
      d.paragraph(m, body, _Side.center, bold: true);
    }
    d.space(4);
    d.rule();
    d.space(4);

    d.row(l.receiptNo, data.number, body);
    if (data.invoiceName.trim().isNotEmpty) d.row(l.invoiceNo, data.invoiceName.trim(), body);
    d.row(l.date, ReceiptFormat.dateTime(data.dateTime), body);
    if (data.salesman.trim().isNotEmpty) d.row(l.salesman, data.salesman.trim(), body);

    if (data.customerName.trim().isNotEmpty) {
      d.space(4);
      d.rule();
      d.space(4);
      d.row(l.customer, data.customerName.trim(), body, endBold: true);
      if (data.customerCode.trim().isNotEmpty) d.row(l.customerCode, data.customerCode.trim(), body);
      if (data.customerAddress.trim().isNotEmpty) d.paragraph(data.customerAddress.trim(), body * 0.9, _Side.start);
      final cv = ReceiptFormat.vatLine(data.vatLabel, data.customerVat);
      if (cv.isNotEmpty) d.paragraph(cv, body * 0.9, _Side.start);
    }

    // Items table: name (wrapped) on the start side, line total on the end side, the qty x price detail below.
    d.space(4);
    d.rule();
    if (data.lines.isNotEmpty) {
      d.row(l.item, l.amount, body * 0.9, startBold: true, endBold: true);
      d.rule();
    }
    d.space(4);
    for (final line in data.lines) {
      d.row(line.name, money.number(line.total), body, startBold: true);
      final detail = [
        ReceiptFormat.qtyPrice(line, money),
        if (data.showTaxColumn && line.taxPct > 0) '${l.tax} ${ReceiptFormat.pct(line.taxPct)}',
        if (line.discountPct > 0) '${l.discount} ${ReceiptFormat.pct(line.discountPct)}',
      ].join('   ');
      d.paragraph(detail, body * 0.82, _Side.start);
      if (line.note.trim().isNotEmpty) d.paragraph(line.note.trim(), body * 0.82, _Side.start);
      d.space(6);
    }
    if (data.lines.isNotEmpty) d.rule();
    d.space(4);

    if (ReceiptFormat.showTaxBreakdown(data)) {
      d.row(l.untaxed, money.number(data.untaxed), body);
      d.row(l.taxTotal, money.number(data.tax), body);
      d.space(2);
    }
    d.row(l.total, money.format(data.total), body * 1.7, startBold: true, endBold: true);
    d.space(4);

    if (data.payments.isNotEmpty) {
      d.rule();
      d.space(4);
      d.paragraph(l.payments, body, _Side.start, bold: true);
      for (final pay in data.payments) {
        d.row(pay.label, money.number(pay.amount), body);
        for (final (label, value) in ReceiptFormat.paymentDetails(pay, l)) {
          d.paragraph('$label: $value', body * 0.82, _Side.start);
        }
      }
    }
    if (data.kind != ReceiptKind.booking && (data.payments.isNotEmpty || data.paid != 0)) {
      d.row(l.paid, money.number(data.paid), body);
    }
    if (data.change > 0.000001) d.row(l.change, money.number(data.change), body);
    if (data.kind == ReceiptKind.sale && data.unpaid > 0.005) d.row(l.unpaid, money.number(data.unpaid), body);
    if (data.showBalance && data.balanceAfter != null) {
      d.space(2);
      d.row(l.balanceDue, money.number(data.balanceAfter!), body, startBold: true, endBold: true);
    }

    if (data.allocations.isNotEmpty) {
      d.space(4);
      d.rule();
      d.space(4);
      d.paragraph('${l.allocatedTo}:', body, _Side.start, bold: true);
      for (final a in data.allocations) {
        d.row(a.invoice, money.number(a.amount), body);
      }
    }
    if (data.note.trim().isNotEmpty) {
      d.space(4);
      d.paragraph(data.note.trim(), body * 0.9, _Side.start);
    }

    if (ReceiptFormat.needsSignature(data)) {
      d.space(36);
      d.rule();
      d.paragraph(l.signature, body * 0.82, _Side.center);
      d.space(26);
    }

    final qr = (data.qrPayload ?? '').trim();
    if (qr.isNotEmpty) {
      d.space(20);
      d.qr(qr);
      d.space(4);
      d.paragraph(l.scanToVerify, body * 0.82, _Side.center);
    }

    d.space(8);
    d.rule();
    d.space(4);
    for (final t in data.footerLines) {
      d.paragraph(t, body * 0.9, _Side.center);
    }
    if (!data.isTest) d.paragraph(l.thankYou, body, _Side.center, bold: true);
    d.space(24);
  }

  /// Draws the recorded operations in slices of [_sliceRows] rows and returns the RGBA pixels.
  Future<Uint8List> _rasterize(_Doc doc) async {
    final w = doc.width;
    final h = doc.height;
    final rgba = Uint8List(w * h * 4);
    for (var y0 = 0; y0 < h; y0 += _sliceRows) {
      final sh = math.min(_sliceRows, h - y0);
      final recorder = ui.PictureRecorder();
      final canvas = ui.Canvas(recorder, ui.Rect.fromLTWH(0, 0, w.toDouble(), sh.toDouble()));
      canvas.drawRect(ui.Rect.fromLTWH(0, 0, w.toDouble(), sh.toDouble()), ui.Paint()..color = const ui.Color(0xFFFFFFFF));
      canvas.translate(0, -y0.toDouble());
      doc.paintAll(canvas);
      final picture = recorder.endRecording();
      final image = await picture.toImage(w, sh);
      final bytes = await image.toByteData(format: ui.ImageByteFormat.rawRgba);
      if (bytes != null) {
        rgba.setRange(y0 * w * 4, (y0 + sh) * w * 4, bytes.buffer.asUint8List(bytes.offsetInBytes, sh * w * 4));
      }
      image.dispose();
      picture.dispose();
    }
    return rgba;
  }

  RasterBitmap _encode(Uint8List rgba, int w, int h, int? ditherFrom, int? ditherTo) {
    RasterBitmap part(int from, int to, DitherMode mode) => RasterEncoder.fromRgba(
          Uint8List.sublistView(rgba, from * w * 4, to * w * 4),
          w,
          to - from,
          mode: mode,
          threshold: textThreshold,
        );
    if (ditherFrom == null || ditherTo == null || ditherTo <= ditherFrom) return part(0, h, DitherMode.threshold);
    final from = ditherFrom.clamp(0, h);
    final to = ditherTo.clamp(from, h);
    return RasterBitmap.vstack([
      if (from > 0) part(0, from, DitherMode.threshold),
      part(from, to, DitherMode.floydSteinberg),
      if (to < h) part(to, h, DitherMode.threshold),
    ]);
  }
}

enum _Side { start, center }

/// A recorded page: text is measured immediately, drawing happens later when the canvas exists.
class _Doc {
  _Doc({required this.width, required this.margin, required this.rtl, required this.fonts, required this.body, this.family});

  final int width;
  final double margin;
  final bool rtl;
  final List<String> fonts;
  final String? family;
  final double body;

  double y = 0;
  int? ditherFrom;
  int? ditherTo;
  final List<void Function(ui.Canvas)> _ops = [];
  final List<TextPainter> _painters = [];

  double get cw => width - 2 * margin;
  int get height => (y + 1).ceil();

  void paintAll(ui.Canvas canvas) {
    for (final op in _ops) {
      op(canvas);
    }
  }

  void dispose() {
    for (final p in _painters) {
      p.dispose();
    }
  }

  void space(double h) => y += h;

  TextPainter _layout(String text, double size, {bool bold = false, double? maxWidth, TextAlign align = TextAlign.left}) {
    final tp = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: const ui.Color(0xFF000000),
          fontSize: size,
          fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
          fontFamily: family,
          fontFamilyFallback: fonts,
          height: 1.2,
        ),
      ),
      textDirection: ReceiptFormat.hasArabic(text) ? TextDirection.rtl : TextDirection.ltr,
      textAlign: align,
      textWidthBasis: TextWidthBasis.longestLine,
    )..layout(maxWidth: maxWidth ?? cw);
    _painters.add(tp);
    return tp;
  }

  void _paint(TextPainter tp, double x, double top) => _ops.add((c) => tp.paint(c, ui.Offset(x, top)));

  /// Wrapped text on one side of the page (or centered). Empty text is skipped.
  void paragraph(String text, double size, _Side side, {bool bold = false}) {
    final t = text.trim();
    if (t.isEmpty) return;
    if (side == _Side.center) {
      final tp = _layout(t, size, bold: bold, align: TextAlign.center);
      tp.layout(minWidth: cw, maxWidth: cw);
      _paint(tp, margin, y);
      y += tp.height;
      return;
    }
    final onRight = (side == _Side.start) == rtl;
    final tp = _layout(t, size, bold: bold, align: onRight ? TextAlign.right : TextAlign.left);
    tp.layout(minWidth: tp.width, maxWidth: cw);
    _paint(tp, onRight ? margin + cw - tp.width : margin, y);
    y += tp.height;
  }

  /// `start ..... end` on one line (mirrored in a right-to-left document). The end text keeps its natural width
  /// (up to 62 % of the line), the start text wraps in what remains.
  void row(String start, String end, double size, {bool startBold = false, bool endBold = false}) {
    final s = start.trim();
    final e = end.trim();
    if (s.isEmpty && e.isEmpty) return;
    if (e.isEmpty) {
      paragraph(s, size, _Side.start, bold: startBold);
      return;
    }
    const gap = 12.0;
    final endTp = _layout(e, size, bold: endBold, maxWidth: cw * 0.62, align: rtl ? TextAlign.left : TextAlign.right);
    endTp.layout(minWidth: endTp.width, maxWidth: cw * 0.62);
    final startMax = math.max(40.0, cw - endTp.width - gap);
    final startTp = _layout(s, size, bold: startBold, maxWidth: startMax, align: rtl ? TextAlign.right : TextAlign.left);
    startTp.layout(minWidth: startTp.width, maxWidth: startMax);
    final startX = rtl ? margin + cw - startTp.width : margin;
    final endX = rtl ? margin : margin + cw - endTp.width;
    _paint(startTp, startX, y);
    _paint(endTp, endX, y);
    y += math.max(startTp.height, endTp.height);
  }

  void rule({bool thick = false}) {
    final top = y.roundToDouble();
    final h = thick ? 3.0 : 1.0;
    _ops.add((c) => c.drawRect(ui.Rect.fromLTWH(margin, top, cw, h), ui.Paint()..color = const ui.Color(0xFF000000)..isAntiAlias = false));
    y = top + h + 2;
  }

  /// The logo, centered; its rows are dithered with error diffusion.
  void logo(ui.Image image) {
    final top = y.roundToDouble();
    final x = (margin + (cw - image.width) / 2).roundToDouble();
    _ops.add((c) => c.drawImage(image, ui.Offset(x, top), ui.Paint()..filterQuality = ui.FilterQuality.high));
    ditherFrom = top.floor();
    y = top + image.height;
    ditherTo = y.ceil();
  }

  /// A QR code drawn as integer-sized black squares (never anti-aliased, so every module stays sharp).
  void qr(String payload) {
    final QrMatrix matrix;
    try {
      matrix = QrMatrix.encode(payload);
    } catch (_) {
      return;
    }
    final n = matrix.size;
    final scale = (width * 0.42 / n).floor().clamp(2, 12);
    final side = n * scale;
    final x0 = (margin + (cw - side) / 2).floorToDouble();
    final y0 = y.ceilToDouble();
    final paint = ui.Paint()
      ..color = const ui.Color(0xFF000000)
      ..isAntiAlias = false;
    _ops.add((c) {
      for (var r = 0; r < n; r++) {
        var run = -1;
        for (var col = 0; col <= n; col++) {
          final dark = col < n && matrix.isDark(r, col);
          if (dark && run < 0) run = col;
          if (!dark && run >= 0) {
            c.drawRect(ui.Rect.fromLTWH(x0 + run * scale, y0 + r * scale, (col - run) * scale.toDouble(), scale.toDouble()), paint);
            run = -1;
          }
        }
      }
    });
    y = y0 + side;
  }
}
