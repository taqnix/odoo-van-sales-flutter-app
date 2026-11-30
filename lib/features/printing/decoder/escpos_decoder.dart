import 'dart:convert';
import 'dart:typed_data';

import '../escpos/code_page.dart';
import '../escpos/escpos.dart';
import '../escpos/paper_width.dart';
import '../escpos/qr_matrix.dart';
import '../escpos/raster_bitmap.dart';
import 'decoded_receipt.dart';

/// Interprets the ESC/POS subset the printing module emits (init, text, alignment, bold, underline, `GS !` size,
/// line feed, `ESC d`, code page, `GS v 0` raster, `GS ( k` QR, `GS k` barcode, `GS V` cut, `ESC p` drawer) and
/// reports what would come out of the printer. Powers the in-app receipt preview and the builder round-trip tests.
class EscPosDecoder {
  const EscPosDecoder._();

  /// Decodes [bytes] printed on [paper]. Unknown commands are skipped without failing.
  static DecodedReceipt decode(Uint8List bytes, PaperWidth paper) {
    final s = _State(bytes);
    while (s.i < bytes.length) {
      s.step();
    }
    s.flushLine(force: false);
    s.flushBitmaps();
    return DecodedReceipt(paper, s.blocks);
  }
}

class _State {
  _State(this.d);

  final Uint8List d;
  int i = 0;

  final List<DecodedBlock> blocks = [];
  final List<RasterBitmap> _bands = [];
  PrintAlign _bandAlign = PrintAlign.left;

  PrintAlign align = PrintAlign.left;
  bool bold = false;
  bool underline = false;
  int wMul = 1;
  int hMul = 1;
  int spacing = 0;
  CodePage codePage = CodePage.cp437;

  final List<int> _line = [];
  late PrintAlign _lineAlign = align;
  late bool _lineBold = bold;
  late bool _lineUnderline = underline;
  late int _lineW = wMul;
  late int _lineH = hMul;

  List<int> _qrData = const [];
  int _qrSize = 3;
  QrErrorLevel _qrLevel = QrErrorLevel.medium;

  int _at(int index) => index < d.length ? d[index] : 0;

  void step() {
    final b = d[i];
    if (b == 0x0A) {
      flushLine(force: true);
      i++;
    } else if (b == 0x1B) {
      _esc();
    } else if (b == 0x1D) {
      _gs();
    } else if (b >= 0x20) {
      flushBitmaps();
      if (_line.isEmpty) {
        _lineAlign = align;
        _lineBold = bold;
        _lineUnderline = underline;
        _lineW = wMul;
        _lineH = hMul;
      }
      _line.add(b);
      i++;
    } else {
      i++;
    }
  }

  /// Emits the pending text line. With [force] an empty line (a bare line feed) is emitted too.
  void flushLine({required bool force}) {
    if (_line.isEmpty && !force) return;
    flushBitmaps();
    if (_line.isEmpty) {
      blocks.add(DecodedTextLine(text: '', align: align, bold: bold, underline: underline, widthMul: wMul, heightMul: hMul));
    } else {
      blocks.add(DecodedTextLine(
        text: codePage.decode(_line),
        align: _lineAlign,
        bold: _lineBold,
        underline: _lineUnderline,
        widthMul: _lineW,
        heightMul: _lineH,
      ));
      _line.clear();
    }
  }

  void flushBitmaps() {
    if (_bands.isEmpty) return;
    blocks.add(DecodedBitmap(RasterBitmap.vstack(_bands), align: _bandAlign));
    _bands.clear();
  }

  void _esc() {
    final c = _at(i + 1);
    switch (c) {
      case 0x40: // ESC @
        flushLine(force: false);
        align = PrintAlign.left;
        bold = false;
        underline = false;
        wMul = hMul = 1;
        codePage = CodePage.cp437;
        i += 2;
      case 0x61: // ESC a n
        align = PrintAlign.values[_at(i + 2).clamp(0, 2)];
        i += 3;
      case 0x45: // ESC E n
        bold = (_at(i + 2) & 1) == 1;
        i += 3;
      case 0x2D: // ESC - n
        underline = (_at(i + 2) & 3) != 0;
        i += 3;
      case 0x64: // ESC d n
        flushLine(force: false);
        flushBitmaps();
        blocks.add(DecodedFeed(_at(i + 2)));
        i += 3;
      case 0x74: // ESC t n
        final n = _at(i + 2);
        codePage = CodePage.values.firstWhere((p) => p.escposNumber == n, orElse: () => CodePage.cp437);
        i += 3;
      case 0x33: // ESC 3 n
        spacing = _at(i + 2);
        i += 3;
      case 0x32: // ESC 2
        spacing = 0;
        i += 2;
      case 0x70: // ESC p m t1 t2
        flushLine(force: false);
        flushBitmaps();
        blocks.add(const DecodedDrawerPulse());
        i += 5;
      default:
        i += 2;
    }
  }

  void _gs() {
    final c = _at(i + 1);
    switch (c) {
      case 0x21: // GS ! n
        final n = _at(i + 2);
        wMul = (n >> 4) + 1;
        hMul = (n & 0x0F) + 1;
        i += 3;
      case 0x56: // GS V m [n]
        final m = _at(i + 2);
        flushLine(force: false);
        flushBitmaps();
        final functionB = m == 65 || m == 66;
        blocks.add(DecodedCut(partial: m == 1 || m == 49 || m == 66));
        i += functionB ? 4 : 3;
      case 0x76: // GS v 0 m xL xH yL yH data
        if (_at(i + 2) != 0x30) {
          i += 2;
          return;
        }
        final w = _at(i + 4) | (_at(i + 5) << 8);
        final h = _at(i + 6) | (_at(i + 7) << 8);
        final start = i + 8;
        final end = start + w * h;
        flushLine(force: false);
        if (end > d.length) {
          i = d.length;
          return;
        }
        if (_bands.isEmpty) _bandAlign = align;
        _bands.add(RasterBitmap(w * 8, h, Uint8List.fromList(d.sublist(start, end))));
        i = end;
      case 0x28: // GS ( k pL pH cn fn ...
        if (_at(i + 2) != 0x6B) {
          i += 2;
          return;
        }
        final len = _at(i + 3) | (_at(i + 4) << 8);
        final start = i + 5;
        final end = start + len;
        if (end > d.length) {
          i = d.length;
          return;
        }
        _qrCommand(d.sublist(start, end));
        i = end;
      case 0x68: // GS h n
      case 0x77: // GS w n
      case 0x48: // GS H n
        i += 3;
      case 0x6B: // GS k m ...
        _barcode();
      default:
        i += 2;
    }
  }

  void _qrCommand(List<int> p) {
    if (p.length < 2 || p[0] != 0x31) return;
    switch (p[1]) {
      case 0x43:
        _qrSize = p.length > 2 ? p[2] : 3;
      case 0x45:
        _qrLevel = QrErrorLevel.fromEscposCode(p.length > 2 ? p[2] : 49);
      case 0x50:
        _qrData = p.length > 3 ? p.sublist(3) : const [];
      case 0x51:
        flushLine(force: false);
        flushBitmaps();
        final text = utf8.decode(_qrData, allowMalformed: true);
        if (text.isEmpty) return;
        try {
          blocks.add(DecodedQr(data: text, matrix: QrMatrix.encode(text, level: _qrLevel), moduleSize: _qrSize, level: _qrLevel, align: align));
        } catch (_) {
          // Data too long for any QR version: a real printer prints nothing either.
        }
    }
  }

  void _barcode() {
    final m = _at(i + 2);
    flushLine(force: false);
    flushBitmaps();
    List<int> payload;
    if (m >= 65) {
      final n = _at(i + 3);
      payload = d.sublist(i + 4, (i + 4 + n).clamp(0, d.length));
      i += 4 + n;
    } else {
      var end = i + 3;
      while (end < d.length && d[end] != 0) {
        end++;
      }
      payload = d.sublist(i + 3, end);
      i = end + 1;
    }
    var text = ascii.decode(payload, allowInvalid: true);
    if (m == 73 && text.startsWith('{')) text = text.substring(2.clamp(0, text.length));
    blocks.add(DecodedBarcode(data: text, type: m, align: align));
  }
}
