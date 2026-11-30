import 'dart:typed_data';

import '../../../core/utils/money.dart';
import '../domain/receipt_data.dart';
import '../escpos/code_page.dart';
import '../escpos/escpos.dart';
import '../escpos/paper_width.dart';
import '../escpos/qr_matrix.dart';
import 'receipt_format.dart';

/// Lays a [ReceiptData] out as an ESC/POS text job: Font A, [PaperWidth.columns] characters per line.
///
/// Only Latin text can be printed this way: characters outside the [codePage] are folded to ASCII or become `?`
/// (customers and items in Arabic must use the raster mode). The logo is raster-only and therefore not printed here.
/// No printed line is ever wider than the paper: long texts are wrapped, amounts are right aligned with spaces.
class ReceiptTextLayout {
  const ReceiptTextLayout(this.paper, {this.codePage = CodePage.cp858});

  final PaperWidth paper;

  /// The code page selected with `ESC t` before the text.
  final CodePage codePage;

  int get _cols => paper.columns;

  /// A complete job for one copy: init, code page, body, feed and cut.
  Uint8List build(ReceiptData data, {int copyIndex = 0}) {
    final p = EscPos(paper)
      ..init()
      ..setCodePage(codePage);
    appendTo(p, data, copyIndex: copyIndex);
    p.cut(feedLines: 4);
    return p.bytes;
  }

  /// Appends the receipt body (no init, no cut) to [p]. [copyIndex] > 0 prints the "COPY" marker.
  void appendTo(EscPos p, ReceiptData data, {int copyIndex = 0}) {
    final l = data.labels;
    final money = _money(data.money);

    // Company block.
    p.align(PrintAlign.center);
    p.bold(true);
    _centered(p, data.companyName);
    p.bold(false);
    for (final t in [data.companyStreet, data.companyCity, data.companyPhone, data.companyEmail]) {
      _centered(p, t);
    }
    _centered(p, ReceiptFormat.vatLine(data.vatLabel, data.vat));
    for (final t in data.headerLines) {
      _centered(p, t);
    }
    p.align(PrintAlign.left);
    p.separator('=');

    // Title and markers.
    p.align(PrintAlign.center);
    p.bold(true);
    p.size(1, 2);
    _centered(p, ReceiptFormat.title(data));
    p.normalSize();
    for (final m in ReceiptFormat.markers(data, copyIndex)) {
      _centered(p, m);
    }
    p.bold(false);
    p.align(PrintAlign.left);
    p.separator('-');

    // Document facts.
    _kv(p, l.receiptNo, data.number);
    if (data.invoiceName.trim().isNotEmpty) _kv(p, l.invoiceNo, data.invoiceName.trim());
    _kv(p, l.date, ReceiptFormat.dateTime(data.dateTime));
    if (data.salesman.trim().isNotEmpty) _kv(p, l.salesman, data.salesman.trim());

    // Customer.
    if (data.customerName.trim().isNotEmpty) {
      p.separator('-');
      p.bold(true);
      _wrapped(p, '${l.customer}: ${data.customerName.trim()}');
      p.bold(false);
      if (data.customerCode.trim().isNotEmpty) _kv(p, l.customerCode, data.customerCode.trim());
      if (data.customerAddress.trim().isNotEmpty) _wrapped(p, data.customerAddress.trim());
      final cv = ReceiptFormat.vatLine(data.vatLabel, data.customerVat);
      if (cv.isNotEmpty) _wrapped(p, cv);
    }

    // Items.
    p.separator('-');
    for (final line in data.lines) {
      _item(p, line, data, money);
    }
    if (data.lines.isNotEmpty) p.separator('-');

    // Totals.
    if (ReceiptFormat.showTaxBreakdown(data)) {
      _kv(p, l.untaxed, money.number(data.untaxed));
      _kv(p, l.taxTotal, money.number(data.tax));
    }
    _total(p, l.total, money.format(data.total));

    // Payments.
    if (data.payments.isNotEmpty) {
      p.separator('-');
      p.bold(true);
      _wrapped(p, l.payments);
      p.bold(false);
      for (final pay in data.payments) {
        _kv(p, pay.label, money.number(pay.amount));
        for (final (label, value) in ReceiptFormat.paymentDetails(pay, l)) {
          _wrapped(p, '$label: $value', indent: 2);
        }
      }
    }
    if (data.kind != ReceiptKind.booking && (data.payments.isNotEmpty || data.paid != 0)) {
      _kv(p, l.paid, money.number(data.paid));
    }
    if (data.change > 0.000001) _kv(p, l.change, money.number(data.change));
    if (data.kind == ReceiptKind.sale && data.unpaid > 0.005) _kv(p, l.unpaid, money.number(data.unpaid));
    if (data.showBalance && data.balanceAfter != null) {
      p.bold(true);
      _kv(p, l.balanceDue, money.number(data.balanceAfter!));
      p.bold(false);
    }

    // Allocations (payment receipts).
    if (data.allocations.isNotEmpty) {
      p.separator('-');
      _wrapped(p, '${l.allocatedTo}:');
      for (final a in data.allocations) {
        _kv(p, a.invoice, money.number(a.amount));
      }
    }

    if (data.note.trim().isNotEmpty) {
      p.separator('-');
      _wrapped(p, data.note.trim());
    }

    // Signature.
    if (ReceiptFormat.needsSignature(data)) {
      p.feed(2);
      p.line('_' * _cols);
      p.align(PrintAlign.center);
      _centered(p, l.signature);
      p.align(PrintAlign.left);
      p.feed(1);
    }

    // QR.
    final qr = (data.qrPayload ?? '').trim();
    if (qr.isNotEmpty) {
      p.newline();
      p.align(PrintAlign.center);
      p.qrCode(qr, moduleSize: qrModuleSize(qr, paper));
      p.newline();
      _centered(p, l.scanToVerify);
      p.align(PrintAlign.left);
    }

    // Footer.
    p.separator('-');
    p.align(PrintAlign.center);
    for (final t in data.footerLines) {
      _centered(p, t);
    }
    if (!data.isTest) _centered(p, l.thankYou);
    p.align(PrintAlign.left);
  }

  /// Dots per module for [payload] on [paper]: as big as fits in 70 % of the width, 2..8.
  static int qrModuleSize(String payload, PaperWidth paper) {
    try {
      final n = QrMatrix.encode(payload).size;
      return (paper.dots * 0.7 / n).floor().clamp(2, 8);
    } catch (_) {
      return 4;
    }
  }

  // ---------------------------------------------------------------------------------------------------------------
  // Building blocks. Every helper sanitizes to the code page first, so string length == printed width.

  MoneyFormat _money(MoneyFormat m) {
    if (codePage.canEncode(m.symbol)) return m;
    final code = m.code.trim();
    if (code.isNotEmpty && codePage.canEncode(code)) {
      return MoneyFormat(symbol: code, symbolBefore: false, decimals: m.decimals, code: m.code);
    }
    return MoneyFormat(symbol: '', symbolBefore: true, decimals: m.decimals, code: m.code);
  }

  String _s(String text) => codePage.sanitize(text).trim();

  /// Greedy word wrap to [width] characters; words longer than [width] are split.
  static List<String> wrap(String text, int width) {
    final lines = <String>[];
    for (final paragraph in text.split('\n')) {
      var current = '';
      for (final word in paragraph.split(RegExp(r'\s+')).where((w) => w.isNotEmpty)) {
        var w = word;
        while (w.length > width) {
          if (current.isNotEmpty) {
            lines.add(current);
            current = '';
          }
          lines.add(w.substring(0, width));
          w = w.substring(width);
        }
        if (current.isEmpty) {
          current = w;
        } else if (current.length + 1 + w.length <= width) {
          current = '$current $w';
        } else {
          lines.add(current);
          current = w;
        }
      }
      if (current.isNotEmpty) lines.add(current);
    }
    return lines;
  }

  void _centered(EscPos p, String text) {
    final s = _s(text);
    if (s.isEmpty) return;
    for (final line in wrap(s, _cols)) {
      p.line(line);
    }
  }

  void _wrapped(EscPos p, String text, {int indent = 0}) {
    final s = _s(text);
    if (s.isEmpty) return;
    final pad = ' ' * indent;
    for (final line in wrap(s, _cols - indent)) {
      p.line('$pad$line');
    }
  }

  /// `label ........ value`; falls back to two lines when they do not fit side by side.
  void _kv(EscPos p, String label, String value, {int? width}) {
    final w = width ?? _cols;
    final l = _s(label);
    final v = _s(value);
    if (v.isEmpty) {
      _wrapped(p, l);
      return;
    }
    if (l.length + 1 + v.length <= w) {
      p.line('$l${' ' * (w - l.length - v.length)}$v');
      return;
    }
    for (final line in wrap(l, w)) {
      p.line(line);
    }
    for (final line in wrap(v, w)) {
      p.line('${' ' * (w - line.length)}$line');
    }
  }

  void _item(EscPos p, ReceiptLine line, ReceiptData data, MoneyFormat money) {
    p.bold(true);
    _wrapped(p, line.name);
    p.bold(false);
    var left = ReceiptFormat.qtyPrice(line, money);
    if (data.showTaxColumn && line.taxPct > 0) left = '$left  ${ReceiptFormat.pct(line.taxPct)}';
    _kv(p, left, money.number(line.total));
    if (line.discountPct > 0) _wrapped(p, '${data.labels.discount} ${ReceiptFormat.pct(line.discountPct)}', indent: 2);
    if (line.note.trim().isNotEmpty) _wrapped(p, line.note, indent: 2);
  }

  /// TOTAL in double width and height (half the columns); drops to two lines or normal size when it does not fit.
  void _total(EscPos p, String label, String amount) {
    final l = _s(label);
    final a = _s(amount);
    final half = _cols ~/ 2;
    if (a.length > half || l.length > half) {
      p.bold(true);
      _kv(p, l, a);
      p.bold(false);
      return;
    }
    p.bold(true);
    p.size(2, 2);
    if (l.length + 1 + a.length <= half) {
      p.line('$l${' ' * (half - l.length - a.length)}$a');
    } else {
      p.line(l);
      p.line('${' ' * (half - a.length)}$a');
    }
    p.normalSize();
    p.bold(false);
  }
}
