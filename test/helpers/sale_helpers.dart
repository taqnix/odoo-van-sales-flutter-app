import 'package:taqnix_van_sales_app/features/ledger/models/documents.dart';
import 'package:taqnix_van_sales_app/features/sales/data/pricing_context.dart';
import 'package:taqnix_van_sales_app/features/sales/data/sales_service.dart';

import 'test_env.dart';

/// Rings up [qty] of [productId] (in UoM [uomId], default base) for [partnerId], paying [cash] in cash (the rest is credit).
Future<SaleBundle> makeSale(
  TestEnv env, {
  int partnerId = 7,
  int productId = 9,
  double qty = 1,
  int? uomId,
  double cash = 0,
  double pdc = 0,
  bool acknowledgeCredit = true,
  String kind = 'sale',
  String? visitUuid,
}) async {
  final partner = (await env.master.getPartner(partnerId))!;
  final product = (await env.master.getProduct(productId))!;
  final pricing = await PricingContext.load(env.master, partner, vanPricelistId: 2, decimals: env.config.currency.decimals);
  final uom = uomId == null ? product.baseUom : product.uomById(uomId)!;
  final line = pricing.newLine(product, uom: uom, qty: qty);
  return env.sales.create(SaleRequest(
    kind: kind,
    partner: partner,
    visitUuid: visitUuid,
    lines: [line],
    payments: [
      if (cash > 0) PaymentInput(mode: env.config.modeOfType('cash')!, amount: cash),
      if (pdc > 0) PaymentInput(mode: env.config.modeOfType('pdc')!, amount: pdc, checkNo: '1001', bank: 'ENBD', checkDate: '2026-11-30', photoPath: '/tmp/x.jpg'),
    ],
    creditWarningAcknowledged: acknowledgeCredit,
  ));
}
