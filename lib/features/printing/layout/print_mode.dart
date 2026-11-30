/// How a receipt is sent to the printer (`receipt.print_mode` of the company configuration).
enum PrintMode {
  /// ESC/POS text: fast, tiny, Latin only (Arabic and other scripts print as `?`).
  text,

  /// The whole receipt drawn as a bitmap: any script, logo, exact layout. The default.
  raster;

  /// Parses the configuration value; anything unknown (or null) gives [raster].
  static PrintMode parse(String? value) => (value ?? '').trim().toLowerCase() == 'text' ? PrintMode.text : PrintMode.raster;

  /// The configuration value of this mode.
  String get configValue => name;
}
