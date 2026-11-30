import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:taqnix_van_sales_app/features/printing/decoder/escpos_decoder.dart';
import 'package:taqnix_van_sales_app/features/printing/domain/receipt_data.dart';
import 'package:taqnix_van_sales_app/features/printing/domain/receipt_samples.dart';
import 'package:taqnix_van_sales_app/features/printing/escpos/paper_width.dart';
import 'package:taqnix_van_sales_app/features/printing/layout/print_mode.dart';
import 'package:taqnix_van_sales_app/features/printing/transport/fake_printer_transport.dart';
import 'package:taqnix_van_sales_app/features/printing/transport/print_failure.dart';
import 'package:taqnix_van_sales_app/features/printing/transport/print_service.dart';
import 'package:taqnix_van_sales_app/features/printing/transport/printer_device.dart';
import 'package:taqnix_van_sales_app/features/printing/transport/printer_transport.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FakePrinterTransport fake;
  late PrintService service;
  late List<Duration> waits;
  late PrinterSettings settings;

  setUp(() {
    fake = FakePrinterTransport();
    waits = [];
    service = PrintService(fake, delay: (d) async => waits.add(d));
    settings = PrinterSettings(device: fake.fakeDevice, paper: PaperWidth.mm58, mode: PrintMode.text);
  });

  test('PrinterDevice json round trip', () {
    const d = PrinterDevice(id: 'AA:BB', name: 'MTP-II', kind: 'classic', paperMm: 58);
    expect(PrinterDevice.fromJson(d.toJson()), d);
    expect(PrinterDevice.fromJson(const {'id': 'x', 'name': 'y'}).kind, 'classic');
    expect(PrinterDevice.fromJson(const {'id': 'x', 'name': 'y'}).paperMm, isNull);
    expect(fake.fakeDevice.isFake, isTrue);
  });

  test('not connected: connects, sends the job once, reports the outcome', () async {
    expect(await fake.isConnected(), isFalse);
    final outcome = await service.printReceipt(ReceiptSamples.saleEnglish(), settings);
    expect(outcome.ok, isTrue);
    expect(outcome.error, isNull);
    expect(fake.connectCalls, 1);
    expect(fake.jobs.length, 1);
    expect(outcome.bytesSent, fake.jobs.single.length);
    expect(outcome.milliseconds, greaterThanOrEqualTo(0));
    final decoded = EscPosDecoder.decode(fake.lastJob, PaperWidth.mm58);
    expect(decoded.plainText, contains('Al Noor Trading LLC'));
    expect(decoded.cutCount, 1);
    // Already connected: no second connect.
    await service.printReceipt(ReceiptSamples.returnNote(), settings);
    expect(fake.connectCalls, 1);
    expect(fake.jobs.length, 2);
  });

  test('connect fails twice then works: backoff between tries', () async {
    fake.failNextConnects = 2;
    final outcome = await service.printReceipt(ReceiptSamples.saleEnglish(), settings);
    expect(outcome.ok, isTrue);
    expect(fake.connectCalls, 3);
    expect(waits.length, 2);
    expect(waits[1], greaterThan(waits[0]));
  });

  test('connect fails three times: connectFailed, nothing printed', () async {
    fake.outOfRange = true;
    final outcome = await service.printReceipt(ReceiptSamples.saleEnglish(), settings);
    expect(outcome.ok, isFalse);
    expect(outcome.error, PrintErrorCode.connectFailed);
    expect(outcome.failure!.code, PrintErrorCode.connectFailed);
    expect(fake.connectCalls, 3);
    expect(fake.jobs, isEmpty);
  });

  test('bluetooth off, permission denied, unsupported', () async {
    fake.readinessValue = TransportReadiness.bluetoothOff;
    expect((await service.printReceipt(ReceiptSamples.saleEnglish(), settings)).error, PrintErrorCode.bluetoothOff);
    fake.readinessValue = TransportReadiness.permissionDenied;
    expect((await service.printReceipt(ReceiptSamples.saleEnglish(), settings)).error, PrintErrorCode.permissionDenied);
    fake.readinessValue = TransportReadiness.unsupported;
    expect((await service.testPrint(settings)).error, PrintErrorCode.unsupported);
    expect(fake.connectCalls, 0);
    expect(fake.jobs, isEmpty);
  });

  test('no printer selected', () async {
    final outcome = await service.printReceipt(ReceiptSamples.saleEnglish(), const PrinterSettings());
    expect(outcome.error, PrintErrorCode.noPrinterSelected);
    expect(fake.connectCalls, 0);
  });

  test('write failure: one reconnect and resend succeeds', () async {
    fake.connected = true;
    fake.failNextWrites = 1;
    final outcome = await service.printReceipt(ReceiptSamples.saleEnglish(), settings);
    expect(outcome.ok, isTrue);
    expect(fake.writeCalls, 2);
    expect(fake.connectCalls, 1);
    expect(fake.disconnectCalls, 1);
    expect(fake.jobs.length, 1);
  });

  test('write fails twice: failure, no endless loop', () async {
    fake.connected = true;
    fake.failNextWrites = 2;
    final outcome = await service.printReceipt(ReceiptSamples.saleEnglish(), settings);
    expect(outcome.ok, isFalse);
    expect(outcome.error, PrintErrorCode.writeFailed);
    expect(fake.writeCalls, 2);
    expect(fake.jobs, isEmpty);
  });

  test('printer goes out of range while connected: notConnected', () async {
    fake.connected = true;
    fake.outOfRange = true;
    final outcome = await service.printReceipt(ReceiptSamples.saleEnglish(), settings);
    expect(outcome.ok, isFalse);
    expect(outcome.error, PrintErrorCode.notConnected);
    expect(fake.writeCalls, 1);
    expect(fake.connectCalls, 3, reason: 'reconnect after the failed write uses the 3 tries');
  });

  test('switching printers reconnects', () async {
    await service.printReceipt(ReceiptSamples.saleEnglish(), settings);
    const other = PrinterDevice(id: 'OTHER', name: 'Other', kind: 'fake');
    await service.printReceipt(ReceiptSamples.saleEnglish(), settings.copyWith(device: other));
    expect(fake.connectCalls, 2);
    expect(fake.current, other);
  });

  test('testPrint builds a test page in text and raster mode', () async {
    final text = await service.testPrint(settings);
    expect(text.ok, isTrue);
    expect(EscPosDecoder.decode(fake.lastJob, PaperWidth.mm58).plainText, contains('TEST PRINT'));
    expect(EscPosDecoder.decode(fake.lastJob, PaperWidth.mm58).plainText, contains('Fake Printer'));
    final raster = await service.testPrint(settings.copyWith(mode: PrintMode.raster, paper: PaperWidth.mm80), labels: ReceiptLabels.arabic, languageCode: 'ar');
    expect(raster.ok, isTrue);
    final decoded = EscPosDecoder.decode(fake.lastJob, PaperWidth.mm80);
    expect(decoded.bitmaps.single.bitmap.width, 576);
  });

  test('drawer setting reaches the job; printBytes sends raw bytes', () async {
    await service.printReceipt(ReceiptSamples.saleEnglish(), settings.copyWith(openDrawer: true));
    expect(EscPosDecoder.decode(fake.lastJob, PaperWidth.mm58).drawerPulses, 1);
    final raw = Uint8List.fromList([1, 2, 3]);
    expect((await service.printBytes(raw, settings)).ok, isTrue);
    expect(fake.lastJob, raw);
  });

  test('file sink writes every job', () async {
    final dir = await Directory.systemTemp.createTemp('print_sink');
    addTearDown(() => dir.delete(recursive: true));
    final sinkFake = FakePrinterTransport(sinkDirectory: dir);
    final s = PrintService(sinkFake, delay: (_) async {});
    await s.printReceipt(ReceiptSamples.saleEnglish(), settings);
    await s.printReceipt(ReceiptSamples.returnNote(), settings);
    final files = dir.listSync().map((f) => f.path.split('/').last).toList()..sort();
    expect(files, ['job_001.bin', 'job_002.bin']);
    expect(File('${dir.path}/job_001.bin').readAsBytesSync(), sinkFake.jobs.first);
  });
}
