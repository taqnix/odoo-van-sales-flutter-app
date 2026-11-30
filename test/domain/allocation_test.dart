import 'package:flutter_test/flutter_test.dart';
import 'package:taqnix_van_sales_app/features/payments/domain/allocation.dart';

OpenInvoice inv(int id, String date, double residual, {String? due, double? total}) => OpenInvoice(
      id: id,
      name: 'INV/$id',
      date: DateTime.parse(date),
      due: due == null ? null : DateTime.parse(due),
      total: total ?? residual,
      residual: residual,
    );

void main() {
  final invoices = [
    inv(33, '2026-10-22', 300),
    inv(31, '2026-10-20', 450, total: 800),
    inv(32, '2026-10-21', 100),
  ];

  group('oldestFirst', () {
    test('pays the oldest invoice first', () {
      final r = PaymentAllocator.oldestFirst(invoices: invoices, amount: 450);
      expect(r.allocations.map((a) => a.invoiceId), [31]);
      expect(r.allocations.single.amount, 450);
      expect(r.unallocated, 0);
    });

    test('partial payment of the oldest invoice', () {
      final r = PaymentAllocator.oldestFirst(invoices: invoices, amount: 200);
      expect(r.allocations.length, 1);
      expect(r.allocations.single.invoiceId, 31);
      expect(r.allocations.single.amount, 200);
      expect(r.unallocated, 0);
    });

    test('spills over to the next invoice', () {
      final r = PaymentAllocator.oldestFirst(invoices: invoices, amount: 550);
      expect(r.allocations.map((a) => a.invoiceId), [31, 32]);
      expect(r.allocations.map((a) => a.amount), [450, 100]);
      expect(r.unallocated, 0);
      expect(r.allocated, 550);
    });

    test('spill over ends in a partial last invoice', () {
      final r = PaymentAllocator.oldestFirst(invoices: invoices, amount: 600);
      // 450 + 100 = 550, 50 goes to invoice 33
      expect(r.allocations.map((a) => a.invoiceId), [31, 32, 33]);
      expect(r.allocations.last.amount, 50);
      expect(r.unallocated, 0);
    });

    test('paying more than everything leaves customer credit', () {
      final r = PaymentAllocator.oldestFirst(invoices: invoices, amount: 1000);
      expect(r.allocations.map((a) => a.amount), [450, 100, 300]);
      expect(r.unallocated, 150);
    });

    test('never allocates more than the residual', () {
      final r = PaymentAllocator.oldestFirst(invoices: invoices, amount: 100000);
      for (final a in r.allocations) {
        final i = invoices.firstWhere((x) => x.id == a.invoiceId);
        expect(a.amount <= i.residual, isTrue);
      }
    });

    test('exact total leaves nothing', () {
      final r = PaymentAllocator.oldestFirst(invoices: invoices, amount: 850);
      expect(r.unallocated, 0);
      expect(r.allocated, 850);
    });

    test('no invoices: everything is unallocated', () {
      final r = PaymentAllocator.oldestFirst(invoices: const [], amount: 75.5);
      expect(r.allocations, isEmpty);
      expect(r.unallocated, 75.5);
    });

    test('zero, negative and NaN amounts allocate nothing', () {
      for (final a in [0.0, -5.0, double.nan]) {
        final r = PaymentAllocator.oldestFirst(invoices: invoices, amount: a);
        expect(r.allocations, isEmpty);
        expect(r.unallocated, 0);
      }
    });

    test('same invoice date: earlier due date first, then lower id', () {
      final list = [
        inv(5, '2026-10-20', 10, due: '2026-11-20'),
        inv(4, '2026-10-20', 10, due: '2026-11-25'),
        inv(3, '2026-10-20', 10),
        inv(2, '2026-10-20', 10, due: '2026-11-20'),
      ];
      final r = PaymentAllocator.oldestFirst(invoices: list, amount: 100);
      expect(r.allocations.map((a) => a.invoiceId), [2, 5, 4, 3]);
    });

    test('does not mutate the input order', () {
      final copy = [...invoices];
      PaymentAllocator.oldestFirst(invoices: invoices, amount: 10);
      expect(invoices.map((i) => i.id), copy.map((i) => i.id));
    });

    test('skips settled invoices', () {
      final list = [inv(1, '2026-01-01', 0), inv(2, '2026-02-01', 20)];
      final r = PaymentAllocator.oldestFirst(invoices: list, amount: 10);
      expect(r.allocations.map((a) => a.invoiceId), [2]);
    });

    test('amounts are rounded to the decimals', () {
      final r = PaymentAllocator.oldestFirst(invoices: [inv(1, '2026-01-01', 10)], amount: 3.335);
      expect(r.allocations.single.amount, 3.34);
      final r3 = PaymentAllocator.oldestFirst(invoices: [inv(1, '2026-01-01', 10)], amount: 3.3355, decimals: 3);
      expect(r3.allocations.single.amount, 3.336);
    });

    test('float noise does not leave dust', () {
      final list = [inv(1, '2026-01-01', 0.1), inv(2, '2026-01-02', 0.2)];
      final r = PaymentAllocator.oldestFirst(invoices: list, amount: 0.3);
      expect(r.unallocated, 0);
      expect(r.allocations.length, 2);
    });
  });

  group('chosen', () {
    test('valid selection with remainder', () {
      final r = PaymentAllocator.chosen(invoices: invoices, amounts: {32: 100, 33: 120}, paymentAmount: 300);
      expect(r.allocations.map((a) => a.invoiceId), [32, 33]);
      expect(r.allocations.map((a) => a.amount), [100, 120]);
      expect(r.unallocated, 80);
    });

    test('partial amount on an invoice is fine', () {
      final r = PaymentAllocator.chosen(invoices: invoices, amounts: {31: 0.5}, paymentAmount: 0.5);
      expect(r.allocations.single.amount, 0.5);
      expect(r.unallocated, 0);
    });

    test('exactly the residual is fine', () {
      final r = PaymentAllocator.chosen(invoices: invoices, amounts: {31: 450}, paymentAmount: 450);
      expect(r.unallocated, 0);
    });

    test('more than the residual throws', () {
      expect(() => PaymentAllocator.chosen(invoices: invoices, amounts: {31: 450.01}, paymentAmount: 1000), throwsArgumentError);
    });

    test('unknown invoice throws', () {
      expect(() => PaymentAllocator.chosen(invoices: invoices, amounts: {99: 10}, paymentAmount: 10), throwsArgumentError);
    });

    test('negative amount throws', () {
      expect(() => PaymentAllocator.chosen(invoices: invoices, amounts: {31: -1}, paymentAmount: 10), throwsArgumentError);
    });

    test('NaN amount throws', () {
      expect(() => PaymentAllocator.chosen(invoices: invoices, amounts: {31: double.nan}, paymentAmount: 10), throwsArgumentError);
    });

    test('zero entries are ignored', () {
      final r = PaymentAllocator.chosen(invoices: invoices, amounts: {31: 0, 32: 40}, paymentAmount: 40);
      expect(r.allocations.map((a) => a.invoiceId), [32]);
    });

    test('picked total above the payment throws', () {
      expect(() => PaymentAllocator.chosen(invoices: invoices, amounts: {31: 100, 32: 100}, paymentAmount: 150), throwsArgumentError);
    });

    test('negative payment throws', () {
      expect(() => PaymentAllocator.chosen(invoices: invoices, amounts: const {}, paymentAmount: -1), throwsArgumentError);
    });

    test('nothing picked: everything unallocated', () {
      final r = PaymentAllocator.chosen(invoices: invoices, amounts: const {}, paymentAmount: 50);
      expect(r.allocations, isEmpty);
      expect(r.unallocated, 50);
    });

    test('allocations come oldest invoice first', () {
      final r = PaymentAllocator.chosen(invoices: invoices, amounts: {33: 1, 31: 1, 32: 1}, paymentAmount: 3);
      expect(r.allocations.map((a) => a.invoiceId), [31, 32, 33]);
    });
  });
}
