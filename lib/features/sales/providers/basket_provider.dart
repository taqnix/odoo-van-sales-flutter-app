import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers.dart';
import '../../master/models/product.dart';
import '../../returns/data/returns_service.dart';
import '../../session/models/remote_config.dart';
import '../../session/providers/session_provider.dart';
import '../../stock/domain/stock_math.dart';
import '../data/pricing_context.dart';
import '../domain/basket.dart';
import '../domain/pricing.dart';

/// Which basket: one per customer and kind (`sale`, `booking`, `return`).
class BasketKey {
  const BasketKey(this.partnerId, this.kind);
  final int partnerId;
  final String kind;

  @override
  bool operator ==(Object other) => other is BasketKey && other.partnerId == partnerId && other.kind == kind;

  @override
  int get hashCode => Object.hash(partnerId, kind);
}

/// Return details of one basket line.
class ReturnMeta {
  const ReturnMeta({this.reason, this.invoiceId, this.expiryDate, this.photoPath});
  final ReturnReason? reason;
  final int? invoiceId;
  final String? expiryDate;
  final String? photoPath;

  ReturnMeta copyWith({ReturnReason? reason, int? invoiceId, String? expiryDate, String? photoPath, bool clearPhoto = false, bool clearExpiry = false}) => ReturnMeta(
        reason: reason ?? this.reason,
        invoiceId: invoiceId ?? this.invoiceId,
        expiryDate: clearExpiry ? null : (expiryDate ?? this.expiryDate),
        photoPath: clearPhoto ? null : (photoPath ?? this.photoPath),
      );
}

class BasketState {
  const BasketState({this.basket = const Basket(), this.pricing, this.loading = true, this.meta = const {}});

  final Basket basket;
  final PricingContext? pricing;
  final bool loading;
  final Map<String, ReturnMeta> meta;

  BasketState copyWith({Basket? basket, PricingContext? pricing, bool? loading, Map<String, ReturnMeta>? meta}) =>
      BasketState(basket: basket ?? this.basket, pricing: pricing ?? this.pricing, loading: loading ?? this.loading, meta: meta ?? this.meta);
}

/// The result of adding to the basket.
class AddOutcome {
  const AddOutcome.ok(this.line) : blocked = false, available = 0;
  const AddOutcome.blocked(this.available) : blocked = true, line = null;
  final bool blocked;

  /// Stock left in base units when [blocked].
  final double available;
  final BasketLine? line;
}

/// The basket of one customer and kind. For a van sale the quantities can never exceed the live van stock (server
/// snapshot minus unsynced sales plus unsynced resellable returns): the check happens here, offline, before the
/// salesman can continue.
class BasketNotifier extends Notifier<BasketState> {
  BasketNotifier(this.key);

  final BasketKey key;

  bool get _checksStock => key.kind == 'sale';

  @override
  BasketState build() {
    scheduleMicrotask(_load);
    return const BasketState();
  }

  Future<void> _load() async {
    final master = ref.read(masterRepositoryProvider);
    final partner = await master.getPartner(key.partnerId);
    if (partner == null) {
      state = state.copyWith(loading: false);
      return;
    }
    final config = ref.read(configProvider);
    final pricing = await PricingContext.load(master, partner, vanPricelistId: ref.read(vanProvider)?.pricelistId, decimals: config.currency.decimals);
    state = state.copyWith(pricing: pricing, loading: false);
  }

  FeaturesConfig get _features => ref.read(configProvider).features;

  Future<double> _available(int productId) async => (await ref.read(ledgerRepositoryProvider).effectiveStock())[productId] ?? 0;

  /// Adds [qty] of [product] in [uom] (default: the base unit); an existing line of the same product and UoM grows.
  Future<AddOutcome> add(Product product, {Uom? uom, double qty = 1, double? price}) async {
    final pricing = state.pricing;
    if (pricing == null) return const AddOutcome.blocked(0);
    final u = uom ?? product.baseUom;
    if (_checksStock) {
      final requested = (state.basket.requestedBase[product.id] ?? 0) + qty * u.factor;
      final available = await _available(product.id);
      if (requested > available + 1e-9) return AddOutcome.blocked(available - (state.basket.requestedBase[product.id] ?? 0));
    }
    final line = pricing.newLine(product, uom: u, qty: qty, price: price);
    final basket = state.basket.add(line);
    state = state.copyWith(basket: basket);
    return AddOutcome.ok(basket.lineFor(product.id, u.id));
  }

  /// Sets the quantity of a line. Over the van stock it is clamped to what is left; returns the clamped line or null when removed.
  Future<AddOutcome> setQty(String lineId, double qty) async {
    final line = state.basket.lines.where((l) => l.id == lineId).firstOrNull;
    if (line == null) return const AddOutcome.blocked(0);
    if (qty <= 0) {
      remove(lineId);
      return const AddOutcome.ok(null);
    }
    var q = qty;
    var blocked = false;
    var left = 0.0;
    if (_checksStock) {
      final others = (state.basket.requestedBase[line.productId] ?? 0) - line.qtyBase;
      final available = await _available(line.productId);
      final maxQty = StockMath.maxQty(availableBase: available - others, factor: line.uom.factor, allowFraction: line.qty != line.qty.roundToDouble());
      left = available - others;
      if (q > maxQty + 1e-9) {
        q = maxQty;
        blocked = true;
      }
    }
    if (q <= 0) return AddOutcome.blocked(left);
    final next = line.withQty(q);
    state = state.copyWith(basket: state.basket.replace(lineId, next));
    return blocked ? AddOutcome.blocked(left) : AddOutcome.ok(next);
  }

  Future<AddOutcome> setUom(String lineId, Uom uom) async {
    final line = state.basket.lines.where((l) => l.id == lineId).firstOrNull;
    if (line == null) return const AddOutcome.blocked(0);
    if (_checksStock) {
      final others = (state.basket.requestedBase[line.productId] ?? 0) - line.qtyBase;
      final available = await _available(line.productId);
      final fits = StockMath.maxQty(availableBase: available - others, factor: uom.factor);
      if (fits < 1) return AddOutcome.blocked(available - others);
      if (line.qty > fits) {
        state = state.copyWith(basket: state.basket.changeUom(lineId, uom).replace(lineId, line.withUom(uom).withQty(fits)));
        return AddOutcome.blocked(available - others);
      }
    }
    state = state.copyWith(basket: state.basket.changeUom(lineId, uom));
    return AddOutcome.ok(line);
  }

  /// Discount in percent, limited to `features.max_discount_pct`.
  void setDiscount(String lineId, double pct) {
    final line = state.basket.lines.where((l) => l.id == lineId).firstOrNull;
    if (line == null) return;
    final clamped = pct.isNaN ? 0.0 : pct.clamp(0.0, _features.maxDiscountPct).toDouble();
    state = state.copyWith(basket: state.basket.replace(lineId, line.copyWith(discountPct: clamped)));
  }

  /// Hand-typed unit price (only with `features.allow_price_edit`).
  void setPrice(String lineId, double? price) {
    if (!_features.allowPriceEdit && key.kind != 'return') return;
    final line = state.basket.lines.where((l) => l.id == lineId).firstOrNull;
    if (line == null) return;
    state = state.copyWith(basket: state.basket.replace(lineId, line.withPrice(price)));
  }

  void setNote(String lineId, String note) {
    final line = state.basket.lines.where((l) => l.id == lineId).firstOrNull;
    if (line == null) return;
    state = state.copyWith(basket: state.basket.replace(lineId, line.copyWith(note: note)));
  }

  void remove(String lineId) {
    final meta = Map<String, ReturnMeta>.from(state.meta)..remove(lineId);
    state = state.copyWith(basket: state.basket.replace(lineId, null), meta: meta);
  }

  void clear() => state = state.copyWith(basket: const Basket(), meta: const {});

  // ---- returns

  void updateMeta(String lineId, ReturnMeta Function(ReturnMeta) change) {
    final meta = Map<String, ReturnMeta>.from(state.meta);
    meta[lineId] = change(meta[lineId] ?? const ReturnMeta());
    state = state.copyWith(meta: meta);
  }

  /// Lines of the return basket with their reasons; lines without a reason use [fallback].
  List<ReturnDraftLine> returnLines(ReturnReason fallback) => [
        for (final l in state.basket.lines)
          ReturnDraftLine(
            line: l,
            reason: state.meta[l.id]?.reason ?? fallback,
            invoiceId: state.meta[l.id]?.invoiceId,
            expiryDate: state.meta[l.id]?.expiryDate,
            photoPath: state.meta[l.id]?.photoPath,
          ),
      ];
}

final basketProvider = NotifierProvider.family<BasketNotifier, BasketState, BasketKey>(BasketNotifier.new);
