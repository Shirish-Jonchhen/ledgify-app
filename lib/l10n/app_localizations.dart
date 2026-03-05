import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ne.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ne'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Ledgify'**
  String get appName;

  /// No description provided for @dashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get dashboard;

  /// No description provided for @cashFlow.
  ///
  /// In en, this message translates to:
  /// **'Cash Flow'**
  String get cashFlow;

  /// No description provided for @analytics.
  ///
  /// In en, this message translates to:
  /// **'Analytics'**
  String get analytics;

  /// No description provided for @monthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get monthly;

  /// No description provided for @recentTransactions.
  ///
  /// In en, this message translates to:
  /// **'Recent Transactions'**
  String get recentTransactions;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get viewAll;

  /// No description provided for @noRecentTransactions.
  ///
  /// In en, this message translates to:
  /// **'No recent transactions found'**
  String get noRecentTransactions;

  /// No description provided for @quickActions.
  ///
  /// In en, this message translates to:
  /// **'Quick Actions'**
  String get quickActions;

  /// No description provided for @deposit.
  ///
  /// In en, this message translates to:
  /// **'Deposit'**
  String get deposit;

  /// No description provided for @transfer.
  ///
  /// In en, this message translates to:
  /// **'Transfer'**
  String get transfer;

  /// No description provided for @growthThisMonth.
  ///
  /// In en, this message translates to:
  /// **'{percent}% growth this month'**
  String growthThisMonth(String percent);

  /// No description provided for @parties.
  ///
  /// In en, this message translates to:
  /// **'Parties'**
  String get parties;

  /// No description provided for @transactions.
  ///
  /// In en, this message translates to:
  /// **'Transactions'**
  String get transactions;

  /// No description provided for @inventory.
  ///
  /// In en, this message translates to:
  /// **'Inventory'**
  String get inventory;

  /// No description provided for @more.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get more;

  /// No description provided for @transactionDetail.
  ///
  /// In en, this message translates to:
  /// **'Transaction Detail'**
  String get transactionDetail;

  /// No description provided for @totalBalance.
  ///
  /// In en, this message translates to:
  /// **'Total Balance'**
  String get totalBalance;

  /// No description provided for @toReceive.
  ///
  /// In en, this message translates to:
  /// **'To Receive'**
  String get toReceive;

  /// No description provided for @toPay.
  ///
  /// In en, this message translates to:
  /// **'To Pay'**
  String get toPay;

  /// No description provided for @settled.
  ///
  /// In en, this message translates to:
  /// **'Settled'**
  String get settled;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @balance.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get balance;

  /// No description provided for @noTransactions.
  ///
  /// In en, this message translates to:
  /// **'No transactions found'**
  String get noTransactions;

  /// No description provided for @addReceiveIn.
  ///
  /// In en, this message translates to:
  /// **'Add Receive In'**
  String get addReceiveIn;

  /// No description provided for @addPayout.
  ///
  /// In en, this message translates to:
  /// **'Add Payout'**
  String get addPayout;

  /// No description provided for @addSale.
  ///
  /// In en, this message translates to:
  /// **'Add Sale'**
  String get addSale;

  /// No description provided for @addPurchase.
  ///
  /// In en, this message translates to:
  /// **'Add Purchase'**
  String get addPurchase;

  /// No description provided for @addExpense.
  ///
  /// In en, this message translates to:
  /// **'Add Expense'**
  String get addExpense;

  /// No description provided for @quickEntry.
  ///
  /// In en, this message translates to:
  /// **'Quick Entry'**
  String get quickEntry;

  /// No description provided for @quickPos.
  ///
  /// In en, this message translates to:
  /// **'Quick POS'**
  String get quickPos;

  /// No description provided for @sales.
  ///
  /// In en, this message translates to:
  /// **'Sales'**
  String get sales;

  /// No description provided for @purchase.
  ///
  /// In en, this message translates to:
  /// **'Purchase'**
  String get purchase;

  /// No description provided for @expenses.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get expenses;

  /// No description provided for @salesReturn.
  ///
  /// In en, this message translates to:
  /// **'Sales Return'**
  String get salesReturn;

  /// No description provided for @purchaseReturn.
  ///
  /// In en, this message translates to:
  /// **'Purchase Return'**
  String get purchaseReturn;

  /// No description provided for @totalBill.
  ///
  /// In en, this message translates to:
  /// **'Total Bill'**
  String get totalBill;

  /// No description provided for @paidAmount.
  ///
  /// In en, this message translates to:
  /// **'Paid Amount'**
  String get paidAmount;

  /// No description provided for @pendingBalance.
  ///
  /// In en, this message translates to:
  /// **'Pending Balance'**
  String get pendingBalance;

  /// No description provided for @grandTotal.
  ///
  /// In en, this message translates to:
  /// **'Grand Total'**
  String get grandTotal;

  /// No description provided for @subtotal.
  ///
  /// In en, this message translates to:
  /// **'Subtotal'**
  String get subtotal;

  /// No description provided for @financialBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Financial Breakdown'**
  String get financialBreakdown;

  /// No description provided for @productDiscounts.
  ///
  /// In en, this message translates to:
  /// **'Product Discounts'**
  String get productDiscounts;

  /// No description provided for @overallDiscount.
  ///
  /// In en, this message translates to:
  /// **'Overall Discount'**
  String get overallDiscount;

  /// No description provided for @vatTax.
  ///
  /// In en, this message translates to:
  /// **'VAT / Tax'**
  String get vatTax;

  /// No description provided for @additionalCharges.
  ///
  /// In en, this message translates to:
  /// **'Additional Charges'**
  String get additionalCharges;

  /// No description provided for @paymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Payment Method'**
  String get paymentMethod;

  /// No description provided for @transactionId.
  ///
  /// In en, this message translates to:
  /// **'Transaction ID'**
  String get transactionId;

  /// No description provided for @itemsProducts.
  ///
  /// In en, this message translates to:
  /// **'Items / Products'**
  String get itemsProducts;

  /// No description provided for @partyCustomer.
  ///
  /// In en, this message translates to:
  /// **'Party / Customer'**
  String get partyCustomer;

  /// No description provided for @unknownProduct.
  ///
  /// In en, this message translates to:
  /// **'Unknown Product'**
  String get unknownProduct;

  /// No description provided for @editParty.
  ///
  /// In en, this message translates to:
  /// **'Edit Party'**
  String get editParty;

  /// No description provided for @addParty.
  ///
  /// In en, this message translates to:
  /// **'Add Party'**
  String get addParty;

  /// No description provided for @partyName.
  ///
  /// In en, this message translates to:
  /// **'Party Name'**
  String get partyName;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneNumber;

  /// No description provided for @saving.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get saving;

  /// No description provided for @updating.
  ///
  /// In en, this message translates to:
  /// **'Updating...'**
  String get updating;

  /// No description provided for @updateParty.
  ///
  /// In en, this message translates to:
  /// **'Update Party'**
  String get updateParty;

  /// No description provided for @saveParty.
  ///
  /// In en, this message translates to:
  /// **'Save Party'**
  String get saveParty;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @taxInfo.
  ///
  /// In en, this message translates to:
  /// **'Tax Info'**
  String get taxInfo;

  /// No description provided for @openingBalance.
  ///
  /// In en, this message translates to:
  /// **'Opening Balance'**
  String get openingBalance;

  /// No description provided for @youGive.
  ///
  /// In en, this message translates to:
  /// **'You Give'**
  String get youGive;

  /// No description provided for @youGet.
  ///
  /// In en, this message translates to:
  /// **'You Get'**
  String get youGet;

  /// No description provided for @invalidPhone.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid phone number'**
  String get invalidPhone;

  /// No description provided for @invalidName.
  ///
  /// In en, this message translates to:
  /// **'Please enter a party name'**
  String get invalidName;

  /// No description provided for @invalidBalance.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid balance'**
  String get invalidBalance;

  /// No description provided for @editProduct.
  ///
  /// In en, this message translates to:
  /// **'Edit Product'**
  String get editProduct;

  /// No description provided for @productName.
  ///
  /// In en, this message translates to:
  /// **'Product Name'**
  String get productName;

  /// No description provided for @updateProduct.
  ///
  /// In en, this message translates to:
  /// **'Update product'**
  String get updateProduct;

  /// No description provided for @saveProduct.
  ///
  /// In en, this message translates to:
  /// **'Save Product'**
  String get saveProduct;

  /// No description provided for @openingStock.
  ///
  /// In en, this message translates to:
  /// **'Opening Stock'**
  String get openingStock;

  /// No description provided for @goods.
  ///
  /// In en, this message translates to:
  /// **'Goods'**
  String get goods;

  /// No description provided for @service.
  ///
  /// In en, this message translates to:
  /// **'Service'**
  String get service;

  /// No description provided for @productType.
  ///
  /// In en, this message translates to:
  /// **'Product Type'**
  String get productType;

  /// No description provided for @primaryUnit.
  ///
  /// In en, this message translates to:
  /// **'Primary Unit'**
  String get primaryUnit;

  /// No description provided for @unitName.
  ///
  /// In en, this message translates to:
  /// **'Unit Name'**
  String get unitName;

  /// No description provided for @shortName.
  ///
  /// In en, this message translates to:
  /// **'Short Name'**
  String get shortName;

  /// No description provided for @saveUnit.
  ///
  /// In en, this message translates to:
  /// **'Save Unit'**
  String get saveUnit;

  /// No description provided for @general.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get general;

  /// No description provided for @required.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get required;

  /// No description provided for @completeFields.
  ///
  /// In en, this message translates to:
  /// **'Please complete all fields'**
  String get completeFields;

  /// No description provided for @deleteParty.
  ///
  /// In en, this message translates to:
  /// **'Delete Party'**
  String get deleteParty;

  /// No description provided for @deletePartyConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete {name}?'**
  String deletePartyConfirm(String name);

  /// No description provided for @selectUnit.
  ///
  /// In en, this message translates to:
  /// **'Select Unit'**
  String get selectUnit;

  /// No description provided for @setAnotherPrimaryUnitBeforeDeleting.
  ///
  /// In en, this message translates to:
  /// **'Set another primary unit before deleting'**
  String get setAnotherPrimaryUnitBeforeDeleting;

  /// No description provided for @removeUnit.
  ///
  /// In en, this message translates to:
  /// **'Remove Unit'**
  String get removeUnit;

  /// No description provided for @enterValidFactor.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid factor'**
  String get enterValidFactor;

  /// No description provided for @invalidAmount.
  ///
  /// In en, this message translates to:
  /// **'Invalid amount'**
  String get invalidAmount;

  /// No description provided for @mustBeGreaterThanOrEqualToZero.
  ///
  /// In en, this message translates to:
  /// **'Amount must be greater than or equal to zero'**
  String get mustBeGreaterThanOrEqualToZero;

  /// No description provided for @creditInfo.
  ///
  /// In en, this message translates to:
  /// **'Credit Info'**
  String get creditInfo;

  /// No description provided for @additionalInfo.
  ///
  /// In en, this message translates to:
  /// **'Additional Info'**
  String get additionalInfo;

  /// No description provided for @stockOverview.
  ///
  /// In en, this message translates to:
  /// **'Stock Overview'**
  String get stockOverview;

  /// No description provided for @goodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good Morning'**
  String get goodMorning;

  /// No description provided for @goodAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good Afternoon'**
  String get goodAfternoon;

  /// No description provided for @goodEvening.
  ///
  /// In en, this message translates to:
  /// **'Good Evening'**
  String get goodEvening;

  /// No description provided for @switchOrganization.
  ///
  /// In en, this message translates to:
  /// **'Switch Organization'**
  String get switchOrganization;

  /// No description provided for @notAvailable.
  ///
  /// In en, this message translates to:
  /// **'Not Available'**
  String get notAvailable;

  /// No description provided for @addNewOrganization.
  ///
  /// In en, this message translates to:
  /// **'Add New Organization'**
  String get addNewOrganization;

  /// No description provided for @addOrganization.
  ///
  /// In en, this message translates to:
  /// **'Add Organization'**
  String get addOrganization;

  /// No description provided for @organizationName.
  ///
  /// In en, this message translates to:
  /// **'Organization Name'**
  String get organizationName;

  /// No description provided for @phoneNumberOptional.
  ///
  /// In en, this message translates to:
  /// **'Phone Number (Optional)'**
  String get phoneNumberOptional;

  /// No description provided for @nameRequired.
  ///
  /// In en, this message translates to:
  /// **'Organization name is required'**
  String get nameRequired;

  /// No description provided for @orgCreatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Organization \"{name}\" created successfully'**
  String orgCreatedSuccess(String name);

  /// No description provided for @failedCreateOrg.
  ///
  /// In en, this message translates to:
  /// **'Failed to create organization'**
  String get failedCreateOrg;

  /// No description provided for @switchedTo.
  ///
  /// In en, this message translates to:
  /// **'Switched to {name}'**
  String switchedTo(String name);

  /// No description provided for @syncing.
  ///
  /// In en, this message translates to:
  /// **'Syncing content...'**
  String get syncing;

  /// No description provided for @syncedAt.
  ///
  /// In en, this message translates to:
  /// **'Synced at {time}'**
  String syncedAt(String time);

  /// No description provided for @syncFailed.
  ///
  /// In en, this message translates to:
  /// **'Sync failed'**
  String get syncFailed;

  /// No description provided for @unableToLoadDashboard.
  ///
  /// In en, this message translates to:
  /// **'Unable to load dashboard data'**
  String get unableToLoadDashboard;

  /// No description provided for @actionNotImplemented.
  ///
  /// In en, this message translates to:
  /// **'Action \'{action}\' not yet implemented'**
  String actionNotImplemented(String action);

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @noInternet.
  ///
  /// In en, this message translates to:
  /// **'No internet connection'**
  String get noInternet;

  /// No description provided for @serverError.
  ///
  /// In en, this message translates to:
  /// **'Server Error'**
  String get serverError;

  /// No description provided for @myAccount.
  ///
  /// In en, this message translates to:
  /// **'My Account'**
  String get myAccount;

  /// No description provided for @personal.
  ///
  /// In en, this message translates to:
  /// **'Personal'**
  String get personal;

  /// No description provided for @management.
  ///
  /// In en, this message translates to:
  /// **'Management'**
  String get management;

  /// No description provided for @staffs.
  ///
  /// In en, this message translates to:
  /// **'Staffs'**
  String get staffs;

  /// No description provided for @darkExperience.
  ///
  /// In en, this message translates to:
  /// **'Dark & sleek experience'**
  String get darkExperience;

  /// No description provided for @lightExperience.
  ///
  /// In en, this message translates to:
  /// **'Bright & clear experience'**
  String get lightExperience;

  /// No description provided for @organizationAccount.
  ///
  /// In en, this message translates to:
  /// **'Organization Account'**
  String get organizationAccount;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkMode;

  /// No description provided for @lightMode.
  ///
  /// In en, this message translates to:
  /// **'Light Mode'**
  String get lightMode;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @change.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get change;

  /// No description provided for @loggingOut.
  ///
  /// In en, this message translates to:
  /// **'Logging out...'**
  String get loggingOut;

  /// No description provided for @selectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get selectLanguage;

  /// No description provided for @takePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take Photo'**
  String get takePhoto;

  /// No description provided for @chooseFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from Gallery'**
  String get chooseFromGallery;

  /// No description provided for @removePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove Photo'**
  String get removePhoto;

  /// No description provided for @editName.
  ///
  /// In en, this message translates to:
  /// **'Edit Name'**
  String get editName;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullName;

  /// No description provided for @userDataNotFound.
  ///
  /// In en, this message translates to:
  /// **'User data not found'**
  String get userDataNotFound;

  /// No description provided for @nameCannotBeEmpty.
  ///
  /// In en, this message translates to:
  /// **'Name cannot be empty'**
  String get nameCannotBeEmpty;

  /// No description provided for @nameUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Name updated successfully'**
  String get nameUpdatedSuccessfully;

  /// No description provided for @failedToUpdateName.
  ///
  /// In en, this message translates to:
  /// **'Failed to update name'**
  String get failedToUpdateName;

  /// No description provided for @profilePhotoUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Profile photo updated successfully'**
  String get profilePhotoUpdatedSuccessfully;

  /// No description provided for @failedToUpdateProfilePhoto.
  ///
  /// In en, this message translates to:
  /// **'Failed to update profile photo'**
  String get failedToUpdateProfilePhoto;

  /// No description provided for @verifiedAt.
  ///
  /// In en, this message translates to:
  /// **'Verified At'**
  String get verifiedAt;

  /// No description provided for @editOrganizationName.
  ///
  /// In en, this message translates to:
  /// **'Edit Organization Name'**
  String get editOrganizationName;

  /// No description provided for @enterName.
  ///
  /// In en, this message translates to:
  /// **'Enter name'**
  String get enterName;

  /// No description provided for @editContactNumber.
  ///
  /// In en, this message translates to:
  /// **'Edit Contact Number'**
  String get editContactNumber;

  /// No description provided for @enterPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter phone number'**
  String get enterPhoneNumber;

  /// No description provided for @updatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Updated successfully'**
  String get updatedSuccessfully;

  /// No description provided for @failedToUpdate.
  ///
  /// In en, this message translates to:
  /// **'Failed to update'**
  String get failedToUpdate;

  /// No description provided for @organizationNotFound.
  ///
  /// In en, this message translates to:
  /// **'Organization not found'**
  String get organizationNotFound;

  /// No description provided for @contact.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get contact;

  /// No description provided for @viewReport.
  ///
  /// In en, this message translates to:
  /// **'View Report'**
  String get viewReport;

  /// No description provided for @transactionHistory.
  ///
  /// In en, this message translates to:
  /// **'Transaction History'**
  String get transactionHistory;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @call.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get call;

  /// No description provided for @message.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get message;

  /// No description provided for @whatsApp.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp'**
  String get whatsApp;

  /// No description provided for @addSalesReturn.
  ///
  /// In en, this message translates to:
  /// **'Add Sales Return'**
  String get addSalesReturn;

  /// No description provided for @addPurchaseReturn.
  ///
  /// In en, this message translates to:
  /// **'Add Purchase Return'**
  String get addPurchaseReturn;

  /// No description provided for @paymentMode.
  ///
  /// In en, this message translates to:
  /// **'Payment Mode'**
  String get paymentMode;

  /// No description provided for @cash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get cash;

  /// No description provided for @cheque.
  ///
  /// In en, this message translates to:
  /// **'Cheque'**
  String get cheque;

  /// No description provided for @chequeNumber.
  ///
  /// In en, this message translates to:
  /// **'Cheque Number'**
  String get chequeNumber;

  /// No description provided for @issueDate.
  ///
  /// In en, this message translates to:
  /// **'Issue Date'**
  String get issueDate;

  /// No description provided for @dueDate.
  ///
  /// In en, this message translates to:
  /// **'Due Date'**
  String get dueDate;

  /// No description provided for @remarks.
  ///
  /// In en, this message translates to:
  /// **'Remarks'**
  String get remarks;

  /// No description provided for @applyVat.
  ///
  /// In en, this message translates to:
  /// **'Apply VAT'**
  String get applyVat;

  /// No description provided for @partialPayment.
  ///
  /// In en, this message translates to:
  /// **'Partial Payment'**
  String get partialPayment;

  /// No description provided for @selectParty.
  ///
  /// In en, this message translates to:
  /// **'Select Party'**
  String get selectParty;

  /// No description provided for @searchItems.
  ///
  /// In en, this message translates to:
  /// **'Search items...'**
  String get searchItems;

  /// No description provided for @addItem.
  ///
  /// In en, this message translates to:
  /// **'Add Item'**
  String get addItem;

  /// No description provided for @lineItem.
  ///
  /// In en, this message translates to:
  /// **'Line Item'**
  String get lineItem;

  /// No description provided for @qty.
  ///
  /// In en, this message translates to:
  /// **'Qty'**
  String get qty;

  /// No description provided for @unit.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get unit;

  /// No description provided for @rate.
  ///
  /// In en, this message translates to:
  /// **'Rate'**
  String get rate;

  /// No description provided for @totalAmount.
  ///
  /// In en, this message translates to:
  /// **'Total Amount'**
  String get totalAmount;

  /// No description provided for @downloadStatement.
  ///
  /// In en, this message translates to:
  /// **'Download Statement'**
  String get downloadStatement;

  /// No description provided for @addTransaction.
  ///
  /// In en, this message translates to:
  /// **'Add transaction'**
  String get addTransaction;

  /// No description provided for @tapToAddItem.
  ///
  /// In en, this message translates to:
  /// **'+ Tap to add item'**
  String get tapToAddItem;

  /// No description provided for @remarksOptional.
  ///
  /// In en, this message translates to:
  /// **'Remarks (Optional)'**
  String get remarksOptional;

  /// No description provided for @addRemarksHint.
  ///
  /// In en, this message translates to:
  /// **'Add any notes or remarks...'**
  String get addRemarksHint;

  /// No description provided for @selectBank.
  ///
  /// In en, this message translates to:
  /// **'Select bank'**
  String get selectBank;

  /// No description provided for @selectWallet.
  ///
  /// In en, this message translates to:
  /// **'Select wallet'**
  String get selectWallet;

  /// No description provided for @noResults.
  ///
  /// In en, this message translates to:
  /// **'No results'**
  String get noResults;

  /// No description provided for @appliedTax.
  ///
  /// In en, this message translates to:
  /// **'Applied Tax'**
  String get appliedTax;

  /// No description provided for @discountAmt.
  ///
  /// In en, this message translates to:
  /// **'Discount (Amt)'**
  String get discountAmt;

  /// No description provided for @discountPercent.
  ///
  /// In en, this message translates to:
  /// **'Discount (%)'**
  String get discountPercent;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @item.
  ///
  /// In en, this message translates to:
  /// **'Item'**
  String get item;

  /// No description provided for @selectProduct.
  ///
  /// In en, this message translates to:
  /// **'Select product'**
  String get selectProduct;

  /// No description provided for @enterQty.
  ///
  /// In en, this message translates to:
  /// **'Enter quantity'**
  String get enterQty;

  /// No description provided for @enterRate.
  ///
  /// In en, this message translates to:
  /// **'Enter rate'**
  String get enterRate;

  /// No description provided for @enterDiscount.
  ///
  /// In en, this message translates to:
  /// **'Enter discount'**
  String get enterDiscount;

  /// No description provided for @saveSale.
  ///
  /// In en, this message translates to:
  /// **'Save Sale'**
  String get saveSale;

  /// No description provided for @savePurchase.
  ///
  /// In en, this message translates to:
  /// **'Save Purchase'**
  String get savePurchase;

  /// No description provided for @saveExpense.
  ///
  /// In en, this message translates to:
  /// **'Save Expense'**
  String get saveExpense;

  /// No description provided for @receiveIn.
  ///
  /// In en, this message translates to:
  /// **'Receive In'**
  String get receiveIn;

  /// No description provided for @payOut.
  ///
  /// In en, this message translates to:
  /// **'Pay Out'**
  String get payOut;

  /// No description provided for @saveReceipt.
  ///
  /// In en, this message translates to:
  /// **'Save Receipt'**
  String get saveReceipt;

  /// No description provided for @savePayment.
  ///
  /// In en, this message translates to:
  /// **'Save Payment'**
  String get savePayment;

  /// No description provided for @amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amount;

  /// No description provided for @payingBank.
  ///
  /// In en, this message translates to:
  /// **'Paying Bank'**
  String get payingBank;

  /// No description provided for @payingWallet.
  ///
  /// In en, this message translates to:
  /// **'Paying Wallet'**
  String get payingWallet;

  /// No description provided for @issuedFromBank.
  ///
  /// In en, this message translates to:
  /// **'Issued From Bank'**
  String get issuedFromBank;

  /// No description provided for @expenseSavedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Expense saved successfully'**
  String get expenseSavedSuccess;

  /// No description provided for @errorSavingExpense.
  ///
  /// In en, this message translates to:
  /// **'Error saving expense'**
  String get errorSavingExpense;

  /// No description provided for @insufficientBalance.
  ///
  /// In en, this message translates to:
  /// **'Insufficient balance. Available: Rs. {amount}'**
  String insufficientBalance(Object amount);

  /// No description provided for @insufficientBalanceCheque.
  ///
  /// In en, this message translates to:
  /// **'Insufficient balance for cheque. Available: Rs. {amount}'**
  String insufficientBalanceCheque(Object amount);

  /// No description provided for @autoTax.
  ///
  /// In en, this message translates to:
  /// **'Auto tax: Rs. {amount}'**
  String autoTax(Object amount);

  /// No description provided for @partyIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Party is required'**
  String get partyIsRequired;

  /// No description provided for @noBanks.
  ///
  /// In en, this message translates to:
  /// **'No banks available'**
  String get noBanks;

  /// No description provided for @noWallets.
  ///
  /// In en, this message translates to:
  /// **'No wallets available'**
  String get noWallets;

  /// No description provided for @unknownParty.
  ///
  /// In en, this message translates to:
  /// **'Unknown Party'**
  String get unknownParty;

  /// No description provided for @inclCharges.
  ///
  /// In en, this message translates to:
  /// **'Incl. Charges: Rs. {amount}'**
  String inclCharges(String amount);

  /// No description provided for @pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// No description provided for @remaining.
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get remaining;

  /// No description provided for @adjustFilters.
  ///
  /// In en, this message translates to:
  /// **'Try adjusting your filters'**
  String get adjustFilters;

  /// No description provided for @unableToLoadTransactions.
  ///
  /// In en, this message translates to:
  /// **'Unable to load transactions'**
  String get unableToLoadTransactions;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get tryAgain;

  /// No description provided for @deleteTransaction.
  ///
  /// In en, this message translates to:
  /// **'Delete Transaction'**
  String get deleteTransaction;

  /// No description provided for @deleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete {type}? This cannot be undone.'**
  String deleteConfirm(String type);

  /// No description provided for @deletedSuccess.
  ///
  /// In en, this message translates to:
  /// **'{type} deleted'**
  String deletedSuccess(String type);

  /// No description provided for @transactionStatement.
  ///
  /// In en, this message translates to:
  /// **'Transaction Statement'**
  String get transactionStatement;

  /// No description provided for @generated.
  ///
  /// In en, this message translates to:
  /// **'Generated'**
  String get generated;

  /// No description provided for @credit.
  ///
  /// In en, this message translates to:
  /// **'Credit'**
  String get credit;

  /// No description provided for @debit.
  ///
  /// In en, this message translates to:
  /// **'Debit'**
  String get debit;

  /// No description provided for @payment.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get payment;

  /// No description provided for @type.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get type;

  /// No description provided for @serviceCharge.
  ///
  /// In en, this message translates to:
  /// **'Service Charge'**
  String get serviceCharge;

  /// No description provided for @noPartiesFound.
  ///
  /// In en, this message translates to:
  /// **'No parties found'**
  String get noPartiesFound;

  /// No description provided for @noPartiesMatch.
  ///
  /// In en, this message translates to:
  /// **'No parties match your search'**
  String get noPartiesMatch;

  /// No description provided for @sort.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get sort;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @nameAZ.
  ///
  /// In en, this message translates to:
  /// **'Name (A-Z)'**
  String get nameAZ;

  /// No description provided for @nameZA.
  ///
  /// In en, this message translates to:
  /// **'Name (Z-A)'**
  String get nameZA;

  /// No description provided for @balanceLowHigh.
  ///
  /// In en, this message translates to:
  /// **'Balance (Low to High)'**
  String get balanceLowHigh;

  /// No description provided for @balanceHighLow.
  ///
  /// In en, this message translates to:
  /// **'Balance (High to Low)'**
  String get balanceHighLow;

  /// No description provided for @latest.
  ///
  /// In en, this message translates to:
  /// **'Latest'**
  String get latest;

  /// No description provided for @unableToLoadParties.
  ///
  /// In en, this message translates to:
  /// **'Unable to load parties'**
  String get unableToLoadParties;

  /// No description provided for @searchParties.
  ///
  /// In en, this message translates to:
  /// **'Search parties...'**
  String get searchParties;

  /// No description provided for @sortPartiesBy.
  ///
  /// In en, this message translates to:
  /// **'Sort Parties By'**
  String get sortPartiesBy;

  /// No description provided for @latestAdded.
  ///
  /// In en, this message translates to:
  /// **'Latest Added'**
  String get latestAdded;

  /// No description provided for @products.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get products;

  /// No description provided for @units.
  ///
  /// In en, this message translates to:
  /// **'Units'**
  String get units;

  /// No description provided for @addProduct.
  ///
  /// In en, this message translates to:
  /// **'Add product'**
  String get addProduct;

  /// No description provided for @addUnit.
  ///
  /// In en, this message translates to:
  /// **'Add Unit'**
  String get addUnit;

  /// No description provided for @noUnitsYet.
  ///
  /// In en, this message translates to:
  /// **'No units yet'**
  String get noUnitsYet;

  /// No description provided for @noProductsYet.
  ///
  /// In en, this message translates to:
  /// **'No products yet'**
  String get noProductsYet;

  /// No description provided for @searchProducts.
  ///
  /// In en, this message translates to:
  /// **'Search products...'**
  String get searchProducts;

  /// No description provided for @stock.
  ///
  /// In en, this message translates to:
  /// **'Stock'**
  String get stock;

  /// No description provided for @price.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get price;

  /// No description provided for @deleteProduct.
  ///
  /// In en, this message translates to:
  /// **'Delete Product'**
  String get deleteProduct;

  /// No description provided for @deleteProductConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete Product \"{name}\"? This cannot be undone.'**
  String deleteProductConfirm(String name);

  /// No description provided for @deleteUnit.
  ///
  /// In en, this message translates to:
  /// **'Delete Unit'**
  String get deleteUnit;

  /// No description provided for @deleteUnitConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete Unit \"{name}\"? This cannot be undone.'**
  String deleteUnitConfirm(String name);

  /// No description provided for @unableToLoadProducts.
  ///
  /// In en, this message translates to:
  /// **'Unable to load products'**
  String get unableToLoadProducts;

  /// No description provided for @unableToLoadUnits.
  ///
  /// In en, this message translates to:
  /// **'Unable to load units'**
  String get unableToLoadUnits;

  /// No description provided for @costPrice.
  ///
  /// In en, this message translates to:
  /// **'Cost Price'**
  String get costPrice;

  /// No description provided for @sellingPrice.
  ///
  /// In en, this message translates to:
  /// **'Selling Price'**
  String get sellingPrice;

  /// No description provided for @inStock.
  ///
  /// In en, this message translates to:
  /// **'In Stock'**
  String get inStock;

  /// No description provided for @failedLoadBanks.
  ///
  /// In en, this message translates to:
  /// **'Failed to load banks'**
  String get failedLoadBanks;

  /// No description provided for @noBanksAvailable.
  ///
  /// In en, this message translates to:
  /// **'No banks available'**
  String get noBanksAvailable;

  /// No description provided for @accountNameNotSet.
  ///
  /// In en, this message translates to:
  /// **'Account name not set'**
  String get accountNameNotSet;

  /// No description provided for @accountNumberNotSet.
  ///
  /// In en, this message translates to:
  /// **'Account number not set'**
  String get accountNumberNotSet;

  /// No description provided for @balanceLabel.
  ///
  /// In en, this message translates to:
  /// **'Balance: Rs. {amount}'**
  String balanceLabel(String amount);

  /// No description provided for @openingLabel.
  ///
  /// In en, this message translates to:
  /// **'Opening: Rs. {amount}'**
  String openingLabel(String amount);

  /// No description provided for @deleteBank.
  ///
  /// In en, this message translates to:
  /// **'Delete Bank'**
  String get deleteBank;

  /// No description provided for @deleteBankConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete Bank \"{name}\"? This cannot be undone.'**
  String deleteBankConfirm(String name);

  /// No description provided for @failedLoadWallets.
  ///
  /// In en, this message translates to:
  /// **'Failed to load wallets'**
  String get failedLoadWallets;

  /// No description provided for @noWalletsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No wallets available'**
  String get noWalletsAvailable;

  /// No description provided for @cashInHand.
  ///
  /// In en, this message translates to:
  /// **'Cash in Hand'**
  String get cashInHand;

  /// No description provided for @deleteWallet.
  ///
  /// In en, this message translates to:
  /// **'Delete Wallet'**
  String get deleteWallet;

  /// No description provided for @deleteWalletConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete Wallet \"{name}\"? This cannot be undone.'**
  String deleteWalletConfirm(String name);

  /// No description provided for @bank.
  ///
  /// In en, this message translates to:
  /// **'Bank'**
  String get bank;

  /// No description provided for @wallet.
  ///
  /// In en, this message translates to:
  /// **'Wallet'**
  String get wallet;

  /// No description provided for @banks.
  ///
  /// In en, this message translates to:
  /// **'Banks'**
  String get banks;

  /// No description provided for @wallets.
  ///
  /// In en, this message translates to:
  /// **'Wallets'**
  String get wallets;

  /// No description provided for @cheques.
  ///
  /// In en, this message translates to:
  /// **'Cheques'**
  String get cheques;

  /// No description provided for @received.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get received;

  /// No description provided for @issued.
  ///
  /// In en, this message translates to:
  /// **'Issued'**
  String get issued;

  /// No description provided for @noChequesFound.
  ///
  /// In en, this message translates to:
  /// **'No cheques found'**
  String get noChequesFound;

  /// No description provided for @cleared.
  ///
  /// In en, this message translates to:
  /// **'Cleared'**
  String get cleared;

  /// No description provided for @deposited.
  ///
  /// In en, this message translates to:
  /// **'Deposited'**
  String get deposited;

  /// No description provided for @bounced.
  ///
  /// In en, this message translates to:
  /// **'Bounced'**
  String get bounced;

  /// No description provided for @cancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get cancelled;

  /// No description provided for @chequeNo.
  ///
  /// In en, this message translates to:
  /// **'No: {number}'**
  String chequeNo(String number);

  /// No description provided for @toBank.
  ///
  /// In en, this message translates to:
  /// **'To Bank'**
  String get toBank;

  /// No description provided for @fromBank.
  ///
  /// In en, this message translates to:
  /// **'From Bank'**
  String get fromBank;

  /// No description provided for @notLinked.
  ///
  /// In en, this message translates to:
  /// **'Not Linked'**
  String get notLinked;

  /// No description provided for @cashOut.
  ///
  /// In en, this message translates to:
  /// **'Cash Out'**
  String get cashOut;

  /// No description provided for @withdrawClear.
  ///
  /// In en, this message translates to:
  /// **'Withdraw/Clear'**
  String get withdrawClear;

  /// No description provided for @selectBankDeposit.
  ///
  /// In en, this message translates to:
  /// **'Select Bank for Deposit'**
  String get selectBankDeposit;

  /// No description provided for @noBanksDeposit.
  ///
  /// In en, this message translates to:
  /// **'No banks available for deposit.'**
  String get noBanksDeposit;

  /// No description provided for @chequeDepositSuccess.
  ///
  /// In en, this message translates to:
  /// **'Cheque deposited to bank successfully.'**
  String get chequeDepositSuccess;

  /// No description provided for @chequeCashOutSuccess.
  ///
  /// In en, this message translates to:
  /// **'Cheque cashed out successfully.'**
  String get chequeCashOutSuccess;

  /// No description provided for @chequeClearSuccess.
  ///
  /// In en, this message translates to:
  /// **'Cheque cleared successfully.'**
  String get chequeClearSuccess;

  /// No description provided for @bankDetail.
  ///
  /// In en, this message translates to:
  /// **'Bank Detail'**
  String get bankDetail;

  /// No description provided for @bankStatementTransactions.
  ///
  /// In en, this message translates to:
  /// **'Bank Statements & Transactions'**
  String get bankStatementTransactions;

  /// No description provided for @currentBalance.
  ///
  /// In en, this message translates to:
  /// **'Current Balance'**
  String get currentBalance;

  /// No description provided for @noBankTransactions.
  ///
  /// In en, this message translates to:
  /// **'No bank transactions found'**
  String get noBankTransactions;

  /// No description provided for @failedLoadBankStatements.
  ///
  /// In en, this message translates to:
  /// **'Unable to load bank statements'**
  String get failedLoadBankStatements;

  /// No description provided for @bankAccountStatement.
  ///
  /// In en, this message translates to:
  /// **'Bank Account Statement'**
  String get bankAccountStatement;

  /// No description provided for @noTransactionsFound.
  ///
  /// In en, this message translates to:
  /// **'No transactions found'**
  String get noTransactionsFound;

  /// No description provided for @walletDetail.
  ///
  /// In en, this message translates to:
  /// **'Wallet Detail'**
  String get walletDetail;

  /// No description provided for @walletTransactions.
  ///
  /// In en, this message translates to:
  /// **'Wallet Transactions'**
  String get walletTransactions;

  /// No description provided for @systemWallet.
  ///
  /// In en, this message translates to:
  /// **'SYSTEM WALLET'**
  String get systemWallet;

  /// No description provided for @noWalletTransactions.
  ///
  /// In en, this message translates to:
  /// **'No wallet transactions found'**
  String get noWalletTransactions;

  /// No description provided for @failedLoadWalletTransactions.
  ///
  /// In en, this message translates to:
  /// **'Unable to load wallet transactions'**
  String get failedLoadWalletTransactions;

  /// No description provided for @walletStatement.
  ///
  /// In en, this message translates to:
  /// **'Wallet Statement'**
  String get walletStatement;

  /// No description provided for @productDetail.
  ///
  /// In en, this message translates to:
  /// **'Product Detail'**
  String get productDetail;

  /// No description provided for @pricing.
  ///
  /// In en, this message translates to:
  /// **'Pricing'**
  String get pricing;

  /// No description provided for @profitMargin.
  ///
  /// In en, this message translates to:
  /// **'Profit Margin'**
  String get profitMargin;

  /// No description provided for @lossMargin.
  ///
  /// In en, this message translates to:
  /// **'Loss Margin'**
  String get lossMargin;

  /// No description provided for @stockInformation.
  ///
  /// In en, this message translates to:
  /// **'Stock Information'**
  String get stockInformation;

  /// No description provided for @stockValue.
  ///
  /// In en, this message translates to:
  /// **'Stock Value'**
  String get stockValue;

  /// No description provided for @lowStockAlert.
  ///
  /// In en, this message translates to:
  /// **'Low stock alert - Consider restocking'**
  String get lowStockAlert;

  /// No description provided for @outOfStock.
  ///
  /// In en, this message translates to:
  /// **'Out of stock'**
  String get outOfStock;

  /// No description provided for @unitWisePricing.
  ///
  /// In en, this message translates to:
  /// **'Unit-wise Pricing'**
  String get unitWisePricing;

  /// No description provided for @factor.
  ///
  /// In en, this message translates to:
  /// **'Factor'**
  String get factor;

  /// No description provided for @primary.
  ///
  /// In en, this message translates to:
  /// **'PRIMARY'**
  String get primary;

  /// No description provided for @createdAt.
  ///
  /// In en, this message translates to:
  /// **'Created At'**
  String get createdAt;

  /// No description provided for @updatedAt.
  ///
  /// In en, this message translates to:
  /// **'Updated At'**
  String get updatedAt;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get somethingWentWrong;

  /// No description provided for @failedToDelete.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete'**
  String get failedToDelete;

  /// No description provided for @numUnits.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 unit} other{{count} units}}'**
  String numUnits(int count);

  /// No description provided for @cost.
  ///
  /// In en, this message translates to:
  /// **'Cost'**
  String get cost;

  /// No description provided for @selling.
  ///
  /// In en, this message translates to:
  /// **'Selling'**
  String get selling;

  /// No description provided for @reports.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get reports;

  /// No description provided for @financialReports.
  ///
  /// In en, this message translates to:
  /// **'Financial Reports'**
  String get financialReports;

  /// No description provided for @salesInventory.
  ///
  /// In en, this message translates to:
  /// **'Sales & Inventory'**
  String get salesInventory;

  /// No description provided for @bankingOthers.
  ///
  /// In en, this message translates to:
  /// **'Banking & Others'**
  String get bankingOthers;

  /// No description provided for @transactionSummary.
  ///
  /// In en, this message translates to:
  /// **'Transaction Summary'**
  String get transactionSummary;

  /// No description provided for @transactionSummaryDesc.
  ///
  /// In en, this message translates to:
  /// **'Overview of all transaction types'**
  String get transactionSummaryDesc;

  /// No description provided for @profitLoss.
  ///
  /// In en, this message translates to:
  /// **'Profit & Loss'**
  String get profitLoss;

  /// No description provided for @profitLossDesc.
  ///
  /// In en, this message translates to:
  /// **'Revenue vs expenditure breakdown'**
  String get profitLossDesc;

  /// No description provided for @partyLedger.
  ///
  /// In en, this message translates to:
  /// **'Party Ledger'**
  String get partyLedger;

  /// No description provided for @partyLedgerDesc.
  ///
  /// In en, this message translates to:
  /// **'Detailed statement for a specific party'**
  String get partyLedgerDesc;

  /// No description provided for @taxReport.
  ///
  /// In en, this message translates to:
  /// **'Tax Report'**
  String get taxReport;

  /// No description provided for @taxReportDesc.
  ///
  /// In en, this message translates to:
  /// **'Summary of VAT collected and paid'**
  String get taxReportDesc;

  /// No description provided for @salesPurchase.
  ///
  /// In en, this message translates to:
  /// **'Sales & Purchase'**
  String get salesPurchase;

  /// No description provided for @salesPurchaseDesc.
  ///
  /// In en, this message translates to:
  /// **'Detailed list of sales and purchases'**
  String get salesPurchaseDesc;

  /// No description provided for @stockReport.
  ///
  /// In en, this message translates to:
  /// **'Stock Report'**
  String get stockReport;

  /// No description provided for @stockReportDesc.
  ///
  /// In en, this message translates to:
  /// **'Current inventory status and value'**
  String get stockReportDesc;

  /// No description provided for @cashBankBook.
  ///
  /// In en, this message translates to:
  /// **'Cash & Bank Book'**
  String get cashBankBook;

  /// No description provided for @cashBankBookDesc.
  ///
  /// In en, this message translates to:
  /// **'Detailed account movements'**
  String get cashBankBookDesc;

  /// No description provided for @outstandingReport.
  ///
  /// In en, this message translates to:
  /// **'Outstanding Report'**
  String get outstandingReport;

  /// No description provided for @outstandingReportDesc.
  ///
  /// In en, this message translates to:
  /// **'Receivables & payables summary'**
  String get outstandingReportDesc;

  /// No description provided for @chequeReport.
  ///
  /// In en, this message translates to:
  /// **'Cheque Report'**
  String get chequeReport;

  /// No description provided for @chequeReportDesc.
  ///
  /// In en, this message translates to:
  /// **'Tracking of all cheques and statuses'**
  String get chequeReportDesc;

  /// No description provided for @dayBook.
  ///
  /// In en, this message translates to:
  /// **'Day Book'**
  String get dayBook;

  /// No description provided for @dayBookDesc.
  ///
  /// In en, this message translates to:
  /// **'All transactions for a selected date'**
  String get dayBookDesc;

  /// No description provided for @expenseCategory.
  ///
  /// In en, this message translates to:
  /// **'Expense by Category'**
  String get expenseCategory;

  /// No description provided for @expenseCategoryDesc.
  ///
  /// In en, this message translates to:
  /// **'Spending breakdown by categories'**
  String get expenseCategoryDesc;

  /// No description provided for @remainingToPay.
  ///
  /// In en, this message translates to:
  /// **'To Pay'**
  String get remainingToPay;

  /// No description provided for @remainingToReceive.
  ///
  /// In en, this message translates to:
  /// **'To Receive'**
  String get remainingToReceive;

  /// No description provided for @attachmentLabel.
  ///
  /// In en, this message translates to:
  /// **'Attachment (Receipt/Bill)'**
  String get attachmentLabel;

  /// No description provided for @tapToAddImage.
  ///
  /// In en, this message translates to:
  /// **'Tap to add image'**
  String get tapToAddImage;

  /// No description provided for @failedToPickImage.
  ///
  /// In en, this message translates to:
  /// **'Failed to pick image'**
  String get failedToPickImage;

  /// No description provided for @system.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get system;

  /// No description provided for @receivingBank.
  ///
  /// In en, this message translates to:
  /// **'Receiving Bank'**
  String get receivingBank;

  /// No description provided for @receivingWallet.
  ///
  /// In en, this message translates to:
  /// **'Receiving Wallet'**
  String get receivingWallet;

  /// No description provided for @searchOrAddNew.
  ///
  /// In en, this message translates to:
  /// **'Search or add new...'**
  String get searchOrAddNew;

  /// No description provided for @failedToAddParty.
  ///
  /// In en, this message translates to:
  /// **'Failed to add party'**
  String get failedToAddParty;

  /// No description provided for @amountMustBeGreaterThanZero.
  ///
  /// In en, this message translates to:
  /// **'Amount must be greater than 0'**
  String get amountMustBeGreaterThanZero;

  /// No description provided for @chooseIssuedBank.
  ///
  /// In en, this message translates to:
  /// **'Choose issued bank'**
  String get chooseIssuedBank;

  /// No description provided for @enterChequeNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter cheque number'**
  String get enterChequeNumber;

  /// No description provided for @paidAmountFull.
  ///
  /// In en, this message translates to:
  /// **'Paid amount: Rs. {amount} (full)'**
  String paidAmountFull(String amount);

  /// No description provided for @paidRemainingMustEqualTotal.
  ///
  /// In en, this message translates to:
  /// **'Paid + remaining must equal total amount.'**
  String get paidRemainingMustEqualTotal;

  /// No description provided for @addAtLeastOneItem.
  ///
  /// In en, this message translates to:
  /// **'Add at least one item'**
  String get addAtLeastOneItem;

  /// No description provided for @paidAmountCannotExceedTotal.
  ///
  /// In en, this message translates to:
  /// **'Paid amount cannot exceed total'**
  String get paidAmountCannotExceedTotal;

  /// No description provided for @salesReturnSaved.
  ///
  /// In en, this message translates to:
  /// **'Sales return saved'**
  String get salesReturnSaved;

  /// No description provided for @saveSalesReturn.
  ///
  /// In en, this message translates to:
  /// **'Save Sales Return'**
  String get saveSalesReturn;

  /// No description provided for @failedToSaveSale.
  ///
  /// In en, this message translates to:
  /// **'Failed to save sale'**
  String get failedToSaveSale;

  /// No description provided for @totalAfterDiscount.
  ///
  /// In en, this message translates to:
  /// **'Total after discount'**
  String get totalAfterDiscount;

  /// No description provided for @completeAllFields.
  ///
  /// In en, this message translates to:
  /// **'Complete all fields'**
  String get completeAllFields;

  /// No description provided for @discountMustBeBetween.
  ///
  /// In en, this message translates to:
  /// **'Discount must be between 0 and {max}'**
  String discountMustBeBetween(String max);

  /// No description provided for @defaultPrice.
  ///
  /// In en, this message translates to:
  /// **'Default price: Rs. {amount}'**
  String defaultPrice(String amount);

  /// No description provided for @quantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get quantity;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @thisWeek.
  ///
  /// In en, this message translates to:
  /// **'This Week'**
  String get thisWeek;

  /// No description provided for @thisMonth.
  ///
  /// In en, this message translates to:
  /// **'This Month'**
  String get thisMonth;

  /// No description provided for @lastMonth.
  ///
  /// In en, this message translates to:
  /// **'Last Month'**
  String get lastMonth;

  /// No description provided for @thisQuarter.
  ///
  /// In en, this message translates to:
  /// **'This Quarter'**
  String get thisQuarter;

  /// No description provided for @thisYear.
  ///
  /// In en, this message translates to:
  /// **'This Year'**
  String get thisYear;

  /// No description provided for @custom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get custom;

  /// No description provided for @moneyInCredits.
  ///
  /// In en, this message translates to:
  /// **'MONEY IN (Credits)'**
  String get moneyInCredits;

  /// No description provided for @moneyOutDebits.
  ///
  /// In en, this message translates to:
  /// **'MONEY OUT (Debits)'**
  String get moneyOutDebits;

  /// No description provided for @paymentIn.
  ///
  /// In en, this message translates to:
  /// **'Payment In'**
  String get paymentIn;

  /// No description provided for @paymentOut.
  ///
  /// In en, this message translates to:
  /// **'Payment Out'**
  String get paymentOut;

  /// No description provided for @purchaseReturns.
  ///
  /// In en, this message translates to:
  /// **'Purchase Returns'**
  String get purchaseReturns;

  /// No description provided for @salesReturns.
  ///
  /// In en, this message translates to:
  /// **'Sales Returns'**
  String get salesReturns;

  /// No description provided for @purchases.
  ///
  /// In en, this message translates to:
  /// **'Purchases'**
  String get purchases;

  /// No description provided for @totalInflow.
  ///
  /// In en, this message translates to:
  /// **'Total Inflow'**
  String get totalInflow;

  /// No description provided for @totalOutflow.
  ///
  /// In en, this message translates to:
  /// **'Total Outflow'**
  String get totalOutflow;

  /// No description provided for @netSurplus.
  ///
  /// In en, this message translates to:
  /// **'Net Surplus'**
  String get netSurplus;

  /// No description provided for @netDeficit.
  ///
  /// In en, this message translates to:
  /// **'Net Deficit'**
  String get netDeficit;

  /// No description provided for @inflow.
  ///
  /// In en, this message translates to:
  /// **'Inflow'**
  String get inflow;

  /// No description provided for @outflow.
  ///
  /// In en, this message translates to:
  /// **'Outflow'**
  String get outflow;

  /// No description provided for @nTransactions.
  ///
  /// In en, this message translates to:
  /// **'{count} transactions'**
  String nTransactions(int count);

  /// No description provided for @nParties.
  ///
  /// In en, this message translates to:
  /// **'{count} parties'**
  String nParties(int count);

  /// No description provided for @nCategories.
  ///
  /// In en, this message translates to:
  /// **'{count} categories'**
  String nCategories(int count);

  /// No description provided for @nItems.
  ///
  /// In en, this message translates to:
  /// **'{count} Items'**
  String nItems(String count);

  /// No description provided for @revenue.
  ///
  /// In en, this message translates to:
  /// **'Revenue'**
  String get revenue;

  /// No description provided for @expenditure.
  ///
  /// In en, this message translates to:
  /// **'Expenditure'**
  String get expenditure;

  /// No description provided for @grossIncome.
  ///
  /// In en, this message translates to:
  /// **'Gross Income'**
  String get grossIncome;

  /// No description provided for @totalExpenditure.
  ///
  /// In en, this message translates to:
  /// **'Total Expenditure'**
  String get totalExpenditure;

  /// No description provided for @netProfit.
  ///
  /// In en, this message translates to:
  /// **'Net Profit'**
  String get netProfit;

  /// No description provided for @netLoss.
  ///
  /// In en, this message translates to:
  /// **'Net Loss'**
  String get netLoss;

  /// No description provided for @selectPartyToViewLedger.
  ///
  /// In en, this message translates to:
  /// **'Select a party to view ledger'**
  String get selectPartyToViewLedger;

  /// No description provided for @opening.
  ///
  /// In en, this message translates to:
  /// **'Opening'**
  String get opening;

  /// No description provided for @closing.
  ///
  /// In en, this message translates to:
  /// **'Closing'**
  String get closing;

  /// No description provided for @from.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get from;

  /// No description provided for @to.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get to;

  /// No description provided for @taxCollected.
  ///
  /// In en, this message translates to:
  /// **'Tax Collected'**
  String get taxCollected;

  /// No description provided for @taxPaid.
  ///
  /// In en, this message translates to:
  /// **'Tax Paid'**
  String get taxPaid;

  /// No description provided for @netPayable.
  ///
  /// In en, this message translates to:
  /// **'Net Payable'**
  String get netPayable;

  /// No description provided for @totalCount.
  ///
  /// In en, this message translates to:
  /// **'Total Count: {count}'**
  String totalCount(int count);

  /// No description provided for @totalAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Total Amount: Rs. {amount}'**
  String totalAmountLabel(String amount);

  /// No description provided for @mode.
  ///
  /// In en, this message translates to:
  /// **'Mode'**
  String get mode;

  /// No description provided for @totalValue.
  ///
  /// In en, this message translates to:
  /// **'Total Value'**
  String get totalValue;

  /// No description provided for @lowStock.
  ///
  /// In en, this message translates to:
  /// **'Low Stock'**
  String get lowStock;

  /// No description provided for @val.
  ///
  /// In en, this message translates to:
  /// **'Val'**
  String get val;

  /// No description provided for @selectAccount.
  ///
  /// In en, this message translates to:
  /// **'Select Account'**
  String get selectAccount;

  /// No description provided for @noAccountsFound.
  ///
  /// In en, this message translates to:
  /// **'No accounts found'**
  String get noAccountsFound;

  /// No description provided for @noRecordsFound.
  ///
  /// In en, this message translates to:
  /// **'No records found'**
  String get noRecordsFound;

  /// No description provided for @bal.
  ///
  /// In en, this message translates to:
  /// **'Bal'**
  String get bal;

  /// No description provided for @noReceivables.
  ///
  /// In en, this message translates to:
  /// **'No receivables'**
  String get noReceivables;

  /// No description provided for @noPayables.
  ///
  /// In en, this message translates to:
  /// **'No payables'**
  String get noPayables;

  /// No description provided for @totalCheques.
  ///
  /// In en, this message translates to:
  /// **'Total Cheques'**
  String get totalCheques;

  /// No description provided for @pendingVal.
  ///
  /// In en, this message translates to:
  /// **'Pending Val'**
  String get pendingVal;

  /// No description provided for @noChequesFoundReport.
  ///
  /// In en, this message translates to:
  /// **'No cheques found'**
  String get noChequesFoundReport;

  /// No description provided for @out.
  ///
  /// In en, this message translates to:
  /// **'Out'**
  String get out;

  /// No description provided for @in_.
  ///
  /// In en, this message translates to:
  /// **'In'**
  String get in_;

  /// No description provided for @due.
  ///
  /// In en, this message translates to:
  /// **'Due'**
  String get due;

  /// No description provided for @no_.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no_;

  /// No description provided for @noTransactionsOnThisDay.
  ///
  /// In en, this message translates to:
  /// **'No transactions on this day'**
  String get noTransactionsOnThisDay;

  /// No description provided for @totalExpenses.
  ///
  /// In en, this message translates to:
  /// **'Total Expenses'**
  String get totalExpenses;

  /// No description provided for @distribution.
  ///
  /// In en, this message translates to:
  /// **'Distribution'**
  String get distribution;

  /// No description provided for @breakdown.
  ///
  /// In en, this message translates to:
  /// **'BREAKDOWN'**
  String get breakdown;

  /// No description provided for @noExpensesRecorded.
  ///
  /// In en, this message translates to:
  /// **'No expenses recorded'**
  String get noExpensesRecorded;

  /// No description provided for @net.
  ///
  /// In en, this message translates to:
  /// **'Net'**
  String get net;

  /// No description provided for @selectOption.
  ///
  /// In en, this message translates to:
  /// **'Select Option'**
  String get selectOption;

  /// No description provided for @searchEllipsis.
  ///
  /// In en, this message translates to:
  /// **'Search...'**
  String get searchEllipsis;

  /// No description provided for @noResultsFound.
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get noResultsFound;

  /// No description provided for @filterTransactions.
  ///
  /// In en, this message translates to:
  /// **'Filter Transactions'**
  String get filterTransactions;

  /// No description provided for @resetAll.
  ///
  /// In en, this message translates to:
  /// **'Reset All'**
  String get resetAll;

  /// No description provided for @transactionTypes.
  ///
  /// In en, this message translates to:
  /// **'Transaction Types'**
  String get transactionTypes;

  /// No description provided for @paymentStatus.
  ///
  /// In en, this message translates to:
  /// **'Payment Status'**
  String get paymentStatus;

  /// No description provided for @dateRange.
  ///
  /// In en, this message translates to:
  /// **'Date Range'**
  String get dateRange;

  /// No description provided for @party.
  ///
  /// In en, this message translates to:
  /// **'Party'**
  String get party;

  /// No description provided for @amountRange.
  ///
  /// In en, this message translates to:
  /// **'Amount Range'**
  String get amountRange;

  /// No description provided for @noBanksFound.
  ///
  /// In en, this message translates to:
  /// **'No banks found'**
  String get noBanksFound;

  /// No description provided for @noWalletsFound.
  ///
  /// In en, this message translates to:
  /// **'No wallets found'**
  String get noWalletsFound;

  /// No description provided for @fullyPaid.
  ///
  /// In en, this message translates to:
  /// **'Fully Paid'**
  String get fullyPaid;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @select.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get select;

  /// No description provided for @targetParty.
  ///
  /// In en, this message translates to:
  /// **'Target Party'**
  String get targetParty;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @errorLoading.
  ///
  /// In en, this message translates to:
  /// **'Error loading'**
  String get errorLoading;

  /// No description provided for @minAmount.
  ///
  /// In en, this message translates to:
  /// **'Min Amount'**
  String get minAmount;

  /// No description provided for @maxAmount.
  ///
  /// In en, this message translates to:
  /// **'Max Amount'**
  String get maxAmount;

  /// No description provided for @applyFilters.
  ///
  /// In en, this message translates to:
  /// **'Apply Filters'**
  String get applyFilters;

  /// No description provided for @filtersAreActive.
  ///
  /// In en, this message translates to:
  /// **'Filters are active'**
  String get filtersAreActive;

  /// No description provided for @clearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear All'**
  String get clearAll;

  /// No description provided for @sale.
  ///
  /// In en, this message translates to:
  /// **'Sale'**
  String get sale;

  /// No description provided for @payout.
  ///
  /// In en, this message translates to:
  /// **'Payout'**
  String get payout;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ne'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ne':
      return AppLocalizationsNe();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
