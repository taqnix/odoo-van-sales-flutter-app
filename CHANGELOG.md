# Changelog

## 1.0.0

First release of the Van Sales & DSD app (built on the offline architecture of the Taqnix mobile app family).

* Sign in with server address (or the default from `AppConfig.siteUrl` / `--dart-define=SITE_URL`), token in the secure storage, English and Arabic (RTL), light and dark theme.
* Offline-first data layer (Drift / SQLite) with an outbox: every action is written locally first, with an immutable per-device `local_seq` and an idempotent uuid, and pushed to
  `POST /sync` in order, in batches of up to 100, with exponential backoff and jitter, a "Sync issues" screen (retry / confirmed discard) and a status chip.
* Server answers are merged by rules: master data is server-authoritative, documents made on the street are client-authoritative; balances and van stock always include the effect of
  documents the server has not acknowledged yet (never overwritten by an answer).
* Van loading: review expected against received quantity per UoM, differences, signature, accept (`load_accept`, accepted / disputed).
* Route: permanent journey plan with status, distance, balance badge, progress and strike rate, OpenStreetMap map with numbered pins, unplanned visits and new customers (when allowed).
* Geo-verified visit start with accuracy check, blocked screen, retry and a recorded supervisor override (`override_reason`).
* Sales: catalog with search, categories, last sold, barcode scanning (packaging barcode selects the UoM), multi-UoM re-pricing, offline tier pricing, taxes and fiscal positions,
  discount limit, price edit permission, live van stock check, basket, checkout with split payments, bookings.
* Returns with reasons (resellable / damaged / expired), photos, expiry date, credit note or cash refund.
* Collections against open invoices (oldest first or chosen, partial) with cash, digital and post-dated checks (check number, bank, date, photo).
* Credit control on the device (hard / soft / cash-only / blocked / overdue days) including unsynced local documents.
* ESC/POS Bluetooth printing for 58 mm and 80 mm in own Dart code (text and raster modes, Arabic, logo, QR), printer pairing screen, auto print, reprint, share as PDF / image,
  in-app receipt preview that decodes the real print job, debug fake printer.
* End-of-day settlement: summary, stock count with variance, cash handover with notes-and-coins counter, signature, submit, day lock, server decision.
* Dashboard KPIs, receipts history, customer detail with open invoices and last documents, daily day state.
* Background GPS tracking with adaptive interval, low-battery mode, offline queue and diagnostics screen; background sync; optional Firebase push started from the server config.
* `tools/setup.dart` (package id, name, colour, icon, server address), `tool/fake_vs_server.dart` (development fake of the API), `integration_test/walkthrough_test.dart` (scripted walk-through).
