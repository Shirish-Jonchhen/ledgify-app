# Staff Management & Access Control Documentation

## 1. Feature Description
The Staff Management feature allows an Organization Owner to add employees (staff) to their company. Each staff member is assigned a specific **Role** and **Permissions** that restrict what they can see and do within the application. 

### Key Capabilities:
*   **Multi-tenant Isolation**: Staff can only access data belonging to their specific organization.
*   **Role-Based Access Control (RBAC)**: Fine-grained permissions (e.g., Sales staff can create transactions but cannot delete them).
*   **Secure Authentication**: Staff log in using a combination of their Organization context and unique credentials.
*   **Real-time Collaboration**: Changes made by one staff member are synced to all other staff members in the same company.

---

## 2. High-Level Architecture
We utilize a **Hybrid Hub-and-Spoke** model for data flow:
1.  **Hub (Supabase)**: The central source of truth for all organizations.
2.  **Spoke (Mobile Device)**: Each device maintains a local SQLite (Drift) database for offline-first performance.
3.  **Sync Engine**: A background service that manages the exchange of "differential changes" (diffs) between the device and the server.

---

## 3. Code-Level Implementation: Staff Authentication

### Database Schema (Supabase)
We use the existing `organization_users` table which is decoupled from the primary `users` (Owners) table to allow for different login methods.

```sql
-- staff login credentials
CREATE TABLE organization_users (
    id UUID PRIMARY KEY,
    organization_id UUID REFERENCES organizations(id),
    username TEXT UNIQUE,
    password TEXT, -- Encrypted Hash
    role TEXT, -- e.g., 'SALES', 'ADMIN'
    ...
);
```

### Authentication Flow (Flutter)
Staff do not use Phone/OTP like Owners. Instead, they use a **Username/Password** flow.
1.  **Login Request**: The app sends `username`, `password`, and `organization_id` to a custom Supabase Edge Function or Auth service.
2.  **Session Creation**: If valid, the server returns a JWT containing the `org_user_id` and `organization_id` in the claims.
3.  **Persistence**: The Flutter app stores the `org_user_id` in `StorageHelper` to tag all future local transactions.

---

## 4. Code-Level Implementation: Supabase Syncing

### Differential Sync Strategy
The app uses a "Last Synced At" timestamp to pull only new changes and a "Sync Query Ledger" to push local changes.

#### 1. Tracking Local Changes (The Ledger)
Every time a staff member performs an action (e.g., adds a sale), a record is added to the `sync_queries` table.
```dart
// Location: lib/src/features/sync/domain/entities/sync_query_model.dart
class SyncQueryModel {
  final String tableName;
  final String operation; // 'INSERT', 'UPDATE', 'DELETE'
  final Map<String, dynamic> values;
  final DateTime timestamp;
}
```

#### 2. The Isolate-Based Sync (Performance)
To prevent UI lag during large updates, syncing occurs in a background **Isolate**.
```dart
// Location: lib/src/features/sync/data/repositories/sync_repository_impl.dart
Future<void> _syncIsolateEntry(_SyncIsolateParams params) async {
    // 1. Pack local changes into a payload
    // 2. POST to /sync endpoint with last_synced_at
    // 3. Receive new changes from other staff
}
```

### Conflict Resolution & Multi-User Sync
When **Staff A** and **Staff B** both update the same organization:

1.  **Atomicity**: We use PostgreSQL incremental updates (`balance = balance + 50`) rather than fixed values (`balance = 500`) to ensure mathematical correctness across concurrent writes.
2.  **Last Write Wins (LWW)**: For non-mathematical fields (like a Party's name), the record with the latest `updated_at` timestamp on the server wins the conflict.
3.  **Realtime Broadcast**: Staff B's device listens for changes. When Staff A's push is successful, Supabase broadcasts an event. Staff B's `SyncService` receives this and calls `_applyServerChanges` to refresh the local UI.

---

## 5. Permissions & Role-Based Access Control (RBAC)

The system uses a granular permission model to control access to specific features and actions. This is managed through three primary tables.

### Database Tables:
1.  **`permissions`**: Defines the "catalog" of available actions in the system.
    *   `feature`: The module (e.g., `inventory`, `transactions`, `parties`).
    *   `action`: The verb (e.g., `view`, `create`, `edit`, `delete`, `export`).
    *   *Example*: `(feature: 'transactions', action: 'delete')`.

2.  **`organization_user_permissions`**: A mapping table that assigns specific permissions from the catalog to a specific staff member.
    *   `organization_user_id`: Link to the staff member.
    *   `permission_id`: Link to the specific permission.

3.  **`organization_users`**: Stores the high-level `role` (e.g., `Sales`, `Admin`), which can be used for quick UI defaults, though granular permissions should always be checked for actual data operations.

### Staff Authorization Flow:
1.  **On App Initialization**: When a staff member logs in, the app fetches all their assigned permissions from `organization_user_permissions`.
2.  **Local Storage**: These permissions are stored in the local SQLite database so that access control works even when **offline**.
3.  **Permission Guard**: A `PermissionCubit` or `PermissionService` in Flutter provides methods like `can(feature, action)` to the rest of the app.

---

## 6. Security (Row Level Security)

To ensure Total Data Isolation and Permission Integrity, Supabase RLS policies utilize these tables on every request.

### Example: Transaction Deletion Security
This policy prevents a staff member from deleting a transaction even if they managed to call the API, unless they have the explicit 'delete' permission.

```sql
CREATE POLICY "Staff can delete transactions only if permitted"
ON transactions
FOR DELETE
USING (
  EXISTS (
    SELECT 1 FROM organization_user_permissions oup
    JOIN permissions p ON p.id = oup.permission_id
    WHERE oup.organization_user_id = auth.uid()
    AND p.feature = 'transactions'
    AND p.action = 'delete'
  )
);
```

---

## 8. UI Hardening: Dynamic Interface (Feature Hiding)

When a staff member is logged in, the application should dynamically adapt the UI to hide unauthorized features. This prevents confusion (users seeing buttons that don't work) and enhances security.

### How to Implement in Flutter:

#### 1. The Global Permission Cubit
We maintain a `PermissionCubit` that holds the current session's permissions in memory.

```dart
class PermissionCubit extends Cubit<PermissionState> {
  // Returns true if User is Owner OR if Staff has specific permission
  bool can(String feature, String action) {
    if (state.isOwner) return true;
    return state.permissions[feature]?.contains(action) ?? false;
  }
}
```

#### 2. Component-Level Hiding (The "Wrapper" Component)
Create a reusable wrapper widget to simplify UI logic.

```dart
class NeedPermission extends StatelessWidget {
  final String feature;
  final String action;
  final Widget child;

  const NeedPermission({required this.feature, required this.action, required this.child});

  @override
  Widget build(BuildContext context) {
    final hasAccess = context.watch<PermissionCubit>().can(feature, action);
    return hasAccess ? child : const SizedBox.shrink();
  }
}

// Usage in UI:
NeedPermission(
  feature: 'transactions',
  action: 'delete',
  child: DeleteButton(onTap: () => ...),
)
```

#### 3. Menu/Navigation Filtering
Before building the Dashboard or Side Drawer, filter the list of available modules.

```dart
final allModules = [
  ModuleItem(title: 'Inventory', route: '/inventory', feature: 'inventory'),
  ModuleItem(title: 'Transactions', route: '/transactions', feature: 'transactions'),
];

// Logic to filter:
final visibleModules = allModules.where(
  (m) => context.read<PermissionCubit>().can(m.feature, 'view')
).toList();
```

---

## 9. Final Checklist
- [ ] Add `organization_id` to all entity-related tables (Transactions, Parties, Inventory).
- [ ] Seed the `permissions` table with all possible feature/action combinations.
- [ ] Implement `PermissionCubit` in Flutter to toggle UI visibility based on `organization_user_permissions`.
- [ ] Create `NeedPermission` wrapper widget for granular button-level visibility.
- [ ] Create Supabase Edge Function `/sync` to handle the incoming `SyncQueryModel` array and return the server diff.
- [ ] Update `SyncService` to auto-trigger when `connectivity_plus` detects the device is back online.
