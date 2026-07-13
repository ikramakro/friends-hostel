# Friends 3 Hostel Management System

A professional **offline-first desktop** application (Windows + macOS) for managing a
hostel: students, rooms & beds, monthly billing, payments, expenses, receipts,
reports, complaints, inventory, staff, audit logs, and backups.

Everything runs against a **local SQLite database** — no internet, no cloud, no
server. The architecture is prepared so cloud sync can be layered on later, but
v1 is intentionally single-device.

## Tech stack

| Concern            | Choice |
|--------------------|--------|
| Framework          | Flutter desktop (Windows + macOS) |
| Local database     | Drift (SQLite) via `sqlite3_flutter_libs` + `NativeDatabase` |
| State management   | Riverpod 3 (`Notifier`, `StreamProvider`, `FutureProvider`) |
| Desktop shell / UI | `fluent_ui` (navigation, command bar, dialogs, info bars) |
| Polished blocks    | `forui` (cards, wrapped in `FTheme`) |
| Window management  | `window_manager` |
| PDF / print        | `pdf` + `printing` |
| Files / paths      | `file_picker`, `path_provider`, `path` |
| Formatting         | `intl` |
| CSV export         | `csv` |
| Passwords          | `crypto` (salted SHA-256) |

### Important version pinning (Flutter 3.41.6)

The installed Flutter is **3.41.6** (Dart 3.11.4, `meta 1.17.0`). The latest
releases of several packages now require **Flutter 3.44+ / meta 1.18+**, so they
are pinned to the newest versions that compile on this SDK. Upgrading Flutter
globally was avoided to protect other projects on this machine.

* `forui: ^0.21.3` — 0.22.0+ requires Flutter 3.44+.
* `fluent_ui: >=4.15.0 <4.16.0` — 4.16.0 uses `ScrollCacheExtent` /
  `ReorderableListView.onReorderItem`, only present in Flutter 3.44+.
* `drift: ^2.31.0` + `drift_dev: 2.31.0` — later `drift_dev` (2.32–2.34.1) call
  `DartPlaceholder.when()` which was removed in `sqlparser 0.44`, and the fix
  (2.34.2+) needs `analyzer 13` / `meta 1.18`. 2.31.0 is the last self-consistent
  generator for this SDK.

If Flutter is upgraded to 3.44+ later, these pins can be relaxed to latest.

## Getting started

```bash
flutter pub get
dart run build_runner build            # generates Drift *.g.dart
flutter run -d macos                   # or: flutter run -d windows
```

On first launch the database is created and **seeded** automatically with the
default hostel configuration, rooms `B1`–`B23`, 20 sample students, current-month
bills, a sample payment, and sample expenses.

Default admin login (used by the Staff module later): `admin` / `admin123`.

## Architecture

Feature-first clean architecture. Strict rules enforced throughout:

* **No SQL in widgets** — all persistence goes through Drift DAOs.
* **No financial math in widgets** — every money formula lives in
  `core/utils/billing_calculator.dart`.
* **Repositories** hold business rules & validation and call DAOs.
* **Riverpod providers** expose repositories and live streams.
* **Enums** replace stringly-typed statuses (`core/constants/enums.dart`).

```
lib/
  main.dart                    # window setup + DB seed + runApp
  app/
    app.dart                   # FluentApp + Forui FTheme wrapper
    desktop_shell.dart         # sidebar navigation shell
    navigation.dart            # destinations
    theme/                     # colors, fluent + forui themes
  core/
    constants/                 # enums, app constants
    database/
      app_database.dart        # @DriftDatabase (all tables + DAOs)
      tables.dart              # 15 Drift tables
      daos/                    # one DAO per domain
    errors/                    # AppException / ValidationException
    providers/                 # database + UI (theme, month) providers
    services/                  # password, audit, seed
    utils/                     # formatters, id generator, billing calculator
    widgets/                   # AppCard, badges, empty/loading/error, dialogs…
  features/
    dashboard/  students/  rooms/  billing/  payments/  expenses/  …
      data/       # repositories
      domain/     # models (DashboardStats, RoomOccupancy, …)
      presentation/  # screens + widgets
```

## Implemented in this foundation build

* Desktop window, shell, sidebar navigation, light/dark themes.
* Full Drift schema (15 tables) + DAOs + repositories with real business logic.
* Automatic seed data.
* **Dashboard** — every KPI, warning badge, expense breakdown, occupancy, top
  unpaid, recent payments/expenses computed live from SQLite.
* **Students** — live searchable/filterable list from the database.
* **Rooms & Beds** — live occupancy grid with calculated room status.
* Repositories ready for Billing, Payments, Expenses (generation, receipt
  numbering, recalculation) — screens are the next build step.

## Next build steps

Student/room CRUD forms, billing generation UI, payment entry + receipt
PDF/print, expenses UI, reports (PDF/CSV), backup/restore, staff management,
complaints, inventory, audit log viewer, and settings screens — all on top of
the repositories and DAOs already in place.
# friends-hostel
