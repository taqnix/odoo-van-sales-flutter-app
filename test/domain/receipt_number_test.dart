import 'package:flutter_test/flutter_test.dart';
import 'package:taqnix_van_sales_app/features/sales/domain/receipt_number.dart';

void main() {
  group('ReceiptNumber.format', () {
    test('pads to 6 digits', () {
      expect(ReceiptNumber.format('V01', 123), 'V01-000123');
      expect(ReceiptNumber.format('V01', 1), 'V01-000001');
      expect(ReceiptNumber.format('V01', 0), 'V01-000000');
    });

    test('does not truncate large sequences', () {
      expect(ReceiptNumber.format('V01', 999999), 'V01-999999');
      expect(ReceiptNumber.format('V01', 1000000), 'V01-1000000');
      expect(ReceiptNumber.format('V01', 12345678), 'V01-12345678');
    });

    test('empty prefix gives only the number', () {
      expect(ReceiptNumber.format('', 42), '000042');
    });

    test('negative sequence is rejected', () {
      expect(() => ReceiptNumber.format('V01', -1), throwsArgumentError);
    });
  });

  group('ReceiptNumber.parseSeq', () {
    test('round trips', () {
      for (final seq in [0, 1, 123, 999999, 1000000, 7654321]) {
        expect(ReceiptNumber.parseSeq(ReceiptNumber.format('V01', seq)), seq);
        expect(ReceiptNumber.parseSeq(ReceiptNumber.format('', seq)), seq);
      }
    });

    test('prefix with dashes', () {
      expect(ReceiptNumber.parseSeq('AE-V01-000123'), 123);
    });

    test('invalid input gives null', () {
      expect(ReceiptNumber.parseSeq(''), isNull);
      expect(ReceiptNumber.parseSeq('V01-'), isNull);
      expect(ReceiptNumber.parseSeq('V01-12a'), isNull);
      expect(ReceiptNumber.parseSeq('V01-ABC'), isNull);
      expect(ReceiptNumber.parseSeq('INV'), isNull);
    });
  });
}
