import 'package:drift/drift.dart';

// ---------------------------------------------------------------------------------------------------------------------
// Master data (server-authoritative: replaced by the sync answers, never edited by the user)
// ---------------------------------------------------------------------------------------------------------------------

/// Retail outlets (customers). Credit figures are the SERVER values; the effect of local, not yet synced documents is
/// added when reading (see `LedgerRepository`), never written here.
@DataClassName('PartnerRow')
@TableIndex(name: 'partners_name', columns: {#name})
@TableIndex(name: 'partners_ref', columns: {#ref})
class Partners extends Table {
  /// Server id. Negative ids are customers created on this device that the server has not confirmed yet.
  IntColumn get id => integer()();
  TextColumn get name => text()();
  TextColumn get ref => text().withDefault(const Constant(''))();
  TextColumn get phone => text().withDefault(const Constant(''))();
  TextColumn get email => text().withDefault(const Constant(''))();
  TextColumn get street => text().withDefault(const Constant(''))();
  TextColumn get city => text().withDefault(const Constant(''))();
  TextColumn get vat => text().withDefault(const Constant(''))();
  RealColumn get latitude => real().nullable()();
  RealColumn get longitude => real().nullable()();
  IntColumn get geofenceRadiusM => integer().nullable()();
  IntColumn get pricelistId => integer().nullable()();
  IntColumn get fiscalPositionId => integer().nullable()();
  TextColumn get paymentTerm => text().withDefault(const Constant(''))();
  BoolColumn get blocked => boolean().withDefault(const Constant(false))();
  TextColumn get blockedReason => text().withDefault(const Constant(''))();
  TextColumn get creditMode => text().withDefault(const Constant('soft'))();
  RealColumn get creditLimit => real().withDefault(const Constant(0))();
  RealColumn get creditBalance => real().withDefault(const Constant(0))();
  RealColumn get creditOverdue => real().withDefault(const Constant(0))();
  RealColumn get creditPdcPending => real().withDefault(const Constant(0))();
  RealColumn get creditExposure => real().withDefault(const Constant(0))();

  /// JSON list of `{id, name, ref, date, due, total, residual}`.
  TextColumn get openInvoices => text().withDefault(const Constant('[]'))();

  /// JSON list of `{route_id, sequence, weekdays}`.
  TextColumn get routes => text().withDefault(const Constant('[]'))();
  TextColumn get lastVisit => text().withDefault(const Constant(''))();
  TextColumn get tags => text().withDefault(const Constant('[]'))();

  /// Lower-case name, code, phone and city for the offline search.
  TextColumn get searchText => text().withDefault(const Constant(''))();
  TextColumn get updatedAt => text().withDefault(const Constant(''))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('ProductRow')
@TableIndex(name: 'products_name', columns: {#name})
@TableIndex(name: 'products_code', columns: {#code})
@TableIndex(name: 'products_barcode', columns: {#barcode})
@TableIndex(name: 'products_category', columns: {#categoryId})
class Products extends Table {
  IntColumn get id => integer()();
  TextColumn get name => text()();
  TextColumn get code => text().withDefault(const Constant(''))();
  TextColumn get barcode => text().withDefault(const Constant(''))();
  IntColumn get categoryId => integer().nullable()();
  TextColumn get category => text().withDefault(const Constant(''))();
  IntColumn get uomId => integer().nullable()();
  TextColumn get uomName => text().withDefault(const Constant(''))();

  /// JSON list of `{id, name, factor, barcode}` (the base unit has factor 1).
  TextColumn get uoms => text().withDefault(const Constant('[]'))();

  /// Price of one base unit when no pricelist tier applies.
  RealColumn get listPrice => real().withDefault(const Constant(0))();
  TextColumn get taxIds => text().withDefault(const Constant('[]'))();
  TextColumn get imageUrl => text().withDefault(const Constant(''))();
  BoolColumn get active => boolean().withDefault(const Constant(true))();
  TextColumn get searchText => text().withDefault(const Constant(''))();
  TextColumn get updatedAt => text().withDefault(const Constant(''))();

  @override
  Set<Column> get primaryKey => {id};
}

/// Every scannable code: the product barcode (UoM null = base unit) and the packaging barcodes of the UoMs.
@DataClassName('ProductBarcodeRow')
@TableIndex(name: 'barcodes_product', columns: {#productId})
class ProductBarcodes extends Table {
  TextColumn get barcode => text()();
  IntColumn get productId => integer()();
  IntColumn get uomId => integer().nullable()();
  RealColumn get factor => real().withDefault(const Constant(1))();

  @override
  Set<Column> get primaryKey => {barcode};
}

@DataClassName('TaxRow')
class Taxes extends Table {
  IntColumn get id => integer()();
  TextColumn get name => text().withDefault(const Constant(''))();
  RealColumn get amount => real().withDefault(const Constant(0))();
  BoolColumn get priceInclude => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('FiscalPositionRow')
class FiscalPositions extends Table {
  IntColumn get id => integer()();
  TextColumn get name => text().withDefault(const Constant(''))();

  /// JSON `{"3": []}`: source tax id to replacement ids.
  TextColumn get taxMap => text().withDefault(const Constant('{}'))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('PricelistRow')
class Pricelists extends Table {
  IntColumn get id => integer()();
  TextColumn get name => text().withDefault(const Constant(''))();
  TextColumn get version => text().withDefault(const Constant(''))();

  @override
  Set<Column> get primaryKey => {id};
}

/// Quantity tiers: the price of one BASE unit from `minQty` base units.
@DataClassName('PricelistTierRow')
@TableIndex(name: 'tiers_lookup', columns: {#pricelistId, #productId})
class PricelistTiers extends Table {
  IntColumn get pricelistId => integer()();
  IntColumn get productId => integer()();
  RealColumn get minQty => real()();
  RealColumn get price => real()();

  @override
  Set<Column> get primaryKey => {pricelistId, productId, minQty};
}

/// The permanent journey plan: one row per planned visit and day.
@DataClassName('PlanRow')
@TableIndex(name: 'plan_date', columns: {#date})
class PlanDays extends Table {
  /// `YYYY-MM-DD`.
  TextColumn get date => text()();
  IntColumn get partnerId => integer()();
  IntColumn get sequence => integer().withDefault(const Constant(0))();
  IntColumn get routeId => integer().nullable()();

  /// The server says the visit already happened.
  BoolColumn get done => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {date, partnerId};
}

/// Loading documents (warehouse to van transfers).
@DataClassName('LoadRow')
class Loads extends Table {
  IntColumn get id => integer()();
  TextColumn get name => text().withDefault(const Constant(''))();
  DateTimeColumn get date => dateTime().nullable()();

  /// Server state: `pending`, `accepted`, `disputed`.
  TextColumn get state => text().withDefault(const Constant('pending'))();
  TextColumn get note => text().withDefault(const Constant(''))();

  /// JSON list of `{product_id, uom_id, qty}`.
  TextColumn get lines => text().withDefault(const Constant('[]'))();

  /// Set when this device accepted the load and the server has not confirmed yet: `accepted` or `disputed`.
  TextColumn get localState => text().nullable()();

  /// JSON list of `{product_id, uom_id, qty_received, qty_base}` accepted on this device.
  TextColumn get received => text().withDefault(const Constant('[]'))();
  TextColumn get localNote => text().withDefault(const Constant(''))();

  @override
  Set<Column> get primaryKey => {id};
}

/// The real stock of the van location (base units) at the last sync.
@DataClassName('VanStockRow')
class VanStock extends Table {
  IntColumn get productId => integer()();
  RealColumn get qty => real().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {productId};
}

// ---------------------------------------------------------------------------------------------------------------------
// Documents created on this device (client-authoritative: they happened). `status`: pending, synced, discarded.
// ---------------------------------------------------------------------------------------------------------------------

@DataClassName('VisitRow')
@TableIndex(name: 'visits_partner', columns: {#partnerId})
@TableIndex(name: 'visits_date', columns: {#businessDate})
class Visits extends Table {
  TextColumn get uuid => text()();
  IntColumn get partnerId => integer()();
  TextColumn get partnerName => text().withDefault(const Constant(''))();
  TextColumn get businessDate => text()();
  BoolColumn get planned => boolean().withDefault(const Constant(true))();
  DateTimeColumn get startedAt => dateTime()();
  DateTimeColumn get endedAt => dateTime().nullable()();

  /// `sale`, `no_sale`, `closed`, `skipped` (null while the visit is open).
  TextColumn get outcome => text().nullable()();
  IntColumn get noSaleReasonId => integer().nullable()();
  TextColumn get note => text().withDefault(const Constant(''))();
  RealColumn get latitude => real().nullable()();
  RealColumn get longitude => real().nullable()();
  RealColumn get accuracy => real().nullable()();
  RealColumn get distanceM => real().nullable()();
  BoolColumn get inGeofence => boolean().withDefault(const Constant(true))();
  TextColumn get overrideReason => text().nullable()();
  TextColumn get startOpUuid => text().nullable()();
  TextColumn get endOpUuid => text().nullable()();
  IntColumn get serverVisitId => integer().nullable()();

  @override
  Set<Column> get primaryKey => {uuid};
}

/// Sales (`van_sale`) and bookings (`order_booking`): the receipts.
@DataClassName('SaleRow')
@TableIndex(name: 'sales_partner', columns: {#partnerId})
@TableIndex(name: 'sales_date', columns: {#businessDate})
@TableIndex(name: 'sales_status', columns: {#status})
class Sales extends Table {
  TextColumn get uuid => text()();
  TextColumn get opUuid => text()();

  /// `sale` or `booking`.
  TextColumn get kind => text().withDefault(const Constant('sale'))();
  IntColumn get localSeq => integer()();
  TextColumn get receiptNo => text()();
  IntColumn get partnerId => integer()();
  TextColumn get customerName => text().withDefault(const Constant(''))();
  TextColumn get customerCode => text().withDefault(const Constant(''))();
  TextColumn get customerAddress => text().withDefault(const Constant(''))();
  TextColumn get customerVat => text().withDefault(const Constant(''))();
  TextColumn get visitUuid => text().nullable()();
  TextColumn get businessDate => text()();
  DateTimeColumn get createdAt => dateTime()();
  RealColumn get untaxed => real().withDefault(const Constant(0))();
  RealColumn get tax => real().withDefault(const Constant(0))();
  RealColumn get total => real().withDefault(const Constant(0))();

  /// Cash + digital received now.
  RealColumn get paidNow => real().withDefault(const Constant(0))();

  /// Post-dated check amount (stays on the invoice until the check clears).
  RealColumn get pdcAmount => real().withDefault(const Constant(0))();

  /// The unpaid remainder left on credit.
  RealColumn get creditAmount => real().withDefault(const Constant(0))();

  /// Cash given back to the customer (not part of the payments).
  RealColumn get changeGiven => real().withDefault(const Constant(0))();

  /// Customer balance printed on the receipt (server balance + pending effects + this document).
  RealColumn get balanceAfter => real().nullable()();
  TextColumn get note => text().withDefault(const Constant(''))();
  RealColumn get latitude => real().nullable()();
  RealColumn get longitude => real().nullable()();
  TextColumn get signaturePath => text().nullable()();
  TextColumn get status => text().withDefault(const Constant('pending'))();
  TextColumn get invoiceName => text().withDefault(const Constant(''))();
  IntColumn get invoiceId => integer().nullable()();
  IntColumn get serverOrderId => integer().nullable()();
  TextColumn get verifyUrl => text().withDefault(const Constant(''))();
  TextColumn get flags => text().withDefault(const Constant('[]'))();
  TextColumn get lastError => text().nullable()();

  @override
  Set<Column> get primaryKey => {uuid};
}

@DataClassName('SaleLineRow')
@TableIndex(name: 'sale_lines_sale', columns: {#saleUuid})
@TableIndex(name: 'sale_lines_product', columns: {#productId})
class SaleLines extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get saleUuid => text()();
  IntColumn get position => integer().withDefault(const Constant(0))();
  IntColumn get productId => integer()();
  TextColumn get name => text().withDefault(const Constant(''))();
  TextColumn get code => text().withDefault(const Constant(''))();
  IntColumn get uomId => integer()();
  TextColumn get uomName => text().withDefault(const Constant(''))();
  RealColumn get factor => real().withDefault(const Constant(1))();
  RealColumn get qty => real()();

  /// `qty * factor`, the quantity taken from the van.
  RealColumn get qtyBase => real()();
  RealColumn get unitPrice => real()();
  RealColumn get discountPct => real().withDefault(const Constant(0))();
  TextColumn get taxIds => text().withDefault(const Constant('[]'))();
  RealColumn get taxPct => real().withDefault(const Constant(0))();
  RealColumn get untaxed => real().withDefault(const Constant(0))();
  RealColumn get tax => real().withDefault(const Constant(0))();
  RealColumn get total => real().withDefault(const Constant(0))();
  TextColumn get note => text().withDefault(const Constant(''))();
}

@DataClassName('SalePaymentRow')
@TableIndex(name: 'sale_payments_sale', columns: {#saleUuid})
class SalePayments extends Table {
  TextColumn get uuid => text()();
  TextColumn get saleUuid => text()();
  IntColumn get modeId => integer()();
  TextColumn get modeType => text()();
  TextColumn get modeName => text().withDefault(const Constant(''))();
  RealColumn get amount => real()();
  TextColumn get reference => text().withDefault(const Constant(''))();
  TextColumn get checkNo => text().withDefault(const Constant(''))();
  TextColumn get bank => text().withDefault(const Constant(''))();
  TextColumn get checkDate => text().withDefault(const Constant(''))();
  TextColumn get photoPath => text().nullable()();

  @override
  Set<Column> get primaryKey => {uuid};
}

/// Returns (credit notes).
@DataClassName('ReturnRow')
@TableIndex(name: 'returns_partner', columns: {#partnerId})
@TableIndex(name: 'returns_date', columns: {#businessDate})
class Returns extends Table {
  TextColumn get uuid => text()();
  TextColumn get opUuid => text()();
  IntColumn get localSeq => integer()();
  TextColumn get receiptNo => text()();
  IntColumn get partnerId => integer()();
  TextColumn get customerName => text().withDefault(const Constant(''))();
  TextColumn get customerCode => text().withDefault(const Constant(''))();
  TextColumn get customerAddress => text().withDefault(const Constant(''))();
  TextColumn get customerVat => text().withDefault(const Constant(''))();
  TextColumn get visitUuid => text().nullable()();
  TextColumn get businessDate => text()();
  DateTimeColumn get createdAt => dateTime()();

  /// `credit_note` or `cash_refund`.
  TextColumn get settle => text().withDefault(const Constant('credit_note'))();
  IntColumn get refundModeId => integer().nullable()();
  RealColumn get untaxed => real().withDefault(const Constant(0))();
  RealColumn get tax => real().withDefault(const Constant(0))();
  RealColumn get total => real().withDefault(const Constant(0))();
  RealColumn get balanceAfter => real().nullable()();
  TextColumn get note => text().withDefault(const Constant(''))();
  RealColumn get latitude => real().nullable()();
  RealColumn get longitude => real().nullable()();
  TextColumn get status => text().withDefault(const Constant('pending'))();
  TextColumn get creditNoteName => text().withDefault(const Constant(''))();
  IntColumn get serverReturnId => integer().nullable()();
  TextColumn get verifyUrl => text().withDefault(const Constant(''))();
  TextColumn get flags => text().withDefault(const Constant('[]'))();
  TextColumn get lastError => text().nullable()();

  @override
  Set<Column> get primaryKey => {uuid};
}

@DataClassName('ReturnLineRow')
@TableIndex(name: 'return_lines_return', columns: {#returnUuid})
class ReturnLines extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get returnUuid => text()();
  IntColumn get position => integer().withDefault(const Constant(0))();
  IntColumn get productId => integer()();
  TextColumn get name => text().withDefault(const Constant(''))();
  TextColumn get code => text().withDefault(const Constant(''))();
  IntColumn get uomId => integer()();
  TextColumn get uomName => text().withDefault(const Constant(''))();
  RealColumn get factor => real().withDefault(const Constant(1))();
  RealColumn get qty => real()();
  RealColumn get qtyBase => real()();
  RealColumn get unitPrice => real()();
  TextColumn get taxIds => text().withDefault(const Constant('[]'))();
  RealColumn get taxPct => real().withDefault(const Constant(0))();
  RealColumn get untaxed => real().withDefault(const Constant(0))();
  RealColumn get tax => real().withDefault(const Constant(0))();
  RealColumn get total => real().withDefault(const Constant(0))();
  IntColumn get reasonId => integer()();
  TextColumn get reasonName => text().withDefault(const Constant(''))();

  /// `resellable`, `damaged`, `expired`: only resellable goods go back to the van stock.
  TextColumn get condition => text().withDefault(const Constant('resellable'))();
  IntColumn get invoiceId => integer().nullable()();
  TextColumn get expiryDate => text().nullable()();
  TextColumn get photoPath => text().nullable()();
}

/// Payments collected against open invoices (`payment`).
@DataClassName('CollectionRow')
@TableIndex(name: 'collections_partner', columns: {#partnerId})
@TableIndex(name: 'collections_date', columns: {#businessDate})
class Collections extends Table {
  TextColumn get uuid => text()();
  TextColumn get opUuid => text()();
  IntColumn get localSeq => integer()();
  TextColumn get receiptNo => text()();
  IntColumn get partnerId => integer()();
  TextColumn get customerName => text().withDefault(const Constant(''))();
  TextColumn get customerCode => text().withDefault(const Constant(''))();
  TextColumn get customerAddress => text().withDefault(const Constant(''))();
  TextColumn get customerVat => text().withDefault(const Constant(''))();
  TextColumn get visitUuid => text().nullable()();
  TextColumn get businessDate => text()();
  DateTimeColumn get createdAt => dateTime()();
  IntColumn get modeId => integer()();
  TextColumn get modeType => text()();
  TextColumn get modeName => text().withDefault(const Constant(''))();
  RealColumn get amount => real()();
  TextColumn get reference => text().withDefault(const Constant(''))();
  TextColumn get checkNo => text().withDefault(const Constant(''))();
  TextColumn get bank => text().withDefault(const Constant(''))();
  TextColumn get checkDate => text().withDefault(const Constant(''))();
  TextColumn get photoPath => text().nullable()();

  /// JSON list of `{invoice_id, invoice, amount}` chosen on the device.
  TextColumn get allocations => text().withDefault(const Constant('[]'))();
  RealColumn get unallocated => real().withDefault(const Constant(0))();
  RealColumn get balanceAfter => real().nullable()();
  RealColumn get latitude => real().nullable()();
  RealColumn get longitude => real().nullable()();
  TextColumn get status => text().withDefault(const Constant('pending'))();
  TextColumn get flags => text().withDefault(const Constant('[]'))();
  TextColumn get lastError => text().nullable()();

  @override
  Set<Column> get primaryKey => {uuid};
}

/// End-of-day settlements submitted from this device.
@DataClassName('SettlementRow')
class Settlements extends Table {
  TextColumn get uuid => text()();
  TextColumn get opUuid => text()();
  TextColumn get businessDate => text()();
  DateTimeColumn get createdAt => dateTime()();

  /// `pending`, `synced`, `rejected`, `discarded`.
  TextColumn get status => text().withDefault(const Constant('pending'))();
  TextColumn get counts => text().withDefault(const Constant('[]'))();
  RealColumn get expectedCash => real().withDefault(const Constant(0))();
  RealColumn get handoverAmount => real().withDefault(const Constant(0))();
  TextColumn get denominations => text().withDefault(const Constant('{}'))();
  RealColumn get cashVariance => real().withDefault(const Constant(0))();
  RealColumn get stockVarianceValue => real().withDefault(const Constant(0))();
  TextColumn get note => text().withDefault(const Constant(''))();
  TextColumn get signaturePath => text().nullable()();
  TextColumn get result => text().withDefault(const Constant('{}'))();

  @override
  Set<Column> get primaryKey => {uuid};
}

/// The physical stock count being entered for a day (draft, survives restarts).
@DataClassName('StockCountRow')
class StockCounts extends Table {
  TextColumn get businessDate => text()();
  IntColumn get productId => integer()();

  /// Counted quantity in BASE units.
  RealColumn get counted => real()();

  @override
  Set<Column> get primaryKey => {businessDate, productId};
}

/// Remembered Bluetooth printers.
@DataClassName('PrinterRow')
class Printers extends Table {
  TextColumn get id => text()();
  TextColumn get name => text().withDefault(const Constant(''))();

  /// `classic`, `ble`, `fake`.
  TextColumn get kind => text().withDefault(const Constant('classic'))();
  IntColumn get paperMm => integer().withDefault(const Constant(58))();
  BoolColumn get isDefault => boolean().withDefault(const Constant(false))();
  DateTimeColumn get lastConnectedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

// ---------------------------------------------------------------------------------------------------------------------
// Infrastructure
// ---------------------------------------------------------------------------------------------------------------------

@DataClassName('TrackingPointRow')
@TableIndex(name: 'tracking_recorded', columns: {#recordedAt})
class TrackingPoints extends Table {
  IntColumn get seq => integer().autoIncrement()();
  TextColumn get uuid => text().unique()();
  RealColumn get lat => real()();
  RealColumn get lng => real()();
  RealColumn get accuracy => real().nullable()();
  RealColumn get speed => real().nullable()();
  RealColumn get heading => real().nullable()();
  RealColumn get altitude => real().nullable()();
  IntColumn get battery => integer().nullable()();
  BoolColumn get charging => boolean().withDefault(const Constant(false))();
  TextColumn get network => text().withDefault(const Constant('unknown'))();
  BoolColumn get moving => boolean().withDefault(const Constant(false))();
  DateTimeColumn get recordedAt => dateTime()();
}

/// The outbox: every user action is stored here first and pushed to `POST /sync` in `local_seq` order.
///
/// `localSeq` is the immutable per-device sequence number: it comes from the counter kept in `key_values`, is assigned
/// in the SAME transaction that inserts the row, only ever grows (it starts from the `last_local_seq` of the login
/// answer) and is never reused, even after the row was deleted.
@DataClassName('OutboxRow')
@TableIndex(name: 'outbox_status', columns: {#status})
class OutboxOps extends Table {
  IntColumn get localSeq => integer()();
  TextColumn get uuid => text().unique()();
  TextColumn get type => text()();

  /// The customer the operation is about (negative for a customer created offline), for grouping and remapping.
  IntColumn get partnerId => integer().nullable()();

  /// The local document (sale, return, ...) this operation carries; used to update it when the result arrives.
  TextColumn get refUuid => text().nullable()();
  TextColumn get payload => text()();
  DateTimeColumn get deviceTime => dateTime()();

  /// `pending`, `sending`, `applied`, `rejected`, `conflict`.
  TextColumn get status => text().withDefault(const Constant('pending'))();
  IntColumn get attempts => integer().withDefault(const Constant(0))();
  TextColumn get lastError => text().nullable()();
  TextColumn get lastCode => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get nextAttemptAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {localSeq};
}

/// Settings and sync cursors.
@DataClassName('KeyValueRow')
class KeyValues extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column> get primaryKey => {key};
}
