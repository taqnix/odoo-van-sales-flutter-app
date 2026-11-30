# Taqnix Van Sales & DSD: mobile API contract (v1)

Base URL: `https://<odoo>/api/vs/v1`. JSON in and out (`Content-Type: application/json`). Times are ISO 8601 UTC strings (`2026-10-26T09:30:00Z`);
dates are `YYYY-MM-DD`. Authenticated calls send `Authorization: Bearer <token>`. Errors: HTTP status + `{"error": {"code": "...", "message": "..."}}`
(`401 unauthorized`, `403 forbidden`, `404 not_found`, `400 bad_request`, `409 conflict`). `Accept-Language` selects the language of server texts.
Ids are Odoo integer ids. **Every record the app creates carries a `uuid` (v4)**, and every operation has its own `uuid` and an immutable
`local_seq` (a per-device counter that never goes back, even after a reinstall the app continues from the highest seq the server returned).
The server never applies the same operation `uuid` twice (idempotent sync, outbox pattern): an applied operation answers `duplicate` with its stored result; an operation that was `rejected` is run again when the app resends it with the same uuid (the data may have been fixed), so keep it in the outbox until it is applied or the user discards it. The `uuid` of an operation or of a business document (`order_uuid`, `visit_uuid`, `payment_uuid`, `return_uuid`, `settlement_uuid`) that belongs to another van is refused.

All money is in the company currency, all quantities are in the unit of measure (UoM) named in the line. `qty_base` means the quantity in the
product's base UoM. Prices are **per line UoM**, `unit_price` is the price the customer is charged and the app printed.

## 1. Session

| Call | Body | Answer |
|---|---|---|
| `GET /ping` (no auth) | | `{ok:true, api_version:1, server_time}` |
| `POST /auth/login` | `{login, password, device:{id, name, platform:'android'\|'ios', app_version, push_token?}}` | `{token, user:{id, name, email}, van, config, last_local_seq}` |
| `POST /auth/logout` | | `{ok:true}` |
| `POST /auth/push-token` | `{push_token, platform}` | `{ok:true}` |
| `GET /auth/me` | | `{user, van, config}` |
| `GET /config` | | `config` |

Only Odoo internal users of the group *Van Sales: Salesman* **who are assigned a van** may sign in (`403 not_salesman`, `403 no_van`).
`last_local_seq` = highest `local_seq` the server has seen for this device id (0 if new).

`van`: `{id, name, code, location_id, location_name, pricelist_id, allow_unplanned, allow_new_customers, device_prefix}` (`device_prefix` is the
prefix of the receipt numbers of this van, e.g. `V01`).

`config` (refresh at every login and every 6 hours):
```json
{
 "company": {"name": "Acme Foods", "vat": "100234567800003", "vat_label": "TRN", "street": "...", "city": "...", "phone": "...", "email": "...",
             "logo_url": "/api/vs/v1/company/logo", "currency": {"symbol": "$", "position": "before", "decimals": 2, "code": "USD"}},
 "features": {"allow_unplanned": true, "allow_new_customers": false, "allow_booking": true, "allow_price_edit": false, "max_discount_pct": 5.0,
              "price_tolerance_pct": 1.0, "require_signature_on_sale": false, "require_signature_on_load": true, "allow_returns": true,
              "return_requires_photo_for_damage": true, "allow_credit_sales": true, "show_cost": false},
 "geofence": {"enforce": true, "radius_m": 100, "max_accuracy_m": 50, "allow_override_reason": true},
 "credit": {"default_mode": "soft", "block_when_overdue_days": 0},
 "payment_modes": [{"id": 1, "code": "cash", "name": "Cash", "type": "cash", "requires_reference": false, "requires_photo": false},
                   {"id": 2, "code": "digital", "name": "Digital / UPI QR", "type": "digital", "requires_reference": true, "requires_photo": false},
                   {"id": 3, "code": "pdc", "name": "Post-dated check", "type": "pdc", "requires_reference": true, "requires_photo": true},
                   {"id": 4, "code": "credit", "name": "On credit", "type": "credit", "requires_reference": false, "requires_photo": false}],
 "return_reasons": [{"id": 1, "name": "Damaged", "condition": "damaged", "requires_photo": true}, {"id": 2, "name": "Expired", "condition": "expired", "requires_photo": false},
                    {"id": 3, "name": "Wrong item", "condition": "resellable", "requires_photo": false}],
 "no_sale_reasons": [{"id": 1, "name": "Shop closed"}, {"id": 2, "name": "Enough stock"}],
 "receipt": {"paper_mm": 58, "copies": 1, "header": ["line 1", "line 2"], "footer": ["Thank you"], "show_tax_column": true, "show_balance": true,
             "qr": "verify", "language": "auto", "print_mode": "raster"},
 "settlement": {"enforce_empty_van": false, "cash_tolerance": 1.0, "stock_tolerance_pct": 0.0, "require_count": true},
 "tracking": {"mode": "on_shift", "interval_moving_s": 30, "interval_idle_s": 300, "distance_filter_m": 25, "low_battery_pct": 20, "work_start": 7.0,
              "work_end": 19.0, "batch_size": 100, "privacy_text": "..."},
 "sync": {"poll_interval_s": 120, "photo_max_px": 1600, "photo_quality": 70, "plan_days": 7},
 "map": {"tile_url": "https://tile.openstreetmap.org/{z}/{x}/{y}.png", "attribution": "© OpenStreetMap contributors"},
 "firebase": {"api_key": "", "project_id": "", "android_app_id": "", "ios_app_id": "", "sender_id": ""}
}
```
`receipt.print_mode`: `raster` (the receipt is drawn as an image: any language incl. Arabic, logo, QR) or `text` (ESC/POS text, fastest, Latin only).
`receipt.qr`: `verify` (the verification URL of the invoice) or `none`.

## 2. Master data objects (all in `POST /sync` answers)

**partner** (a retail outlet of one of my routes, or an open-invoice customer):
```json
{"id": 7, "name": "Al Noor Mini Market", "ref": "C0007", "phone": "+971...", "email": "", "street": "...", "city": "...", "vat": "",
 "latitude": 25.2, "longitude": 55.27, "geofence_radius_m": 100, "pricelist_id": 2, "fiscal_position_id": null, "payment_term": "Immediate",
 "blocked": false, "blocked_reason": "", "credit": {"limit": 5000.0, "mode": "soft", "balance": 1250.0, "overdue": 300.0, "pdc_pending": 500.0, "exposure": 1750.0},
 "open_invoices": [{"id": 31, "name": "INV/2026/0031", "ref": "V01-000102", "date": "2026-10-20", "due": "2026-10-27", "total": 800.0, "residual": 450.0}],
 "routes": [{"route_id": 1, "sequence": 3, "weekdays": [0, 2]}], "last_visit": "2026-10-20", "tags": ["Grocery"], "updated_at": "..."}
```
`credit.exposure` = the receivable balance of the customer. A post-dated check that is not cleared yet does NOT lower it (its invoice stays open), so the pending checks (`credit.pdc_pending`, informational) are already inside the balance: never add them on top. `credit.mode`: `none`, `soft` (warn, supervisor flagged), `hard` (no further credit sale: the app blocks it).
`weekdays`: 0 = Monday … 6 = Sunday.

**product**:
```json
{"id": 9, "name": "Sparkling Water 500 ml", "code": "SW-500", "barcode": "6291003000011", "category_id": 4, "category": "Beverages", "uom": {"id": 1, "name": "Units"},
 "uoms": [{"id": 1, "name": "Units", "factor": 1.0, "barcode": null}, {"id": 5, "name": "Case of 24", "factor": 24.0, "barcode": "16291003000018"}],
 "list_price": 1.25, "tax_ids": [3], "image_url": "/api/vs/v1/products/9/image", "active": true, "updated_at": "..."}
```
`factor` = how many base units are in one of this UoM (the base unit has `factor` 1). Scanning `barcode` of a UoM adds that UoM to the basket.
Deleted/unsellable products come in `deleted_product_ids`.

**taxes**: `[{"id": 3, "name": "VAT 5%", "amount": 5.0, "price_include": false}]` (only percentage taxes). **fiscal_positions**: `[{"id": 1, "name": "Exempt", "tax_map": {"3": []}}]` (source tax id → replacement tax ids; an empty list removes the tax). The app picks the taxes of the product, maps them with the fiscal position of the partner, computes the tax per line (round half up to the currency decimals per line) and sends the `tax_ids` it used.

**pricelists**: `[{"id": 2, "name": "Retail", "version": "2026-10-26T08:00:00Z", "tiers": {"9": [[1, 1.25], [10, 1.2], [100, 1.1]]}}]`: for each product the unit price (per base unit) from a minimum quantity (in base units); the price of another UoM is `price × factor`. Tiers are computed by Odoo from the pricelist rules (fixed, percentage, formula, per category/product/global, date ranges). Products without an entry use `list_price`.

**plan**: `[{"date": "2026-10-26", "visits": [{"partner_id": 7, "sequence": 1, "route_id": 1, "done": false}]}]` the permanent journey plan for the next `plan_days` days, computed from the routes (weekdays, weekly/odd/even week frequency) minus the visits already done.

**loads** (van loading documents): `[{"id": 12, "name": "WH/INT/0045", "date": "2026-10-26T06:30:00Z", "state": "pending", "note": "", "lines": [{"product_id": 9, "uom_id": 1, "qty": 240.0}]}]`; `state`: `pending` (waiting for my acceptance), `accepted`, `disputed`.

**van_stock**: `[{"product_id": 9, "qty": 214.0}]` base units, the real stock of the van location at `van_stock_at`.

**settlement**: `{"state": "none"|"submitted"|"approved"|"rejected", "date": "2026-10-26", "name": "", "note": "", "expected_cash": 0.0, "variance_cash": 0.0, "lines": [...]}` of the last settlement.

**summary** (today, from the server, for the dashboard): `{"date": "...", "orders": 12, "sales_total": 4820.5, "cash_collected": 3100.0, "visits_done": 14, "visits_planned": 20}`.

## 3. Sync: `POST /sync`
```json
{"device_id": "abc", "cursor": "2026-10-26T08:00:00Z", "include_master": false, "pricelist_versions": {"1": "a1b2c3d4e5f60789"}, "location": {"lat": 25.2, "lng": 55.2},
 "ops": [{"uuid": "...", "type": "van_sale", "local_seq": 101, "device_time": "2026-10-26T09:01:10Z", "payload": {}}]}
```
At most 100 ops per call, applied in the order sent. Answer:
```json
{"server_time": "...", "cursor": "...", "results": [{"uuid": "...", "status": "applied", "code": null, "message": null, "data": {}}],
 "partners": [partner, ...], "removed_partner_ids": [], "products": [product, ...], "deleted_product_ids": [], "taxes": [...], "fiscal_positions": [...],
 "pricelists": [...], "plan": [...], "loads": [...], "van_stock": [...], "van_stock_at": "...", "settlement": {...}, "summary": {...}, "last_local_seq": 101}
```
* `include_master: true` (first sync after login, or "full refresh"): every list is complete. Otherwise `partners` and `products` contain only the records changed since `cursor`; `taxes`, `fiscal_positions`, `pricelists` (only those whose `version` changed), `plan`, `loads`, `van_stock`, `settlement` and `summary` are always sent, `partners` in today's and tomorrow's plan always carry fresh `credit`/`open_invoices`.
* `results[].status`: `applied`, `duplicate` (seen before; the stored `data` is returned), `rejected` (see `code`; nothing was created), `conflict`.
  Codes: `not_found`, `not_allowed`, `invalid_payload`, `period_closed`, `settlement_closed` (a day that is already settled), `error` (unexpected server error: keep the operation and show it in the sync issues).
* `pricelist_versions`: the `version` of every pricelist the app already has (`{"<id>": "<version>"}`); the server then sends in `pricelists` only the ones whose version changed (all of them when `include_master` is true or the map is empty).
* **Business reality wins**: a `van_sale`, `return` or `payment` that already happened on the street is **never rejected for business reasons** (price, credit limit, geofence, stock). The server records it and returns `data.flags` such as `price_mismatch`, `credit_exceeded`, `outside_geofence`, `negative_stock`, `late_sync`, which create to-dos for the supervisor. Only malformed payloads, unknown ids, blocked-from-API settings and closed periods are rejected.

### Op types (`type`, payload)

| type | payload | result `data` |
|---|---|---|
| `visit_start` | `{visit_uuid, partner_id, planned:bool, lat, lng, accuracy, distance_m, in_geofence, override_reason?}` | `{visit_id}` |
| `visit_end` | `{visit_uuid, outcome:'sale'\|'no_sale'\|'skipped'\|'closed', no_sale_reason_id?, note?, lat?, lng?, photo_b64?}` | `{}` |
| `van_sale` | `{order_uuid, visit_uuid?, partner_id, receipt_no, lines:[{product_id, uom_id, qty, unit_price, discount_pct, tax_ids:[], note?}], payments:[{payment_uuid, mode_id, amount, reference?, pdc?:{check_no, bank, check_date, photo_b64}}], note?, lat, lng, signature_b64?, totals:{untaxed, tax, total}}` | `{order_id, invoice_id, invoice_name, amount_total, amount_paid, balance, verify_url, flags:[]}` |
| `order_booking` | same as `van_sale` without `payments`; stock is not taken from the van; the order is confirmed for later delivery | `{order_id, order_name, amount_total, flags}` |
| `return` | `{return_uuid, visit_uuid?, partner_id, receipt_no, lines:[{product_id, uom_id, qty, unit_price, tax_ids, reason_id, invoice_id?, expiry_date?, photo_b64?}], settle:'credit_note'\|'cash_refund', refund_mode_id?, note?, lat?, lng?}` | `{return_id, credit_note_id, credit_note_name, amount_total, flags}` |
| `payment` | `{payment_uuid, partner_id, mode_id, amount, reference?, receipt_no, allocate?:[{invoice_id, amount}], pdc?:{...}, lat?, lng?}` | `{payment_id?, pdc_id?, allocated:[{invoice_id, amount}], unallocated, balance}` |
| `load_accept` | `{load_id, lines:[{product_id, uom_id, qty_received}], signature_b64?, note?}` | `{state:'accepted'\|'disputed'}` |
| `settlement_submit` | `{settlement_uuid, date, counts:[{product_id, qty}], cash:{handover_amount, denominations?:{"100": 3}}, note?, signature_b64?}` | `{settlement_id, name, expected_cash, variance_cash, stock_variance_lines:[...]}` |
| `customer_create` | `{customer_uuid, name, phone?, email?, street?, city?, lat, lng, note?, photo_b64?}` | `{partner_id}` (only if `allow_new_customers`; created with the cash-only credit mode and flagged for approval) |

**The taxes of a sale or return are decided by Odoo** (the product taxes mapped by the fiscal position of the customer): the `tax_ids` the phone sends are compared and a difference only raises `tax_mismatch`; the invoice uses Odoo's taxes. The phone must therefore use the same taxes and fiscal positions it was given.

Rules of `van_sale`: lines are delivered **from the van location** (stock moves from the van to the customers location; negative stock is possible and flagged); an invoice is created and **posted** with the lines, taxes and prices of the receipt (`unit_price` is honoured; a difference larger than `price_tolerance_pct` from the pricelist is flagged `price_mismatch`); each payment is registered on the invoice (cash and digital on the journal of the payment mode, `pdc` is stored as a pending check, not as a payment, and shown in the customer exposure until the accountant deposits it); the invoice `ref` is the `receipt_no`. A `credit` mode payment or a shortfall leaves the invoice open: the amount counts on the customer balance.
Rules of `return`: `condition` of the reason decides the destination: `resellable` goes back to the van location, `damaged`/`expired` go to the quarantine location (not counted in the van stock); a credit note is created (against `invoice_id` if given) and posted; `cash_refund` also registers the refund payment from the van cash journal.
Rules of `payment`: without `allocate` the amount pays the oldest open invoices first; any remainder is kept as customer credit.

Conflict policy: everything the salesman did (visits, sales, payments, returns, counts) is **client-authoritative** (it happened); master data and balances are **server-authoritative**; stock of the van is recomputed from the server stock after each sync (the app shows `van_stock` minus the not yet synced local sales).

## 4. Tracking: `POST /tracking/batch`
```json
{"points": [{"uuid": "...", "lat": 25.2, "lng": 55.2, "accuracy": 8.5, "speed": 3.2, "heading": 270, "altitude": 12, "battery": 76, "charging": false,
             "network": "wifi", "moving": true, "recorded_at": "2026-10-26T09:00:00Z"}]}
```
≤ 500 points. Answer `{"accepted": 98, "duplicates": 2, "rejected": 0, "next_interval_s": 30}`. `network`: `wifi`, `cellular`, `ethernet`, `none`, `unknown`.

## 5. Other calls
| Call | Answer |
|---|---|
| `GET /products/<id>/image` | image/jpeg thumbnail (authenticated) |
| `GET /company/logo` | image/png |
| `GET /orders/<id>/receipt` | structured receipt of a synced sale/return for reprints: `{number, invoice_name, date, partner, lines, totals, payments, balance, verify_url}` |
| `GET /orders/<id>/invoice.pdf` | application/pdf (the standard invoice) |
| `GET /orders/<id>/receipt.pdf` | application/pdf, 80 mm thermal-style receipt |
| `GET /vs/verify/<token>` (**public**, no auth, not under /api) | HTML page proving the invoice is genuine (number, date, customer, total): the target of the receipt QR code |

## 6. Push notifications (FCM data payload)
`{"type": "load_ready"|"plan_changed"|"message"|"settlement_decision", "ref": "12"}`; the app answers by syncing. Firebase values come from `config.firebase`.
