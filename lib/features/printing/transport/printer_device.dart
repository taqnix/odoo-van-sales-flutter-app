/// A Bluetooth printer the app can print to.
class PrinterDevice {
  const PrinterDevice({required this.id, required this.name, this.kind = 'classic', this.paperMm});

  /// Classic Bluetooth printers (Android SPP).
  static const String kindClassic = 'classic';

  /// Bluetooth Low Energy printers (the only kind iOS can reach).
  static const String kindBle = 'ble';

  /// The in-memory printer used by tests, previews and the simulator.
  static const String kindFake = 'fake';

  /// MAC address (Android classic) or UUID (iOS / BLE).
  final String id;
  final String name;

  /// `classic`, `ble` or `fake`.
  final String kind;

  /// The paper width chosen for this printer (58 or 80), when known.
  final int? paperMm;

  bool get isFake => kind == kindFake;

  PrinterDevice copyWith({String? name, int? paperMm}) =>
      PrinterDevice(id: id, name: name ?? this.name, kind: kind, paperMm: paperMm ?? this.paperMm);

  Map<String, Object?> toJson() => {'id': id, 'name': name, 'kind': kind, if (paperMm != null) 'paper_mm': paperMm};

  factory PrinterDevice.fromJson(Map<String, Object?> json) {
    final mm = json['paper_mm'];
    return PrinterDevice(
      id: (json['id'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      kind: (json['kind'] ?? kindClassic).toString(),
      paperMm: mm is num ? mm.toInt() : int.tryParse('$mm'),
    );
  }

  @override
  bool operator ==(Object other) => other is PrinterDevice && other.id == id && other.name == name && other.kind == kind && other.paperMm == paperMm;

  @override
  int get hashCode => Object.hash(id, name, kind, paperMm);

  @override
  String toString() => 'PrinterDevice($name, $id, $kind)';
}
