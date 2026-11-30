/// Thermal paper roll widths supported by the printing module.
///
/// A 58 mm printer has a 48 mm printable area of 384 dots (203 dpi); an 80 mm printer has 72 mm, 576 dots. ESC/POS
/// Font A is 12 dots wide, so a line holds 32 / 48 characters.
enum PaperWidth {
  /// 58 mm roll: 384 dots, 32 columns.
  mm58(58, 384, 32),

  /// 80 mm roll: 576 dots, 48 columns.
  mm80(80, 576, 48);

  const PaperWidth(this.mm, this.dots, this.columns);

  /// Nominal roll width in millimetres.
  final int mm;

  /// Printable width in dots.
  final int dots;

  /// Characters per line in Font A (12 dots per character).
  final int columns;

  /// Picks the closest supported paper: anything up to 60 mm is 58 mm, everything wider is 80 mm.
  static PaperWidth fromMm(int mm) => mm <= 60 ? PaperWidth.mm58 : PaperWidth.mm80;

  /// Width in PDF points (1/72 inch) of the nominal roll width.
  double get points => mm * 72 / 25.4;
}
