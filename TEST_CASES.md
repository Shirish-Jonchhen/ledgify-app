# Ledgify Application - Comprehensive Test Cases

This document outlines the end-to-end test cases for the **Ledgify** application, covering all major features from user authentication to financial report generation.

---

## 1. Authentication & Onboarding
### 1.1 Login & Security
- **TC-AUTH-01: Login with Valid Credentials**
  - **Steps**: Open app -> Enter registered mobile/email -> Submit.
  - **Expected**: User receives OTP or is immediately logged if session exists.
- **TC-AUTH-02: OTP Verification (Success)**
  - **Steps**: Enter correct OTP received via SMS/Email.
  - **Expected**: User is redirected to Dashboard or Company Selection.
- **TC-AUTH-03: OTP Verification (Invalid)**
  - **Steps**: Enter incorrect 6-digit OTP.
  - **Expected**: Error message "Invalid OTP"; focus remains on OTP field.
- **TC-AUTH-04: Resend OTP Timer**
  - **Steps**: Observe "Resend" button after OTP sent.
  - **Expected**: Button is disabled for 60s; label shows countdown.
- **TC-AUTH-05: Logout Flow**
  - **Steps**: More -> Logout -> Confirm.
  - **Expected**: Shared preferences cleared; user redirected to Login Screen; back button disabled.
- **TC-AUTH-06: Session Security**
  - **Steps**: Login -> Minimize app -> Wait 30 mins -> Resume.
  - **Expected**: User remains in the last state (or re-auth if token expired).

### 1.2 Profile & Company Setup
- **TC-PROF-01: New User Company Creation**
  - **Steps**: Login as new user -> Enter Company Name, Address, Category.
  - **Expected**: Company profile created and database initialized.
- **TC-PROF-02: Multi-Company Selection**
  - **Steps**: Login as user with 2+ companies.
  - **Expected**: List shows all companies with relevant details (Name, Role).
- **TC-PROF-03: Edit Company Profile**
  - **Steps**: Profile -> Edit -> Update PAN/VAT number -> Save.
  - **Expected**: Updated info reflected in future PDF report headers.

---

## 2. Party Management
### 2.1 Customer & Supplier Management
- **TC-PARTY-01: Create New Party (Success)**
  - **Steps**: Parties Screen -> Add -> Enter Name, Phone, Opening Balance (Credit/Debit).
  - **Expected**: Party added successfully to the list.
- **TC-PARTY-02: Create Party (Duplicate Name)**
  - **Steps**: Add Party with an existing name.
  - **Expected**: Validation error "Party with this name already exists".
- **TC-PARTY-03: Search & Filter Parties**
  - **Steps**: Use search bar to type part of a party name.
  - **Expected**: List filters in real-time.
- **TC-PARTY-04: Party Detailed Ledger View**
  - **Steps**: Open Party Detail -> Review transaction list.
  - **Expected**: All sales, purchases, and payments related to this party are displayed chronologically.
- **TC-PARTY-05: Bulk Multi-Select Parties**
  - **Steps**: Long press party -> select multiple.
  - **Expected**: Options to delete or bulk edit (if implemented).

---

## 3. Inventory & Items
### 3.1 Item Lifecycle
- **TC-INV-01: Add New Product**
  - **Steps**: Items -> Add -> Set Name, Unit (Pcs/KG), Sale Price, Purchase Price, Opening Stock.
  - **Expected**: Item visible in transaction dropdowns with correct balance.
- **TC-INV-02: Unit Conversion Validation**
  - **Steps**: Purchase item in KG -> Sale in Grams.
  - **Expected**: Stock reduced correctly based on factor (1 KG = 1000g).
- **TC-INV-03: Item Stock Adjustment**
  - **Steps**: Item Detail -> Manually adjust stock +/- -> Save note.
  - **Expected**: Audit log updated; current stock reflects change.
- **TC-INV-04: Low Stock Alert**
  - **Steps**: Set item stock below "Min Stock" level.
  - **Expected**: Dashboard shows alert; item name highlighted in red.
- **TC-INV-05: Search Item by Barcode**
  - **Steps**: Use scanner icon -> scan code.
  - **Expected**: Item details auto-populate in search or transaction.

---

## 4. Transaction Operations
### 4.1 Sales & Purchases
- **TC-TX-01: Cash Sale with Multiple Items**
  - **Steps**: Add Sale -> Add Item A, Item B -> Apply Bill-wise Discount -> Select "Cash".
  - **Expected**: Inventory reduced for both; Total calculated minus discount; Cash balance increased.
- **TC-TX-02: Partial Credit Sale**
  - **Steps**: Sale Total Rs. 1000 -> Paid Rs. 400 (Wallet) -> Remaining Rs. 600 as Credit.
  - **Expected**: Wallet -400; Party Receivable +600; Sale record marked as "Partially Paid".
- **TC-TX-03: Purchase with Additional Charges**
  - **Steps**: Add Purchase -> Add items -> Add "Shipping Charge" (Rs. 100).
  - **Expected**: Total cost increases; Party payable reflects items + charge.
- **TC-TX-04: Multi-item Sales Return**
  - **Steps**: Original Sale involves 3 items -> Return 1 item partially.
  - **Expected**: Original sale linked; inventory restored; credit note issued.

### 4.2 Payments & Wallet Ops
- **TC-TX-05: Record Payment In (Bulk Settlement)**
  - **Steps**: Add Payment In -> Enter amount exceeding one bill.
  - **Expected**: Amount auto-applied to oldest pending bill (FIFO) or manual selection.
- **TC-TX-06: Internal Transfer (Wallet to Bank)**
  - **Steps**: Transfer Rs. 5000 from Petty Cash to SBI Bank.
  - **Expected**: Petty Cash balance -5000; SBI Bank balance +5000; unique transfer reference.

---

## 5. Financial Accounts (Bank & Wallet)
### 5.1 Account Management
- **TC-FIN-01: Create Bank Account (Success)**
  - **Steps**: Banks -> Add Name, IFSC, Branch, Opening Balance.
  - **Expected**: Bank appears in payment dropdowns for all transactions.
- **TC-FIN-02: Manual Balance Correction**
  - **Steps**: Edit Bank -> Change "Current Balance" manually.
  - **Expected**: Discrepancy logged as an "Adjustment" transaction in statement.
- **TC-FIN-03: Cash-in-Hand History**
  - **Steps**: Go to Wallets -> "Cash" detail.
  - **Expected**: Every cash sale and payout recorded; running balance verified.

---

## 6. Reports & Analytics
### 6.1 Report Precision
- **TC-REP-01: Day Book Date Navigation**
  - **Steps**: Day Book -> Navigate to Past Date using calendar.
  - **Expected**: Data refreshes to show ONLY that day's entries.
- **TC-REP-02: Profit & Loss (Negative Result)**
  - **Steps**: Total Expenses > Total Sales for the selected period.
  - **Expected**: "Net Loss" displayed with red negative value.
- **TC-REP-03: Tax Report Calculation**
  - **Steps**: Review VAT collected from Sales vs VAT paid in Purchases.
  - **Expected**: "Tax Liability" correctly shows the difference.
- **TC-REP-04: Outstanding Aging**
  - **Steps**: Open Outstanding Report.
  - **Expected**: Parties grouped by "0-30 days", "30-60 days", etc (if enabled).

### 6.2 Export Verification
- **TC-PDF-01: PDF with Large Data Sets**
  - **Steps**: Generate statement for 500+ transactions.
  - **Expected**: PDF paginates correctly; no crashes; page numbers accurate.
- **TC-PDF-02: Branding & Footer**
  - **Steps**: Review generated PDF.
  - **Expected**: "Ledgify" statement tag in footer; Logo crispness; No overlapping text.

---

## 7. Configuration & UI/UX
- **TC-UI-01: Locale Change (Language Switch)**
  - **Steps**: Settings -> Change Language to Nepali/Hindi.
  - **Expected**: All labels, tooltips, and menu items translate instantly.
- **TC-UI-02: Date Format Toggle**
  - **Steps**: Switch between AD (Gregorian) and BS (Nepali) calendars.
  - **Expected**:
    *   AD: "2026-02-23 AD"
    *   BS: "2082-11-12 BS"
    *   Time remains "10:30 AM" (No AD/BS suffix).
- **TC-UI-03: Empty States**
  - **Steps**: View "Transactions" screen on a fresh account.
  - **Expected**: Illustrations shown with "No transactions yet" message.

---

## 8. Data Sync & Integrity
- **TC-SYNC-01: Offline Transaction Creation**
  - **Steps**: Airplane mode -> Create Payout -> Save.
  - **Expected**: Transaction saved to local SQLite; "Pending Sync" icon shown.
- **TC-SYNC-02: Background Data Sync**
  - **Steps**: Restore internet -> Open app.
  - **Expected**: Icon pulses; status changes to "All data synced".
- **TC-SYNC-03: Conflict Resolution**
  - **Steps**: Edit party on Web Admin -> Edit same party on App offline -> Sync.
  - **Expected**: Handled via "Last Write Wins" or prompt to resolve (project policy).

---

## 9. Boundary & Negative Testing
- **TC-BOUND-01: Max Length Inputs**
  - **Steps**: Enter 500 characters in "Notes" field.
  - **Expected**: Text wraps correctly or is truncated per DB schema.
- **TC-BOUND-02: Future-Date Transactions**
  - **Steps**: Try to set transaction date to year 2050.
  - **Expected**: Restricted to "Today" or reasonable future limit (e.g. +1 year).
- **TC-BOUND-03: Delete Referenced Account**
  - **Steps**: Delete a Bank account that has 500+ transaction history.
  - **Expected**: System suggests "Archive" instead; blocks deletion to maintain history.
- **TC-BOUND-04: Zero Price Entry**
  - **Steps**: Add Sale with Item Sale Price = 0.
  - **Expected**: Warning "Price cannot be zero"; prevents save.

---

## 10. Background Processes & Notifications
### 10.1 Low Stock Alerts
- **TC-NOTIF-01: Low Stock Threshold Hit (Foreground)**
  - **Steps**: Perform a sale that reduces item stock below its `low_stock_limit`.
  - **Expected**: A local notification "Low Stock Alert!" is immediately triggered and displayed while the app is open.
- **TC-NOTIF-02: Low Stock Alert Persistence**
  - **Steps**: Check device notification tray after TC-NOTIF-01.
  - **Expected**: Notification remains in the tray until dismissed or tapped.
- **TC-NOTIF-03: Multiple Low Stock Alerts**
  - **Steps**: Perform sales for two different items, both falling below threshold simultaneously.
  - **Expected**: Two separate notifications are issued, or one stacked notification depending on OS behavior.

### 10.2 Cheque Due Reminders
- **TC-NOTIF-04: Schedule Cheque Reminder (Sale)**
  - **Steps**: Record a Sale with Payment Mode = Cheque. Set Due Date to tomorrow.
  - **Expected**: A scheduled background task is created to trigger a notification at 9:00 AM on the Due Date.
- **TC-NOTIF-05: Schedule Cheque Reminder (Purchase)**
  - **Steps**: Record a Purchase with Payment Mode = Cheque. Set Due Date to next week.
  - **Expected**: A scheduled background task is created to trigger a notification at 9:00 AM on the Due Date.
- **TC-NOTIF-06: Reminder Trigger (Simulated)**
  - **Steps**: Change device time to 9:01 AM on the scheduled Due Date (or create a cheque due in 1 minute for testing).
  - **Expected**: "Cheque Due Reminder" notification appears.

