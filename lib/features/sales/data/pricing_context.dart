import 'package:uuid/uuid.dart';

import '../../master/data/master_repository.dart';
import '../../master/models/partner.dart';
import '../../master/models/product.dart';
import '../domain/basket.dart';
import '../domain/pricing.dart';
import '../domain/tax_engine.dart';

/// Everything needed to price a product for ONE customer, loaded from the local database (so it works offline): the
/// customer's pricelist tiers (falling back to the van pricelist), the taxes and the fiscal position.
class PricingContext {
  PricingContext({
    required this.partner,
    required this.taxes,
    required this.fiscalPosition,
    required this.tiers,
    required this.decimals,
  });

  final Partner partner;
  final Map<int, TaxDef> taxes;
  final FiscalPositionDef? fiscalPosition;
  final Map<int, List<PriceTier>> tiers;
  final int decimals;

  static const _uuid = Uuid();

  static Future<PricingContext> load(MasterRepository master, Partner partner, {int? vanPricelistId, required int decimals}) async {
    final results = await Future.wait([
      master.taxesById(),
      master.fiscalPosition(partner.fiscalPositionId),
      master.tiersFor(partner.pricelistId ?? vanPricelistId),
    ]);
    return PricingContext(
      partner: partner,
      taxes: results[0] as Map<int, TaxDef>,
      fiscalPosition: results[1] as FiscalPositionDef?,
      tiers: results[2] as Map<int, List<PriceTier>>,
      decimals: decimals,
    );
  }

  List<PriceTier> tiersOf(int productId) => tiers[productId] ?? const [];

  List<TaxDef> taxesFor(Product p) => TaxEngine.resolve(productTaxIds: p.taxIds, taxesById: taxes, fiscalPosition: fiscalPosition);

  /// Price of one [uom] of [p] when buying [qty] of them (tier by the quantity in base units).
  double priceFor(Product p, Uom uom, double qty) =>
      PriceEngine.lineUnitPrice(listPrice: p.listPrice, tiers: tiersOf(p.id), qty: qty, factor: uom.factor);

  /// A fresh basket line, priced by the pricelist.
  BasketLine newLine(Product p, {Uom? uom, double qty = 1, double? price}) {
    final u = uom ?? p.baseUom;
    return BasketLine(
      id: _uuid.v4(),
      productId: p.id,
      name: p.name,
      code: p.code,
      category: p.category,
      uom: u,
      uoms: p.uoms,
      qty: qty,
      listPrice: p.listPrice,
      tiers: tiersOf(p.id),
      taxes: taxesFor(p),
      unitPrice: price ?? priceFor(p, u, qty),
      priceEdited: price != null,
      imageUrl: p.imageUrl,
    );
  }
}
