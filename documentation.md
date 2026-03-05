# Ledgify (Flutter) - SQLite/Sqflite Documentation

This document explains how the Flutter app uses the local SQLite database (sqflite), how it is created and replaced on login, and how offline changes are tracked for sync.

## 1) Local Database Overview

- The app uses **SQLite (sqflite)** for offline-first storage.
- The database is downloaded from the server after login and stored locally as `exported.db`.
- All read/write operations in the app use this local database.

### Database File Location

- iOS/Android: the app stores `exported.db` inside the app sandbox.
- The download flow writes to the **Documents** directory first, then the app copies it into the **sqflite databases** directory.

## 2) Login & Database Download Flow

The login/profile setup flow downloads the SQLite database from the backend and replaces any existing local database.

### Download & Save (Remote Source)
File: `lib/src/features/auth/data/source/auth_remote_source.dart`

- Downloads the database file from `/export-sqlite`.
- Saves it to:
  - `getApplicationDocumentsDirectory()/exported.db`
- Ensures the directory exists before writing.

### Replace Local DB (UI Success Handler)
File: `lib/src/features/auth/presentation/screens/downloading_profile_screen.dart`

- Closes current database.
- Copies the downloaded DB to sqflite’s default location:
  - `getDatabasesPath()/exported.db`
- Deletes any older DB first.
- If the source path is already the same as the destination path (iOS can resolve both to `Documents`), the copy/delete step is skipped to avoid wiping the file.

This ensures the app uses the **latest server snapshot** at login.

## 3) Database Access

File: `lib/src/core/helper/database_helper.dart`

- Central helper used across repositories for:
  - `insert`
  - `update`
  - `delete`
  - `query`
  - `rawQuery`

All repositories use `DatabaseHelper` for consistency.

## 4) Offline Writes & Sync Queue

All **local inserts, updates, deletes** are recorded into a sync queue table so they can be pushed to the server when online.

### Sync Table
- Table: `sync_queries`
- Columns:
  - `id` (uuid)
  - `table_name`
  - `operation` (insert/update/delete)
  - `where_args` (optional)
  - `query_values` (json)
  - `status` (pending/success)
  - `created_at`, `updated_at`

### Logging Helper
File: `lib/src/core/databse_repositories/sync_logger.dart`

- Each repository logs database changes into `sync_queries` using `SyncLogger.log(...)`.

### Sync Trigger
- The sync service reads `sync_queries` and pushes them to the backend `/sync` endpoint.
- After successful sync, queries are removed or marked as synced.

## 5) Organization Scoping

Most tables are scoped by `organization_id`.

Repositories filter records using:
- `StorageHelper.getCompanyId`

This ensures data is shown per selected organization in the UI.

## 6) SQLite Schema (Tables, Fields, Data Types)

Schema is defined in the backend export logic:
`e_biz_track_server/app/Http/Controllers/UserDatabaseExportController.php`.

### users
- `id` TEXT (PK)
- `phone_number` TEXT
- `name` TEXT
- `avatar` TEXT
- `device_info` TEXT
- `verified_at` TEXT
- `created_at` TEXT
- `updated_at` TEXT

### organizations
- `id` TEXT (PK)
- `contact` TEXT
- `owner_id` TEXT (FK -> users.id)
- `name` TEXT
- `created_at` TEXT
- `updated_at` TEXT

### organization_users
- `id` TEXT (PK)
- `organization_id` TEXT (FK -> organizations.id)
- `name` TEXT
- `username` TEXT
- `password` TEXT
- `role` TEXT (enum: `Admin` | `Manager` | `Accountant` | `Sales Staff`)
- `device_info` TEXT
- `created_at` TEXT
- `updated_at` TEXT

### permissions
- `id` TEXT (PK)
- `feature` TEXT
- `action` TEXT
- `created_at` TEXT
- `updated_at` TEXT

### organization_user_permissions
- `id` TEXT (PK)
- `organization_user_id` TEXT (FK -> organization_users.id)
- `permission_id` TEXT (FK -> permissions.id)
- `created_at` TEXT
- `updated_at` TEXT

### subscription_plans
- `id` TEXT (PK)
- `name` TEXT
- `max_organizations` INTEGER
- `price` REAL
- `duration_days` INTEGER
- `created_at` TEXT
- `updated_at` TEXT

### organization_subscription_plans
- `id` TEXT (PK)
- `name` TEXT
- `max_users` INTEGER
- `allow_photo_upload` INTEGER
- `duration_days` INTEGER
- `price` REAL
- `created_at` TEXT
- `updated_at` TEXT

### organization_subscriptions
- `id` TEXT (PK)
- `organization_id` TEXT (FK -> organizations.id)
- `subscription_plan_id` TEXT (FK -> organization_subscription_plans.id)
- `start_date` TEXT
- `end_date` TEXT
- `is_trial` INTEGER (flag: `0` | `1`, default 0)
- `is_active` INTEGER (flag: `0` | `1`, default 1)
- `created_at` TEXT
- `updated_at` TEXT

### user_subscriptions
- `id` TEXT (PK)
- `user_id` TEXT (FK -> users.id)
- `subscription_plan_id` TEXT (FK -> subscription_plans.id)
- `start_date` TEXT
- `end_date` TEXT
- `is_trial` INTEGER (flag: `0` | `1`, default 0)
- `is_active` INTEGER (flag: `0` | `1`, default 1)
- `created_at` TEXT
- `updated_at` TEXT

### products
- `id` TEXT (PK)
- `organization_id` TEXT (FK -> organizations.id)
- `name` TEXT
- `type` TEXT (enum: `goods` | `service`)
- `default_selling_price` REAL
- `cost_price` REAL
- `stock` REAL
- `created_at` TEXT
- `updated_at` TEXT

### units
- `id` TEXT (PK)
- `name` TEXT
- `short_name` TEXT
- `created_at` TEXT
- `updated_at` TEXT

### product_units
- `id` TEXT (PK)
- `product_id` TEXT (FK -> products.id)
- `unit_id` TEXT (FK -> units.id)
- `factor` REAL
- `cost_price` REAL
- `selling_price` REAL
- `is_primary` INTEGER (default 0)
- `created_at` TEXT
- `updated_at` TEXT

### parties
- `id` TEXT (PK)
- `organization_id` TEXT (FK -> organizations.id)
- `name` TEXT
- `phone_number` TEXT
- `address` TEXT
- `tax_info` TEXT
- `balance` REAL
- `opening_balance` REAL
- `created_at` TEXT
- `updated_at` TEXT

### banks
- `id` TEXT (PK)
- `organization_id` TEXT (FK -> organizations.id)
- `name` TEXT
- `short_name` TEXT
- `account_name` TEXT
- `account_number` TEXT
- `balance` REAL
- `opening_balance` REAL
- `created_at` TEXT
- `updated_at` TEXT

### wallets
- `id` TEXT (PK)
- `organization_id` TEXT (FK -> organizations.id)
- `name` TEXT
- `balance` REAL
- `opening_balance` REAL
- `is_system` INTEGER (flag: `0` | `1`, default 0)
- `created_at` TEXT
- `updated_at` TEXT

### expense_categories
- `id` TEXT (PK)
- `organization_id` TEXT (FK -> organizations.id)
- `name` TEXT
- `is_system` INTEGER (flag: `0` | `1`, default 0)
- `created_at` TEXT
- `updated_at` TEXT

### transactions
- `id` TEXT (PK)
- `party_id` TEXT (FK -> parties.id)
- `transaction_type` TEXT (enum: `Sale` | `Purchase` | `Sales Return` | `Purchase Return` | `Expense` | `Receive In` | `Payout`)
- `amount` REAL (total bill amount after discount + VAT)
- `paid_amount` REAL (actual paid/received amount)
- `discount` REAL (discount on subtotal before VAT)
- `vat` REAL (VAT amount on discounted subtotal)
- `additional_charge` REAL
- `service_charge` REAL
- `payment_mode` TEXT (enum: `cash` | `bank` | `wallet` | `cheque`)
- `bank_id` TEXT (FK -> banks.id, nullable; required when `payment_mode = bank`)
- `wallet_id` TEXT (FK -> wallets.id, nullable; required when `payment_mode = wallet`)
- `category_id` TEXT (FK -> expense_categories.id, nullable; used when `transaction_type = Expense`)
- `notes` TEXT
- `org_user_id` TEXT (FK -> organization_users.id)
- `photos` BLOB (nullable)
- `created_at` TEXT
- `updated_at` TEXT

Formula:
- `subtotal_without_vat = amount + discount - vat`
- `due_amount = amount - paid_amount`

### transaction_line_items
- `id` TEXT (PK)
- `transaction_id` TEXT (FK -> transactions.id)
- `product_id` TEXT (FK -> products.id)
- `unit_id` TEXT (FK -> units.id)
- `quantity` REAL
- `factor` REAL
- `unit_price` REAL
- `total_price` REAL
- `created_at` TEXT
- `updated_at` TEXT

### cheques
- `id` TEXT (PK)
- `transaction_id` TEXT (FK -> transactions.id)
- `cheque_number` TEXT
- `cheque_type` TEXT (enum: `received` | `issued`)
- `deposited_bank_id` TEXT (FK -> banks.id, nullable)
- `issued_bank_id` TEXT (FK -> banks.id, nullable)
- `issue_date` TEXT (nullable)
- `due_date` TEXT (nullable)
- `amount` REAL
- `status` TEXT (enum: `Issued` | `Deposited` | `Cashed Out` | `Bounced` | `Cancelled`)
- `created_at` TEXT
- `updated_at` TEXT

### notifications
- `id` TEXT (PK)
- `organization_id` TEXT (FK -> organizations.id)
- `user_id` TEXT (FK -> users.id)
- `message` TEXT
- `type` TEXT
- `read` INTEGER (flag: `0` | `1`)
- `created_at` TEXT
- `updated_at` TEXT

### settings
- `id` INTEGER (PK, AUTOINCREMENT)
- `user_id` TEXT (FK -> users.id)
- `number_format` TEXT
- `time_format` TEXT
- `calendar_type` TEXT
- `created_at` TEXT
- `updated_at` TEXT

### stock_ledgers
- `id` TEXT (PK)
- `organization_id` TEXT (FK -> organizations.id)
- `product_id` TEXT (FK -> products.id)
- `transaction_id` TEXT (FK -> transactions.id)
- `quantity` REAL
- `created_by_org_user_id` TEXT (FK -> organization_users.id)
- `created_at` TEXT
- `updated_at` TEXT

### sync_queries
- `id` TEXT (PK)
- `table_name` TEXT
- `operation` TEXT (enum: `insert` | `update` | `delete`)
- `where_args` TEXT
- `query_values` TEXT
- `status` TEXT (enum: `pending` | `success`)
- `created_at` TEXT
- `updated_at` TEXT

## 7) Notes & Best Practices

- Always use `DatabaseHelper` for DB actions.
- Ensure `sync_queries` is logged for **every local write**.
- Database file replacement should only happen at login or explicit refresh.
- Never hardcode platform file paths; always use `getApplicationDocumentsDirectory()` or `getDatabasesPath()`.
- When adding new tables or fields, make sure:
  - backend migration exists
  - export SQLite includes it
  - Flutter local schema expects it

## 8) Cash in Hand (System Wallet)

The app uses a **system wallet** to represent physical cash on hand.

- Table: `wallets`
- Field: `is_system` (INTEGER, 1 = system wallet)
- Name: `Cash in Hand`

Behavior:
- Created automatically if missing when wallets are loaded.
- Not editable/deletable in UI.
- Displayed in its own section in the Wallets screen.

If you add cash-mode sales/purchases, update this wallet balance accordingly.

## 9) Sales (Flutter Persistence Flow)

When a sale is saved in the Flutter app, the following steps occur:

1. **Validate input**
   - Party selected
   - At least one line item
   - Cheque number required for cheque payments

2. **Insert `transactions`**
   - `transaction_type = 'sales'`
   - `amount = grand_total`
   - `discount`, `vat`, `additional_charge`, `service_charge`
   - `payment_mode = cash|bank|wallet|cheque`

3. **Insert `transaction_line_items`**
   - One row per item (locks unit price at time of sale)

4. **Update stock**
   - For goods: insert `stock_ledgers` with negative quantity
   - Reduce `products.stock` by `quantity * factor`

5. **Update party balance**
   - If partial payment: `parties.balance += due_amount`

6. **Update balances by payment mode**
   - `cash` → update **Cash in Hand** wallet
   - `bank` → increment `banks.balance`
   - `wallet` → increment `wallets.balance`
   - `cheque` → no balance update at this stage

7. **Insert `cheques` (if cheque)**
   - `cheque_type = 'received'`
   - `status = 'Issued'`
   - `issue_date`, `due_date`

8. **Sync logging**
   - All inserts/updates are logged to `sync_queries`

**UI note (Sales):** Overall discount fields (Rs./%) are empty by default and only populated when the user enters a value.

## 10) Purchase (Flutter Persistence Flow)

When purchase flow is implemented, it should mirror sales with debit logic:

1. **Insert `transactions`**
   - `transaction_type = 'purchase'`

2. **Insert `transaction_line_items`**
   - One row per item

3. **Update stock**
   - For goods: insert `stock_ledgers` with positive quantity
   - Increase `products.stock` by `quantity * factor`

4. **Update party balance**
   - Increase payable amount (negative balance)

5. **Update balances by payment mode**
   - `cash` → reduce Cash in Hand wallet
   - `bank` → reduce `banks.balance`
   - `wallet` → reduce `wallets.balance`
   - `cheque` → insert cheque with `cheque_type = 'issued'`

6. **Sync logging**
   - All inserts/updates logged to `sync_queries`

## 11) Troubleshooting

### “no such table” errors
- Usually means the downloaded DB was not copied correctly.
- Confirm file is copied to `getDatabasesPath()/exported.db`.
- Confirm table exists with:
  ```sql
  SELECT name FROM sqlite_master WHERE type='table';
  ```

### Copy failures
- Ensure destination directory exists before copying.
- Do not use hardcoded simulator paths.
- If iOS `Documents` path matches `getDatabasesPath()`, do not delete/copy the same file; skip the copy step.

---

If you add new features, update this file to keep the SQLite flow and sync logic aligned.
