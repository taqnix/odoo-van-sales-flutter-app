import 'dart:typed_data';

import '../domain/receipt_data.dart';
import '../escpos/code_page.dart';
import '../escpos/escpos.dart';
import '../escpos/paper_width.dart';
import 'print_mode.dart';
import 'receipt_raster_renderer.dart';
import 'receipt_text_layout.dart';

/// Turns a [ReceiptData] into the bytes sent to the printer: init, code page, the body in text or raster form,
/// [ReceiptData.copies] repeated with a feed and cut between them, and an optional cash drawer pulse.
class ReceiptJobBuilder {
  const ReceiptJobBuilder._();

  /// Lines fed before each cut so the cut falls below the last printed line.
  static const int cutFeedLines = 4;

  /// The complete job as one byte array.
  static Future<Uint8List> build(
    ReceiptData data, {
    required PrintMode mode,
    required PaperWidth paper,
    bool openDrawer = false,
    CodePage codePage = CodePage.cp858,
    int bandRows = 128,
  }) async {
    final chunks = await buildChunks(data, mode: mode, paper: paper, openDrawer: openDrawer, codePage: codePage, bandRows: bandRows);
    final out = BytesBuilder(copy: false);
    chunks.forEach(out.add);
    return out.toBytes();
  }

  /// The same job split into chunks a transport can pace: in raster mode the prologue, one chunk per `GS v 0` band
  /// (at most [bandRows] rows) and one per feed and cut; in text mode a single chunk.
  static Future<List<Uint8List>> buildChunks(
    ReceiptData data, {
    required PrintMode mode,
    required PaperWidth paper,
    bool openDrawer = false,
    CodePage codePage = CodePage.cp858,
    int bandRows = 128,
  }) async {
    final copies = data.copies < 1 ? 1 : data.copies;
    final head = EscPos(paper)
      ..init()
      ..setCodePage(codePage);
    if (openDrawer) head.openDrawer();

    if (mode == PrintMode.text) {
      final layout = ReceiptTextLayout(paper, codePage: codePage);
      final p = EscPos(paper, codePage: codePage)..raw(head.bytes);
      for (var i = 0; i < copies; i++) {
        layout.appendTo(p, data, copyIndex: i);
        p.cut(feedLines: cutFeedLines);
      }
      return [p.bytes];
    }

    const renderer = ReceiptRasterRenderer();
    final chunks = <Uint8List>[head.bytes];
    // Copy 0 and the "COPY" variant are rendered once each, however many copies are printed.
    final first = await renderer.render(data, paper);
    final extra = copies > 1 ? await renderer.render(data, paper, copyIndex: 1) : first;
    for (var i = 0; i < copies; i++) {
      chunks.addAll(EscPos.rasterChunks(i == 0 ? first : extra, bandRows: bandRows));
      final tail = EscPos(paper)..cut(feedLines: cutFeedLines);
      chunks.add(tail.bytes);
    }
    return chunks;
  }
}
