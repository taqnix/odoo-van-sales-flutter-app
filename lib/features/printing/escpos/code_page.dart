import 'dart:typed_data';

/// Single-byte printer code pages the module can encode text for. [escposNumber] is the `n` of `ESC t n`.
///
/// Characters that are not part of the selected page are folded to plain ASCII where that is obvious (curly quotes,
/// dashes, accents the page lacks) and printed as `?` otherwise.
enum CodePage {
  /// PC437, the power-on default of most printers (`ESC t 0`).
  cp437(0, 'CP437'),

  /// PC858: Western Europe with the euro sign (`ESC t 19`).
  cp858(19, 'CP858'),

  /// Windows-1252 (`ESC t 16`).
  wpc1252(16, 'WPC1252');

  const CodePage(this.escposNumber, this.label);

  /// The `n` argument of `ESC t n`.
  final int escposNumber;

  /// Human readable name.
  final String label;

  /// The byte for [rune] in this page, or null when the page cannot show it.
  int? byteFor(int rune) {
    if (rune >= 0x20 && rune < 0x7F) return rune;
    return _encodeTable(this)[rune];
  }

  /// The character printed for [byte], or null for control codes and undefined positions.
  String? charFor(int byte) {
    if (byte >= 0x20 && byte < 0x7F) return String.fromCharCode(byte);
    if (byte < 0x80) return null;
    final rune = _high(this)[byte - 0x80];
    return rune < 0 ? null : String.fromCharCode(rune);
  }

  /// True when every character of [text] exists in this page (control characters are ignored).
  bool canEncode(String text) {
    for (final rune in text.runes) {
      if (rune < 0x20 || rune == 0x7F) continue;
      if (byteFor(rune) == null) return false;
    }
    return true;
  }

  /// Returns [text] reduced to what this page can print: encodable characters stay, known look-alikes are folded to
  /// ASCII, any other run of characters becomes a single `?`. The result has exactly one byte per character.
  String sanitize(String text) {
    final out = StringBuffer();
    var lastWasUnknown = false;
    for (final rune in text.runes) {
      if (rune == 0x09) {
        out.write(' ');
        lastWasUnknown = false;
        continue;
      }
      if (rune < 0x20 || rune == 0x7F) continue;
      if (byteFor(rune) != null) {
        out.writeCharCode(rune);
        lastWasUnknown = false;
        continue;
      }
      final folded = _fold(rune);
      if (folded != null) {
        out.write(folded);
        lastWasUnknown = false;
      } else if (!lastWasUnknown) {
        out.write('?');
        lastWasUnknown = true;
      }
    }
    return out.toString();
  }

  /// Encodes [text] to bytes of this page (line feeds are kept, other control characters dropped).
  Uint8List encode(String text) {
    final out = BytesBuilder(copy: false);
    for (final rune in text.runes) {
      if (rune == 0x0A) {
        out.addByte(0x0A);
        continue;
      }
      final clean = sanitize(String.fromCharCode(rune));
      for (final r in clean.runes) {
        out.addByte(byteFor(r) ?? 0x3F);
      }
    }
    return out.toBytes();
  }

  /// Decodes bytes printed in this page back to text (used by the preview decoder).
  String decode(List<int> bytes) {
    final b = StringBuffer();
    for (final byte in bytes) {
      b.write(charFor(byte) ?? '');
    }
    return b.toString();
  }
}

// Upper halves (0x80 - 0xFF) of the pages as code points; -1 marks an undefined position.
const String _cp437High = 'ÇüéâäàåçêëèïîìÄÅ'
    'ÉæÆôöòûùÿÖÜ¢£¥₧ƒ'
    'áíóúñÑªº¿⌐¬½¼¡«»'
    '░▒▓│┤╡╢╖╕╣║╗╝╜╛┐'
    '└┴┬├─┼╞╟╚╔╩╦╠═╬╧'
    '╨╤╥╙╘╒╓╫╪┘┌█▄▌▐▀'
    'αßΓπΣσµτΦΘΩδ∞φε∩'
    '≡±≥≤⌠⌡÷≈°∙·√ⁿ²■ ';

const String _cp850High = 'ÇüéâäàåçêëèïîìÄÅ'
    'ÉæÆôöòûùÿÖÜø£Ø×ƒ'
    'áíóúñÑªº¿®¬½¼¡«»'
    '░▒▓│┤ÁÂÀ©╣║╗╝¢¥┐'
    '└┴┬├─┼ãÃ╚╔╩╦╠═╬¤'
    'ðÐÊËÈıÍÎÏ┘┌█▄¦Ì▀'
    'ÓßÔÒõÕµþÞÚÛÙýÝ¯´'
    '­±‗¾¶§÷¸°¨·¹³²■ ';

const List<int> _cp1252Low = [
  0x20AC, -1, 0x201A, 0x0192, 0x201E, 0x2026, 0x2020, 0x2021, 0x02C6, 0x2030, 0x0160, 0x2039, 0x0152, -1, 0x017D, -1, //
  -1, 0x2018, 0x2019, 0x201C, 0x201D, 0x2022, 0x2013, 0x2014, 0x02DC, 0x2122, 0x0161, 0x203A, 0x0153, -1, 0x017E, 0x0178,
];

final Map<CodePage, List<int>> _highCache = {};
final Map<CodePage, Map<int, int>> _encodeCache = {};

List<int> _high(CodePage page) => _highCache.putIfAbsent(page, () {
      switch (page) {
        case CodePage.cp437:
          return _cp437High.runes.toList(growable: false);
        case CodePage.cp858:
          final runes = _cp850High.runes.toList();
          runes[0xD5 - 0x80] = 0x20AC; // PC858 replaces the dotless i of PC850 with the euro sign.
          return runes;
        case CodePage.wpc1252:
          return [..._cp1252Low, for (var c = 0xA0; c <= 0xFF; c++) c];
      }
    });

Map<int, int> _encodeTable(CodePage page) => _encodeCache.putIfAbsent(page, () {
      final table = <int, int>{};
      final high = _high(page);
      for (var i = 0; i < high.length; i++) {
        if (high[i] >= 0) table[high[i]] = 0x80 + i;
      }
      return table;
    });

/// Look-alike folding for characters a page lacks. Returns null when nothing sensible exists.
String? _fold(int rune) {
  final direct = _foldMap[rune];
  if (direct != null) return direct;
  return null;
}

final Map<int, String> _foldMap = () {
  final map = <int, String>{
    0x2018: "'", 0x2019: "'", 0x201A: "'", 0x2032: "'", 0x201C: '"', 0x201D: '"', 0x201E: '"', 0x2033: '"', //
    0x2013: '-', 0x2014: '-', 0x2012: '-', 0x2015: '-', 0x2212: '-', 0x2026: '...', 0x2022: '*', 0x00B7: '.',
    0x00A0: ' ', 0x2009: ' ', 0x202F: ' ', 0x2002: ' ', 0x2003: ' ', 0x200B: '', 0x200E: '', 0x200F: '',
    0x20AC: 'EUR', 0x20B9: 'Rs', 0x00A3: 'GBP', 0x00A5: 'JPY', 0x2122: 'TM', 0x00D7: 'x', 0x00F7: '/',
    0x00A9: '(c)', 0x00AE: '(R)', 0x00BD: '1/2', 0x00BC: '1/4', 0x00BE: '3/4',
  };
  const groups = <String, String>{
    'ÀÁÂÃÄÅĀĂĄ': 'A', 'àáâãäåāăą': 'a', 'ÇĆĈĊČ': 'C', 'çćĉċč': 'c', 'ĎĐ': 'D', 'ďđ': 'd', //
    'ÈÉÊËĒĔĖĘĚ': 'E', 'èéêëēĕėęě': 'e', 'ĜĞĠĢ': 'G', 'ĝğġģ': 'g', 'ĤĦ': 'H', 'ĥħ': 'h', //
    'ÌÍÎÏĨĪĬĮİ': 'I', 'ìíîïĩīĭįı': 'i', 'Ĵ': 'J', 'ĵ': 'j', 'Ķ': 'K', 'ķ': 'k', 'ĹĻĽĿŁ': 'L', 'ĺļľŀł': 'l', //
    'ÑŃŅŇ': 'N', 'ñńņň': 'n', 'ÒÓÔÕÖØŌŎŐ': 'O', 'òóôõöøōŏő': 'o', 'ŔŖŘ': 'R', 'ŕŗř': 'r', //
    'ŚŜŞŠ': 'S', 'śŝşš': 's', 'ŢŤŦ': 'T', 'ţťŧ': 't', 'ÙÚÛÜŨŪŬŮŰŲ': 'U', 'ùúûüũūŭůűų': 'u', //
    'Ŵ': 'W', 'ŵ': 'w', 'ÝŶŸ': 'Y', 'ýÿŷ': 'y', 'ŹŻŽ': 'Z', 'źżž': 'z',
  };
  groups.forEach((chars, ascii) {
    for (final r in chars.runes) {
      map[r] = ascii;
    }
  });
  map[0x00DF] = 'ss';
  map[0x00C6] = 'AE';
  map[0x00E6] = 'ae';
  map[0x0152] = 'OE';
  map[0x0153] = 'oe';
  return map;
}();
