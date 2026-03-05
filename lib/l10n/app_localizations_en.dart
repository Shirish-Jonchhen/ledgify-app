// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Ledgify';

  @override
  String get dashboard => 'Dashboard';

  @override
  String get cashFlow => 'Cash Flow';

  @override
  String get analytics => 'Analytics';

  @override
  String get monthly => 'Monthly';

  @override
  String get recentTransactions => 'Recent Transactions';

  @override
  String get viewAll => 'View All';

  @override
  String get noRecentTransactions => 'No recent transactions found';

  @override
  String get quickActions => 'Quick Actions';

  @override
  String get deposit => 'Deposit';

  @override
  String get transfer => 'Transfer';

  @override
  String growthThisMonth(String percent) {
    return '$percent% growth this month';
  }

  @override
  String get parties => 'Parties';

  @override
  String get transactions => 'Transactions';

  @override
  String get inventory => 'Inventory';

  @override
  String get more => 'More';

  @override
  String get transactionDetail => 'Transaction Detail';

  @override
  String get totalBalance => 'Total Balance';

  @override
  String get toReceive => 'To Receive';

  @override
  String get toPay => 'To Pay';

  @override
  String get settled => 'Settled';

  @override
  String get search => 'Search';

  @override
  String get date => 'Date';

  @override
  String get balance => 'Balance';

  @override
  String get noTransactions => 'No transactions found';

  @override
  String get addReceiveIn => 'Add Receive In';

  @override
  String get addPayout => 'Add Payout';

  @override
  String get addSale => 'Add Sale';

  @override
  String get addPurchase => 'Add Purchase';

  @override
  String get addExpense => 'Add Expense';

  @override
  String get quickEntry => 'Quick Entry';

  @override
  String get quickPos => 'Quick POS';

  @override
  String get sales => 'Sales';

  @override
  String get purchase => 'Purchase';

  @override
  String get expenses => 'Expenses';

  @override
  String get salesReturn => 'Sales Return';

  @override
  String get purchaseReturn => 'Purchase Return';

  @override
  String get totalBill => 'Total Bill';

  @override
  String get paidAmount => 'Paid Amount';

  @override
  String get pendingBalance => 'Pending Balance';

  @override
  String get grandTotal => 'Grand Total';

  @override
  String get subtotal => 'Subtotal';

  @override
  String get financialBreakdown => 'Financial Breakdown';

  @override
  String get productDiscounts => 'Product Discounts';

  @override
  String get overallDiscount => 'Overall Discount';

  @override
  String get vatTax => 'VAT / Tax';

  @override
  String get additionalCharges => 'Additional Charges';

  @override
  String get paymentMethod => 'Payment Method';

  @override
  String get transactionId => 'Transaction ID';

  @override
  String get itemsProducts => 'Items / Products';

  @override
  String get partyCustomer => 'Party / Customer';

  @override
  String get unknownProduct => 'Unknown Product';

  @override
  String get editParty => 'Edit Party';

  @override
  String get addParty => 'Add Party';

  @override
  String get partyName => 'Party Name';

  @override
  String get phoneNumber => 'Phone Number';

  @override
  String get saving => 'Saving...';

  @override
  String get updating => 'Updating...';

  @override
  String get updateParty => 'Update Party';

  @override
  String get saveParty => 'Save Party';

  @override
  String get address => 'Address';

  @override
  String get taxInfo => 'Tax Info';

  @override
  String get openingBalance => 'Opening Balance';

  @override
  String get youGive => 'You Give';

  @override
  String get youGet => 'You Get';

  @override
  String get invalidPhone => 'Please enter a valid phone number';

  @override
  String get invalidName => 'Please enter a party name';

  @override
  String get invalidBalance => 'Please enter a valid balance';

  @override
  String get editProduct => 'Edit Product';

  @override
  String get productName => 'Product Name';

  @override
  String get updateProduct => 'Update product';

  @override
  String get saveProduct => 'Save Product';

  @override
  String get openingStock => 'Opening Stock';

  @override
  String get goods => 'Goods';

  @override
  String get service => 'Service';

  @override
  String get productType => 'Product Type';

  @override
  String get primaryUnit => 'Primary Unit';

  @override
  String get unitName => 'Unit Name';

  @override
  String get shortName => 'Short Name';

  @override
  String get saveUnit => 'Save Unit';

  @override
  String get general => 'General';

  @override
  String get required => 'Required';

  @override
  String get completeFields => 'Please complete all fields';

  @override
  String get deleteParty => 'Delete Party';

  @override
  String deletePartyConfirm(String name) {
    return 'Are you sure you want to delete $name?';
  }

  @override
  String get selectUnit => 'Select Unit';

  @override
  String get setAnotherPrimaryUnitBeforeDeleting =>
      'Set another primary unit before deleting';

  @override
  String get removeUnit => 'Remove Unit';

  @override
  String get enterValidFactor => 'Please enter a valid factor';

  @override
  String get invalidAmount => 'Invalid amount';

  @override
  String get mustBeGreaterThanOrEqualToZero =>
      'Amount must be greater than or equal to zero';

  @override
  String get creditInfo => 'Credit Info';

  @override
  String get additionalInfo => 'Additional Info';

  @override
  String get stockOverview => 'Stock Overview';

  @override
  String get goodMorning => 'Good Morning';

  @override
  String get goodAfternoon => 'Good Afternoon';

  @override
  String get goodEvening => 'Good Evening';

  @override
  String get switchOrganization => 'Switch Organization';

  @override
  String get notAvailable => 'Not Available';

  @override
  String get addNewOrganization => 'Add New Organization';

  @override
  String get addOrganization => 'Add Organization';

  @override
  String get organizationName => 'Organization Name';

  @override
  String get phoneNumberOptional => 'Phone Number (Optional)';

  @override
  String get nameRequired => 'Organization name is required';

  @override
  String orgCreatedSuccess(String name) {
    return 'Organization \"$name\" created successfully';
  }

  @override
  String get failedCreateOrg => 'Failed to create organization';

  @override
  String switchedTo(String name) {
    return 'Switched to $name';
  }

  @override
  String get syncing => 'Syncing content...';

  @override
  String syncedAt(String time) {
    return 'Synced at $time';
  }

  @override
  String get syncFailed => 'Sync failed';

  @override
  String get unableToLoadDashboard => 'Unable to load dashboard data';

  @override
  String actionNotImplemented(String action) {
    return 'Action \'$action\' not yet implemented';
  }

  @override
  String get settings => 'Settings';

  @override
  String get profile => 'Profile';

  @override
  String get logout => 'Logout';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get save => 'Save';

  @override
  String get edit => 'Edit';

  @override
  String get add => 'Add';

  @override
  String get retry => 'Retry';

  @override
  String get noInternet => 'No internet connection';

  @override
  String get serverError => 'Server Error';

  @override
  String get myAccount => 'My Account';

  @override
  String get personal => 'Personal';

  @override
  String get management => 'Management';

  @override
  String get staffs => 'Staffs';

  @override
  String get darkExperience => 'Dark & sleek experience';

  @override
  String get lightExperience => 'Bright & clear experience';

  @override
  String get organizationAccount => 'Organization Account';

  @override
  String get appearance => 'Appearance';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get lightMode => 'Light Mode';

  @override
  String get language => 'Language';

  @override
  String get change => 'Change';

  @override
  String get loggingOut => 'Logging out...';

  @override
  String get selectLanguage => 'Select Language';

  @override
  String get takePhoto => 'Take Photo';

  @override
  String get chooseFromGallery => 'Choose from Gallery';

  @override
  String get removePhoto => 'Remove Photo';

  @override
  String get editName => 'Edit Name';

  @override
  String get fullName => 'Full Name';

  @override
  String get userDataNotFound => 'User data not found';

  @override
  String get nameCannotBeEmpty => 'Name cannot be empty';

  @override
  String get nameUpdatedSuccessfully => 'Name updated successfully';

  @override
  String get failedToUpdateName => 'Failed to update name';

  @override
  String get profilePhotoUpdatedSuccessfully =>
      'Profile photo updated successfully';

  @override
  String get failedToUpdateProfilePhoto => 'Failed to update profile photo';

  @override
  String get verifiedAt => 'Verified At';

  @override
  String get editOrganizationName => 'Edit Organization Name';

  @override
  String get enterName => 'Enter name';

  @override
  String get editContactNumber => 'Edit Contact Number';

  @override
  String get enterPhoneNumber => 'Enter phone number';

  @override
  String get updatedSuccessfully => 'Updated successfully';

  @override
  String get failedToUpdate => 'Failed to update';

  @override
  String get organizationNotFound => 'Organization not found';

  @override
  String get contact => 'Contact';

  @override
  String get viewReport => 'View Report';

  @override
  String get transactionHistory => 'Transaction History';

  @override
  String get status => 'Status';

  @override
  String get call => 'Call';

  @override
  String get message => 'Message';

  @override
  String get whatsApp => 'WhatsApp';

  @override
  String get addSalesReturn => 'Add Sales Return';

  @override
  String get addPurchaseReturn => 'Add Purchase Return';

  @override
  String get paymentMode => 'Payment Mode';

  @override
  String get cash => 'Cash';

  @override
  String get cheque => 'Cheque';

  @override
  String get chequeNumber => 'Cheque Number';

  @override
  String get issueDate => 'Issue Date';

  @override
  String get dueDate => 'Due Date';

  @override
  String get remarks => 'Remarks';

  @override
  String get applyVat => 'Apply VAT';

  @override
  String get partialPayment => 'Partial Payment';

  @override
  String get selectParty => 'Select Party';

  @override
  String get searchItems => 'Search items...';

  @override
  String get addItem => 'Add Item';

  @override
  String get lineItem => 'Line Item';

  @override
  String get qty => 'Qty';

  @override
  String get unit => 'Unit';

  @override
  String get rate => 'Rate';

  @override
  String get totalAmount => 'Total Amount';

  @override
  String get downloadStatement => 'Download Statement';

  @override
  String get addTransaction => 'Add transaction';

  @override
  String get tapToAddItem => '+ Tap to add item';

  @override
  String get remarksOptional => 'Remarks (Optional)';

  @override
  String get addRemarksHint => 'Add any notes or remarks...';

  @override
  String get selectBank => 'Select bank';

  @override
  String get selectWallet => 'Select wallet';

  @override
  String get noResults => 'No results';

  @override
  String get appliedTax => 'Applied Tax';

  @override
  String get discountAmt => 'Discount (Amt)';

  @override
  String get discountPercent => 'Discount (%)';

  @override
  String get total => 'Total';

  @override
  String get item => 'Item';

  @override
  String get selectProduct => 'Select product';

  @override
  String get enterQty => 'Enter quantity';

  @override
  String get enterRate => 'Enter rate';

  @override
  String get enterDiscount => 'Enter discount';

  @override
  String get saveSale => 'Save Sale';

  @override
  String get savePurchase => 'Save Purchase';

  @override
  String get saveExpense => 'Save Expense';

  @override
  String get receiveIn => 'Receive In';

  @override
  String get payOut => 'Pay Out';

  @override
  String get saveReceipt => 'Save Receipt';

  @override
  String get savePayment => 'Save Payment';

  @override
  String get amount => 'Amount';

  @override
  String get payingBank => 'Paying Bank';

  @override
  String get payingWallet => 'Paying Wallet';

  @override
  String get issuedFromBank => 'Issued From Bank';

  @override
  String get expenseSavedSuccess => 'Expense saved successfully';

  @override
  String get errorSavingExpense => 'Error saving expense';

  @override
  String insufficientBalance(Object amount) {
    return 'Insufficient balance. Available: Rs. $amount';
  }

  @override
  String insufficientBalanceCheque(Object amount) {
    return 'Insufficient balance for cheque. Available: Rs. $amount';
  }

  @override
  String autoTax(Object amount) {
    return 'Auto tax: Rs. $amount';
  }

  @override
  String get partyIsRequired => 'Party is required';

  @override
  String get noBanks => 'No banks available';

  @override
  String get noWallets => 'No wallets available';

  @override
  String get unknownParty => 'Unknown Party';

  @override
  String inclCharges(String amount) {
    return 'Incl. Charges: Rs. $amount';
  }

  @override
  String get pending => 'Pending';

  @override
  String get remaining => 'Remaining';

  @override
  String get adjustFilters => 'Try adjusting your filters';

  @override
  String get unableToLoadTransactions => 'Unable to load transactions';

  @override
  String get tryAgain => 'Try Again';

  @override
  String get deleteTransaction => 'Delete Transaction';

  @override
  String deleteConfirm(String type) {
    return 'Delete $type? This cannot be undone.';
  }

  @override
  String deletedSuccess(String type) {
    return '$type deleted';
  }

  @override
  String get transactionStatement => 'Transaction Statement';

  @override
  String get generated => 'Generated';

  @override
  String get credit => 'Credit';

  @override
  String get debit => 'Debit';

  @override
  String get payment => 'Payment';

  @override
  String get type => 'Type';

  @override
  String get serviceCharge => 'Service Charge';

  @override
  String get noPartiesFound => 'No parties found';

  @override
  String get noPartiesMatch => 'No parties match your search';

  @override
  String get sort => 'Sort';

  @override
  String get all => 'All';

  @override
  String get nameAZ => 'Name (A-Z)';

  @override
  String get nameZA => 'Name (Z-A)';

  @override
  String get balanceLowHigh => 'Balance (Low to High)';

  @override
  String get balanceHighLow => 'Balance (High to Low)';

  @override
  String get latest => 'Latest';

  @override
  String get unableToLoadParties => 'Unable to load parties';

  @override
  String get searchParties => 'Search parties...';

  @override
  String get sortPartiesBy => 'Sort Parties By';

  @override
  String get latestAdded => 'Latest Added';

  @override
  String get products => 'Products';

  @override
  String get units => 'Units';

  @override
  String get addProduct => 'Add product';

  @override
  String get addUnit => 'Add Unit';

  @override
  String get noUnitsYet => 'No units yet';

  @override
  String get noProductsYet => 'No products yet';

  @override
  String get searchProducts => 'Search products...';

  @override
  String get stock => 'Stock';

  @override
  String get price => 'Price';

  @override
  String get deleteProduct => 'Delete Product';

  @override
  String deleteProductConfirm(String name) {
    return 'Delete Product \"$name\"? This cannot be undone.';
  }

  @override
  String get deleteUnit => 'Delete Unit';

  @override
  String deleteUnitConfirm(String name) {
    return 'Delete Unit \"$name\"? This cannot be undone.';
  }

  @override
  String get unableToLoadProducts => 'Unable to load products';

  @override
  String get unableToLoadUnits => 'Unable to load units';

  @override
  String get costPrice => 'Cost Price';

  @override
  String get sellingPrice => 'Selling Price';

  @override
  String get inStock => 'In Stock';

  @override
  String get failedLoadBanks => 'Failed to load banks';

  @override
  String get noBanksAvailable => 'No banks available';

  @override
  String get accountNameNotSet => 'Account name not set';

  @override
  String get accountNumberNotSet => 'Account number not set';

  @override
  String balanceLabel(String amount) {
    return 'Balance: Rs. $amount';
  }

  @override
  String openingLabel(String amount) {
    return 'Opening: Rs. $amount';
  }

  @override
  String get deleteBank => 'Delete Bank';

  @override
  String deleteBankConfirm(String name) {
    return 'Delete Bank \"$name\"? This cannot be undone.';
  }

  @override
  String get failedLoadWallets => 'Failed to load wallets';

  @override
  String get noWalletsAvailable => 'No wallets available';

  @override
  String get cashInHand => 'Cash in Hand';

  @override
  String get deleteWallet => 'Delete Wallet';

  @override
  String deleteWalletConfirm(String name) {
    return 'Delete Wallet \"$name\"? This cannot be undone.';
  }

  @override
  String get bank => 'Bank';

  @override
  String get wallet => 'Wallet';

  @override
  String get banks => 'Banks';

  @override
  String get wallets => 'Wallets';

  @override
  String get cheques => 'Cheques';

  @override
  String get received => 'Received';

  @override
  String get issued => 'Issued';

  @override
  String get noChequesFound => 'No cheques found';

  @override
  String get cleared => 'Cleared';

  @override
  String get deposited => 'Deposited';

  @override
  String get bounced => 'Bounced';

  @override
  String get cancelled => 'Cancelled';

  @override
  String chequeNo(String number) {
    return 'No: $number';
  }

  @override
  String get toBank => 'To Bank';

  @override
  String get fromBank => 'From Bank';

  @override
  String get notLinked => 'Not Linked';

  @override
  String get cashOut => 'Cash Out';

  @override
  String get withdrawClear => 'Withdraw/Clear';

  @override
  String get selectBankDeposit => 'Select Bank for Deposit';

  @override
  String get noBanksDeposit => 'No banks available for deposit.';

  @override
  String get chequeDepositSuccess => 'Cheque deposited to bank successfully.';

  @override
  String get chequeCashOutSuccess => 'Cheque cashed out successfully.';

  @override
  String get chequeClearSuccess => 'Cheque cleared successfully.';

  @override
  String get bankDetail => 'Bank Detail';

  @override
  String get bankStatementTransactions => 'Bank Statements & Transactions';

  @override
  String get currentBalance => 'Current Balance';

  @override
  String get noBankTransactions => 'No bank transactions found';

  @override
  String get failedLoadBankStatements => 'Unable to load bank statements';

  @override
  String get bankAccountStatement => 'Bank Account Statement';

  @override
  String get noTransactionsFound => 'No transactions found';

  @override
  String get walletDetail => 'Wallet Detail';

  @override
  String get walletTransactions => 'Wallet Transactions';

  @override
  String get systemWallet => 'SYSTEM WALLET';

  @override
  String get noWalletTransactions => 'No wallet transactions found';

  @override
  String get failedLoadWalletTransactions =>
      'Unable to load wallet transactions';

  @override
  String get walletStatement => 'Wallet Statement';

  @override
  String get productDetail => 'Product Detail';

  @override
  String get pricing => 'Pricing';

  @override
  String get profitMargin => 'Profit Margin';

  @override
  String get lossMargin => 'Loss Margin';

  @override
  String get stockInformation => 'Stock Information';

  @override
  String get stockValue => 'Stock Value';

  @override
  String get lowStockAlert => 'Low stock alert - Consider restocking';

  @override
  String get outOfStock => 'Out of stock';

  @override
  String get unitWisePricing => 'Unit-wise Pricing';

  @override
  String get factor => 'Factor';

  @override
  String get primary => 'PRIMARY';

  @override
  String get createdAt => 'Created At';

  @override
  String get updatedAt => 'Updated At';

  @override
  String get somethingWentWrong => 'Something went wrong';

  @override
  String get failedToDelete => 'Failed to delete';

  @override
  String numUnits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count units',
      one: '1 unit',
    );
    return '$_temp0';
  }

  @override
  String get cost => 'Cost';

  @override
  String get selling => 'Selling';

  @override
  String get reports => 'Reports';

  @override
  String get financialReports => 'Financial Reports';

  @override
  String get salesInventory => 'Sales & Inventory';

  @override
  String get bankingOthers => 'Banking & Others';

  @override
  String get transactionSummary => 'Transaction Summary';

  @override
  String get transactionSummaryDesc => 'Overview of all transaction types';

  @override
  String get profitLoss => 'Profit & Loss';

  @override
  String get profitLossDesc => 'Revenue vs expenditure breakdown';

  @override
  String get partyLedger => 'Party Ledger';

  @override
  String get partyLedgerDesc => 'Detailed statement for a specific party';

  @override
  String get taxReport => 'Tax Report';

  @override
  String get taxReportDesc => 'Summary of VAT collected and paid';

  @override
  String get salesPurchase => 'Sales & Purchase';

  @override
  String get salesPurchaseDesc => 'Detailed list of sales and purchases';

  @override
  String get stockReport => 'Stock Report';

  @override
  String get stockReportDesc => 'Current inventory status and value';

  @override
  String get cashBankBook => 'Cash & Bank Book';

  @override
  String get cashBankBookDesc => 'Detailed account movements';

  @override
  String get outstandingReport => 'Outstanding Report';

  @override
  String get outstandingReportDesc => 'Receivables & payables summary';

  @override
  String get chequeReport => 'Cheque Report';

  @override
  String get chequeReportDesc => 'Tracking of all cheques and statuses';

  @override
  String get dayBook => 'Day Book';

  @override
  String get dayBookDesc => 'All transactions for a selected date';

  @override
  String get expenseCategory => 'Expense by Category';

  @override
  String get expenseCategoryDesc => 'Spending breakdown by categories';

  @override
  String get remainingToPay => 'To Pay';

  @override
  String get remainingToReceive => 'To Receive';

  @override
  String get attachmentLabel => 'Attachment (Receipt/Bill)';

  @override
  String get tapToAddImage => 'Tap to add image';

  @override
  String get failedToPickImage => 'Failed to pick image';

  @override
  String get system => 'System';

  @override
  String get receivingBank => 'Receiving Bank';

  @override
  String get receivingWallet => 'Receiving Wallet';

  @override
  String get searchOrAddNew => 'Search or add new...';

  @override
  String get failedToAddParty => 'Failed to add party';

  @override
  String get amountMustBeGreaterThanZero => 'Amount must be greater than 0';

  @override
  String get chooseIssuedBank => 'Choose issued bank';

  @override
  String get enterChequeNumber => 'Enter cheque number';

  @override
  String paidAmountFull(String amount) {
    return 'Paid amount: Rs. $amount (full)';
  }

  @override
  String get paidRemainingMustEqualTotal =>
      'Paid + remaining must equal total amount.';

  @override
  String get addAtLeastOneItem => 'Add at least one item';

  @override
  String get paidAmountCannotExceedTotal => 'Paid amount cannot exceed total';

  @override
  String get salesReturnSaved => 'Sales return saved';

  @override
  String get saveSalesReturn => 'Save Sales Return';

  @override
  String get failedToSaveSale => 'Failed to save sale';

  @override
  String get totalAfterDiscount => 'Total after discount';

  @override
  String get completeAllFields => 'Complete all fields';

  @override
  String discountMustBeBetween(String max) {
    return 'Discount must be between 0 and $max';
  }

  @override
  String defaultPrice(String amount) {
    return 'Default price: Rs. $amount';
  }

  @override
  String get quantity => 'Quantity';

  @override
  String get today => 'Today';

  @override
  String get thisWeek => 'This Week';

  @override
  String get thisMonth => 'This Month';

  @override
  String get lastMonth => 'Last Month';

  @override
  String get thisQuarter => 'This Quarter';

  @override
  String get thisYear => 'This Year';

  @override
  String get custom => 'Custom';

  @override
  String get moneyInCredits => 'MONEY IN (Credits)';

  @override
  String get moneyOutDebits => 'MONEY OUT (Debits)';

  @override
  String get paymentIn => 'Payment In';

  @override
  String get paymentOut => 'Payment Out';

  @override
  String get purchaseReturns => 'Purchase Returns';

  @override
  String get salesReturns => 'Sales Returns';

  @override
  String get purchases => 'Purchases';

  @override
  String get totalInflow => 'Total Inflow';

  @override
  String get totalOutflow => 'Total Outflow';

  @override
  String get netSurplus => 'Net Surplus';

  @override
  String get netDeficit => 'Net Deficit';

  @override
  String get inflow => 'Inflow';

  @override
  String get outflow => 'Outflow';

  @override
  String nTransactions(int count) {
    return '$count transactions';
  }

  @override
  String nParties(int count) {
    return '$count parties';
  }

  @override
  String nCategories(int count) {
    return '$count categories';
  }

  @override
  String nItems(String count) {
    return '$count Items';
  }

  @override
  String get revenue => 'Revenue';

  @override
  String get expenditure => 'Expenditure';

  @override
  String get grossIncome => 'Gross Income';

  @override
  String get totalExpenditure => 'Total Expenditure';

  @override
  String get netProfit => 'Net Profit';

  @override
  String get netLoss => 'Net Loss';

  @override
  String get selectPartyToViewLedger => 'Select a party to view ledger';

  @override
  String get opening => 'Opening';

  @override
  String get closing => 'Closing';

  @override
  String get from => 'From';

  @override
  String get to => 'To';

  @override
  String get taxCollected => 'Tax Collected';

  @override
  String get taxPaid => 'Tax Paid';

  @override
  String get netPayable => 'Net Payable';

  @override
  String totalCount(int count) {
    return 'Total Count: $count';
  }

  @override
  String totalAmountLabel(String amount) {
    return 'Total Amount: Rs. $amount';
  }

  @override
  String get mode => 'Mode';

  @override
  String get totalValue => 'Total Value';

  @override
  String get lowStock => 'Low Stock';

  @override
  String get val => 'Val';

  @override
  String get selectAccount => 'Select Account';

  @override
  String get noAccountsFound => 'No accounts found';

  @override
  String get noRecordsFound => 'No records found';

  @override
  String get bal => 'Bal';

  @override
  String get noReceivables => 'No receivables';

  @override
  String get noPayables => 'No payables';

  @override
  String get totalCheques => 'Total Cheques';

  @override
  String get pendingVal => 'Pending Val';

  @override
  String get noChequesFoundReport => 'No cheques found';

  @override
  String get out => 'Out';

  @override
  String get in_ => 'In';

  @override
  String get due => 'Due';

  @override
  String get no_ => 'No';

  @override
  String get noTransactionsOnThisDay => 'No transactions on this day';

  @override
  String get totalExpenses => 'Total Expenses';

  @override
  String get distribution => 'Distribution';

  @override
  String get breakdown => 'BREAKDOWN';

  @override
  String get noExpensesRecorded => 'No expenses recorded';

  @override
  String get net => 'Net';

  @override
  String get selectOption => 'Select Option';

  @override
  String get searchEllipsis => 'Search...';

  @override
  String get noResultsFound => 'No results found';

  @override
  String get filterTransactions => 'Filter Transactions';

  @override
  String get resetAll => 'Reset All';

  @override
  String get transactionTypes => 'Transaction Types';

  @override
  String get paymentStatus => 'Payment Status';

  @override
  String get dateRange => 'Date Range';

  @override
  String get party => 'Party';

  @override
  String get amountRange => 'Amount Range';

  @override
  String get noBanksFound => 'No banks found';

  @override
  String get noWalletsFound => 'No wallets found';

  @override
  String get fullyPaid => 'Fully Paid';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get select => 'Select';

  @override
  String get targetParty => 'Target Party';

  @override
  String get loading => 'Loading...';

  @override
  String get errorLoading => 'Error loading';

  @override
  String get minAmount => 'Min Amount';

  @override
  String get maxAmount => 'Max Amount';

  @override
  String get applyFilters => 'Apply Filters';

  @override
  String get filtersAreActive => 'Filters are active';

  @override
  String get clearAll => 'Clear All';

  @override
  String get sale => 'Sale';

  @override
  String get payout => 'Payout';
}
