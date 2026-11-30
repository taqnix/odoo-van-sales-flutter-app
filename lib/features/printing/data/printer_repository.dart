import 'package:drift/drift.dart';

import '../../../core/db/app_database.dart';
import '../transport/printer_device.dart';

/// The remembered Bluetooth printers (table `printers`); one of them is the default.
class PrinterRepository {
  PrinterRepository(this._db);

  final AppDatabase _db;

  PrinterDevice _device(PrinterRow r) => PrinterDevice(id: r.id, name: r.name, kind: r.kind, paperMm: r.paperMm);

  Stream<PrinterDevice?> watchDefault() =>
      (_db.select(_db.printers)..where((t) => t.isDefault.equals(true))..limit(1)).watchSingleOrNull().map((r) => r == null ? null : _device(r));

  Future<PrinterDevice?> getDefault() async {
    final r = await (_db.select(_db.printers)..where((t) => t.isDefault.equals(true))..limit(1)).getSingleOrNull();
    return r == null ? null : _device(r);
  }

  /// Remembers [device] and makes it the default printer.
  Future<void> selectDefault(PrinterDevice device, {int? paperMm}) async {
    await _db.transaction(() async {
      await _db.update(_db.printers).write(const PrintersCompanion(isDefault: Value(false)));
      await _db.into(_db.printers).insertOnConflictUpdate(PrintersCompanion.insert(
            id: device.id,
            name: Value(device.name),
            kind: Value(device.kind),
            paperMm: Value(paperMm ?? device.paperMm ?? 58),
            isDefault: const Value(true),
          ));
    });
  }

  Future<void> setPaper(int mm) => (_db.update(_db.printers)..where((t) => t.isDefault.equals(true))).write(PrintersCompanion(paperMm: Value(mm)));

  Future<void> markConnected(String id) =>
      (_db.update(_db.printers)..where((t) => t.id.equals(id))).write(PrintersCompanion(lastConnectedAt: Value(DateTime.now())));

  /// Forgets every printer ("Remove printer").
  Future<void> forgetAll() => _db.delete(_db.printers).go();
}
