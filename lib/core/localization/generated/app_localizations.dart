import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ur.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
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

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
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
    Locale('ur'),
  ];

  /// The name of the application
  ///
  /// In en, this message translates to:
  /// **'Farm2Fork'**
  String get appName;

  /// Title for language selection screen/toggle
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get selectLanguage;

  /// Label for English language option
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// Label for Urdu language option
  ///
  /// In en, this message translates to:
  /// **'Urdu'**
  String get urdu;

  /// Button or title label for logging in
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// Button or title label for logging out
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// Confirmation dialog title before signing the user out
  ///
  /// In en, this message translates to:
  /// **'Log out?'**
  String get logoutConfirmTitle;

  /// Confirmation dialog message before signing the user out
  ///
  /// In en, this message translates to:
  /// **'You\'ll need to sign in again to access your account.'**
  String get logoutConfirmMessage;

  /// A general greeting
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get welcome;

  /// Label for the Marketplace epic/tab
  ///
  /// In en, this message translates to:
  /// **'Marketplace'**
  String get marketplace;

  /// Label for the Cart epic/tab
  ///
  /// In en, this message translates to:
  /// **'Cart'**
  String get cart;

  /// Label for the Orders epic/tab
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get orders;

  /// Label for the Profile epic/tab
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// Label for the Settings epic/tab
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// Bottom navigation label for Home/Marketplace
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// Bottom navigation label for Cart
  ///
  /// In en, this message translates to:
  /// **'Cart'**
  String get navCart;

  /// Bottom navigation label for Orders
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get navOrders;

  /// Bottom navigation label for Profile
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// Bottom navigation label for farmer listings
  ///
  /// In en, this message translates to:
  /// **'Listings'**
  String get navListings;

  /// Bottom navigation label for creating a listing
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get navCreateListing;

  /// Bottom navigation label for QR traceability
  ///
  /// In en, this message translates to:
  /// **'Trace'**
  String get navTrace;

  /// Bottom navigation label for shipments
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get navShipments;

  /// Bottom navigation label for loans
  ///
  /// In en, this message translates to:
  /// **'Loans'**
  String get navLoans;

  /// Bottom navigation label for community feed
  ///
  /// In en, this message translates to:
  /// **'Feed'**
  String get navFeed;

  /// Generic error message
  ///
  /// In en, this message translates to:
  /// **'An error occurred. Please try again.'**
  String get errorOccurred;

  /// Button label for retrying an operation
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// Fallback text when lists or details are empty
  ///
  /// In en, this message translates to:
  /// **'No data found.'**
  String get noDataFound;

  /// Generic loading indicator text
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// Placeholder title for future screens
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get featureComingSoon;

  /// QR traceability scanner screen title
  ///
  /// In en, this message translates to:
  /// **'Trace produce'**
  String get traceScannerTitle;

  /// QR traceability scanner placeholder description
  ///
  /// In en, this message translates to:
  /// **'Enter a product ID or paste the link from a Farm2Fork QR code to see where the produce came from and each step recorded on the blockchain ledger.'**
  String get traceScannerDescription;

  /// Payment provider placeholder note
  ///
  /// In en, this message translates to:
  /// **'Payments will support multiple options such as cash, JazzCash, and other gateways once the provider is finalized.'**
  String get paymentOptionsNote;

  /// Title on the mock authentication role selection screen
  ///
  /// In en, this message translates to:
  /// **'Farm2Fork Access'**
  String get authWelcomeTitle;

  /// Subtitle on the mock authentication role selection screen
  ///
  /// In en, this message translates to:
  /// **'Choose the account role you want to preview. Real login will connect here after the backend auth module is ready.'**
  String get authWelcomeSubtitle;

  /// Section heading for role selection
  ///
  /// In en, this message translates to:
  /// **'Choose your role'**
  String get chooseYourRole;

  /// Button label to continue as a selected role
  ///
  /// In en, this message translates to:
  /// **'Continue as {role}'**
  String continueAsRole(String role);

  /// User role label for farmers
  ///
  /// In en, this message translates to:
  /// **'Farmer'**
  String get roleFarmer;

  /// User role label for buyers
  ///
  /// In en, this message translates to:
  /// **'Buyer'**
  String get roleBuyer;

  /// User role label for transporters
  ///
  /// In en, this message translates to:
  /// **'Transporter'**
  String get roleTransporter;

  /// User role label for financial partners
  ///
  /// In en, this message translates to:
  /// **'Financial Partner'**
  String get roleFinancialPartner;

  /// User role label for admins
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get roleAdmin;

  /// Description for farmer role selection
  ///
  /// In en, this message translates to:
  /// **'Manage produce listings, orders, and community updates.'**
  String get farmerRoleDescription;

  /// Description for buyer role selection
  ///
  /// In en, this message translates to:
  /// **'Buy fresh produce, scan QR codes, and track your orders.'**
  String get buyerRoleDescription;

  /// Description for transporter role selection
  ///
  /// In en, this message translates to:
  /// **'View shipment tasks and update delivery progress.'**
  String get transporterRoleDescription;

  /// Description for financial partner role selection
  ///
  /// In en, this message translates to:
  /// **'Review loan requests and farmer finance activity.'**
  String get financialPartnerRoleDescription;

  /// Description for admin role selection
  ///
  /// In en, this message translates to:
  /// **'Monitor marketplace, orders, finance, and platform activity.'**
  String get adminRoleDescription;

  /// Profile label showing the current signed-in role
  ///
  /// In en, this message translates to:
  /// **'Signed in as {role}'**
  String signedInAsRole(String role);

  /// Farmer listings screen title
  ///
  /// In en, this message translates to:
  /// **'My Listings'**
  String get listingsTitle;

  /// Farmer listings placeholder description
  ///
  /// In en, this message translates to:
  /// **'Review active produce listings, update stock, and manage farm inventory.'**
  String get listingsDescription;

  /// Create produce listing screen title
  ///
  /// In en, this message translates to:
  /// **'Create Listing'**
  String get createListingTitle;

  /// Create produce listing placeholder description
  ///
  /// In en, this message translates to:
  /// **'Add crop details, quantity, grade, price, and harvest information for buyers.'**
  String get createListingDescription;

  /// Step 1 heading in create-listing wizard: name, category, grade, description
  ///
  /// In en, this message translates to:
  /// **'Produce Details'**
  String get listingStepProduceDetails;

  /// Step 2 heading in create-listing wizard: price, quantity, unit
  ///
  /// In en, this message translates to:
  /// **'Pricing & Quantity'**
  String get listingStepPricingQuantity;

  /// Create-listing form field: produce name label
  ///
  /// In en, this message translates to:
  /// **'Produce Name'**
  String get produceName;

  /// Create-listing form field: produce name hint
  ///
  /// In en, this message translates to:
  /// **'e.g., Organic Tomatoes'**
  String get produceNameHint;

  /// Create-listing form field: category dropdown label
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// Create-listing form field: description hint
  ///
  /// In en, this message translates to:
  /// **'Describe freshness, farming practices, harvest date, etc.'**
  String get descriptionHint;

  /// Create-listing form field: price label
  ///
  /// In en, this message translates to:
  /// **'Price (PKR)'**
  String get priceWithCurrency;

  /// Create-listing form field: price hint
  ///
  /// In en, this message translates to:
  /// **'e.g., 150'**
  String get priceHint;

  /// Create-listing form validation: price must be a positive number
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid price'**
  String get pleaseEnterValidPrice;

  /// Create-listing form field: quantity hint
  ///
  /// In en, this message translates to:
  /// **'e.g., 250'**
  String get quantityHint;

  /// Create-listing form validation: quantity must be a positive number
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid quantity'**
  String get pleaseEnterValidQuantity;

  /// Create-listing form field: unit dropdown label
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get unit;

  /// Community feed screen title
  ///
  /// In en, this message translates to:
  /// **'Farm Feed'**
  String get feedTitle;

  /// Community feed placeholder description
  ///
  /// In en, this message translates to:
  /// **'Share updates, ask questions, and follow trusted activity across the Farm2Fork network.'**
  String get feedDescription;

  /// Comment count button label on a feed post
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 Comment} other{{count} Comments}}'**
  String feedCommentCount(int count);

  /// Title of the comments bottom sheet
  ///
  /// In en, this message translates to:
  /// **'Comments'**
  String get feedCommentsTitle;

  /// Empty state inside the comments bottom sheet
  ///
  /// In en, this message translates to:
  /// **'No comments yet.'**
  String get feedNoCommentsYet;

  /// Hint text for the comment input field
  ///
  /// In en, this message translates to:
  /// **'Add a comment...'**
  String get feedAddCommentHint;

  /// Transporter shipments screen title
  ///
  /// In en, this message translates to:
  /// **'Shipments'**
  String get shipmentsTitle;

  /// Transporter shipments placeholder description
  ///
  /// In en, this message translates to:
  /// **'Track assigned pickups, delivery status, and QR-linked shipment movement.'**
  String get shipmentsDescription;

  /// Heading for paid deliveries transporters may self-claim
  ///
  /// In en, this message translates to:
  /// **'Available deliveries'**
  String get availableDeliveries;

  /// Heading for shipments assigned to the transporter
  ///
  /// In en, this message translates to:
  /// **'My deliveries'**
  String get myDeliveries;

  /// Title for an available self-claim delivery
  ///
  /// In en, this message translates to:
  /// **'Delivery request'**
  String get deliveryRequest;

  /// Redacted available delivery item count
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item} other{{count} items}}'**
  String deliveryItemCount(int count);

  /// Transporter action to atomically claim a delivery
  ///
  /// In en, this message translates to:
  /// **'Claim delivery'**
  String get claimDelivery;

  /// No description provided for @shipmentTracking.
  ///
  /// In en, this message translates to:
  /// **'Shipment tracking'**
  String get shipmentTracking;

  /// No description provided for @shipmentTimeline.
  ///
  /// In en, this message translates to:
  /// **'Shipment timeline'**
  String get shipmentTimeline;

  /// No description provided for @shipmentAssigned.
  ///
  /// In en, this message translates to:
  /// **'Assigned'**
  String get shipmentAssigned;

  /// No description provided for @shipmentPickedUp.
  ///
  /// In en, this message translates to:
  /// **'Picked up'**
  String get shipmentPickedUp;

  /// No description provided for @shipmentInTransit.
  ///
  /// In en, this message translates to:
  /// **'In transit'**
  String get shipmentInTransit;

  /// No description provided for @shipmentDelivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get shipmentDelivered;

  /// No description provided for @shipmentFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get shipmentFailed;

  /// No description provided for @trackDelivery.
  ///
  /// In en, this message translates to:
  /// **'Track delivery'**
  String get trackDelivery;

  /// No description provided for @shipmentNumber.
  ///
  /// In en, this message translates to:
  /// **'Shipment #{id}'**
  String shipmentNumber(String id);

  /// No description provided for @pickupFarm.
  ///
  /// In en, this message translates to:
  /// **'Pickup farm'**
  String get pickupFarm;

  /// No description provided for @deliveryDestination.
  ///
  /// In en, this message translates to:
  /// **'Delivery destination'**
  String get deliveryDestination;

  /// No description provided for @confirmPickup.
  ///
  /// In en, this message translates to:
  /// **'Confirm crop pickup'**
  String get confirmPickup;

  /// No description provided for @startTransit.
  ///
  /// In en, this message translates to:
  /// **'Depart — in transit'**
  String get startTransit;

  /// No description provided for @confirmDelivery.
  ///
  /// In en, this message translates to:
  /// **'Confirm final delivery'**
  String get confirmDelivery;

  /// No description provided for @shipmentStatusUpdate.
  ///
  /// In en, this message translates to:
  /// **'Transporter updated status to {status}.'**
  String shipmentStatusUpdate(String status);

  /// Financial partner loans screen title
  ///
  /// In en, this message translates to:
  /// **'Loans'**
  String get loansTitle;

  /// Financial partner loans placeholder description
  ///
  /// In en, this message translates to:
  /// **'Review farmer finance requests, repayment status, and partner decisions.'**
  String get loansDescription;

  /// Label for language switching action
  ///
  /// In en, this message translates to:
  /// **'تبدیل کریں (Change Language)'**
  String get changeLanguage;

  /// Category filter chip for all products
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get allCategories;

  /// Vegetable product category label
  ///
  /// In en, this message translates to:
  /// **'Vegetables'**
  String get categoryVegetables;

  /// Fruits product category label
  ///
  /// In en, this message translates to:
  /// **'Fruits'**
  String get categoryFruits;

  /// Grains product category label
  ///
  /// In en, this message translates to:
  /// **'Grains'**
  String get categoryGrains;

  /// Dairy product category label
  ///
  /// In en, this message translates to:
  /// **'Dairy'**
  String get categoryDairy;

  /// Placeholder text for the search field
  ///
  /// In en, this message translates to:
  /// **'Search products, farms...'**
  String get searchHint;

  /// Button label for adding a product to the cart
  ///
  /// In en, this message translates to:
  /// **'Add to Cart'**
  String get addToCart;

  /// Snackbar message after adding a product
  ///
  /// In en, this message translates to:
  /// **'Added to cart'**
  String get addedToCart;

  /// Label shown when a product is unavailable
  ///
  /// In en, this message translates to:
  /// **'Out of Stock'**
  String get outOfStock;

  /// Screen title for product detail page
  ///
  /// In en, this message translates to:
  /// **'Product Details'**
  String get productDetails;

  /// Section heading for farmer details
  ///
  /// In en, this message translates to:
  /// **'Farmer Info'**
  String get farmerInfo;

  /// Localized product price with unit
  ///
  /// In en, this message translates to:
  /// **'Rs {amount} / {unit}'**
  String priceAmountWithUnit(String amount, String unit);

  /// Localized Pakistani rupee amount
  ///
  /// In en, this message translates to:
  /// **'Rs {amount}'**
  String currencyAmount(String amount);

  /// Quantity with unit
  ///
  /// In en, this message translates to:
  /// **'{amount} {unit}'**
  String quantityAmountWithUnit(String amount, String unit);

  /// Kilogram unit label
  ///
  /// In en, this message translates to:
  /// **'kg'**
  String get unitKg;

  /// Ton unit label
  ///
  /// In en, this message translates to:
  /// **'ton'**
  String get unitTon;

  /// Dozen unit label
  ///
  /// In en, this message translates to:
  /// **'dozen'**
  String get unitDozen;

  /// Piece unit label
  ///
  /// In en, this message translates to:
  /// **'piece'**
  String get unitPiece;

  /// Litre unit label
  ///
  /// In en, this message translates to:
  /// **'litre'**
  String get unitLitre;

  /// Label for quantity selector
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get quantity;

  /// Section heading for product description
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// Label for quality grade
  ///
  /// In en, this message translates to:
  /// **'Quality Grade'**
  String get qualityGrade;

  /// Quality grade label with value
  ///
  /// In en, this message translates to:
  /// **'Quality Grade: {grade}'**
  String qualityGradeWithValue(String grade);

  /// Quality grade A
  ///
  /// In en, this message translates to:
  /// **'A'**
  String get gradeA;

  /// Quality grade B
  ///
  /// In en, this message translates to:
  /// **'B'**
  String get gradeB;

  /// Quality grade C
  ///
  /// In en, this message translates to:
  /// **'C'**
  String get gradeC;

  /// Cart screen title
  ///
  /// In en, this message translates to:
  /// **'Your Cart'**
  String get yourCart;

  /// Message when cart has no items
  ///
  /// In en, this message translates to:
  /// **'Your cart is empty'**
  String get cartEmpty;

  /// Subtitle below empty cart message
  ///
  /// In en, this message translates to:
  /// **'Browse the marketplace and add fresh produce.'**
  String get cartEmptySubtitle;

  /// CTA button on empty cart screen
  ///
  /// In en, this message translates to:
  /// **'Shop Now'**
  String get shopNow;

  /// Button to remove all items from the cart
  ///
  /// In en, this message translates to:
  /// **'Clear cart'**
  String get clearCart;

  /// Confirmation dialog title before clearing the entire cart
  ///
  /// In en, this message translates to:
  /// **'Clear cart?'**
  String get clearCartConfirmTitle;

  /// Confirmation dialog message before clearing the entire cart
  ///
  /// In en, this message translates to:
  /// **'This removes every item from your cart. This can\'t be undone.'**
  String get clearCartConfirmMessage;

  /// Generic cancel button label used in confirmation dialogs
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// Subtotal label in cart group
  ///
  /// In en, this message translates to:
  /// **'Subtotal'**
  String get subtotal;

  /// Platform fee label in cart group
  ///
  /// In en, this message translates to:
  /// **'Platform Fee ({percent}%)'**
  String platformFeeWithPercent(String percent);

  /// Grand total label in cart group
  ///
  /// In en, this message translates to:
  /// **'Grand Total'**
  String get grandTotal;

  /// Checkout button label in farmer cart group
  ///
  /// In en, this message translates to:
  /// **'Checkout'**
  String get checkout;

  /// Snackbar message for farmer-specific checkout
  ///
  /// In en, this message translates to:
  /// **'Checkout for {farmerName}'**
  String checkoutForFarmer(String farmerName);

  /// Checkout screen app bar title
  ///
  /// In en, this message translates to:
  /// **'Checkout'**
  String get checkoutTitle;

  /// Orders screen tab for in-progress orders
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get ordersTabActive;

  /// Orders screen tab for delivered/cancelled orders
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get ordersTabCompleted;

  /// Order status: pending
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get orderStatusPending;

  /// Order status: paid
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get orderStatusPaid;

  /// Order status: processing
  ///
  /// In en, this message translates to:
  /// **'Processing'**
  String get orderStatusProcessing;

  /// Order status: shipped
  ///
  /// In en, this message translates to:
  /// **'Shipped'**
  String get orderStatusShipped;

  /// Order status: delivered
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get orderStatusDelivered;

  /// Order status: cancelled
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get orderStatusCancelled;

  /// No description provided for @orderNumber.
  ///
  /// In en, this message translates to:
  /// **'Order #{id}'**
  String orderNumber(String id);

  /// Shipping address section heading
  ///
  /// In en, this message translates to:
  /// **'Shipping Address'**
  String get shippingAddress;

  /// Street address field label
  ///
  /// In en, this message translates to:
  /// **'Street Address'**
  String get streetAddress;

  /// City field label
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get city;

  /// Province field label
  ///
  /// In en, this message translates to:
  /// **'Province'**
  String get province;

  /// Postal/ZIP code field label (optional)
  ///
  /// In en, this message translates to:
  /// **'Postal Code'**
  String get zipCode;

  /// Order summary section heading
  ///
  /// In en, this message translates to:
  /// **'Order Summary'**
  String get orderSummary;

  /// Per-farmer order group heading on checkout
  ///
  /// In en, this message translates to:
  /// **'Order for {farmerName}'**
  String orderForFarmer(String farmerName);

  /// Explains one-order-one-farmer to the buyer
  ///
  /// In en, this message translates to:
  /// **'Items from different farmers are placed as separate orders.'**
  String get separateOrdersNote;

  /// Submit button label reflecting number of farmer orders
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Place 1 Order} other{Place {count} Orders}}'**
  String placeOrderCount(int count);

  /// Success message reflecting number of orders created
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 order placed successfully} other{{count} orders placed successfully}}'**
  String ordersPlacedCount(int count);

  /// Generic checkout failure message
  ///
  /// In en, this message translates to:
  /// **'Could not place your order. Please try again.'**
  String get orderPlacementFailed;

  /// Payment status screen app bar title
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get paymentTitle;

  /// Payment awaits gateway confirmation
  ///
  /// In en, this message translates to:
  /// **'Payment pending'**
  String get paymentPending;

  /// Explains pending payment status
  ///
  /// In en, this message translates to:
  /// **'Your payment was created and is waiting for confirmation. This screen doesn\'t update automatically — check back or refresh to see the latest status.'**
  String get paymentPendingDescription;

  /// Button to re-check a pending payment's status when the real gateway isn't polled automatically
  ///
  /// In en, this message translates to:
  /// **'Check payment status'**
  String get checkPaymentStatus;

  /// Number of checkout orders represented by the payment flow
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 order is ready for payment} other{{count} orders are ready for payment}}'**
  String paymentOrdersReadyCount(int count);

  /// Only shown when the payment simulator is enabled
  ///
  /// In en, this message translates to:
  /// **'Complete test payment'**
  String get completeTestPayment;

  /// Payment completed successfully
  ///
  /// In en, this message translates to:
  /// **'Payment complete'**
  String get paymentComplete;

  /// Number of successful simulated order payments
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 order payment completed} other{{count} order payments completed}}'**
  String paymentCompletedCount(int count);

  /// Payment completion failure state
  ///
  /// In en, this message translates to:
  /// **'Payment could not be completed'**
  String get paymentFailed;

  /// Number of failed order payments
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 order payment failed} other{{count} order payments failed}}'**
  String paymentFailedCount(int count);

  /// Navigates buyer to their orders
  ///
  /// In en, this message translates to:
  /// **'View orders'**
  String get viewOrders;

  /// Generic required-field validation message
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get fieldRequired;

  /// Button to remove a cart item
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get removeItem;

  /// Snackbar message after removing a cart item
  ///
  /// In en, this message translates to:
  /// **'Item removed'**
  String get itemRemoved;

  /// Confirmation dialog title before deleting a farmer's product listing
  ///
  /// In en, this message translates to:
  /// **'Delete listing?'**
  String get deleteListingConfirmTitle;

  /// Confirmation dialog message before deleting a farmer's product listing
  ///
  /// In en, this message translates to:
  /// **'This removes the product from the marketplace. Your listing and history are kept. You can show it again.'**
  String get deleteListingConfirmMessage;

  /// Label for farmer/product rating
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get rating;

  /// Label prefix before farmer name on product card
  ///
  /// In en, this message translates to:
  /// **'Sold by'**
  String get soldBy;

  /// Label for farm location
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// Number of sales by a farmer
  ///
  /// In en, this message translates to:
  /// **'{count} sales'**
  String totalSales(int count);

  /// Status label for active products
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get productStatusActive;

  /// Status label for inactive products
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get productStatusInactive;

  /// Status label for sold out products
  ///
  /// In en, this message translates to:
  /// **'Sold out'**
  String get productStatusSoldOut;

  /// Sign up button label
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signUp;

  /// Create account button label
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccount;

  /// Link to dismiss auth and stay as guest
  ///
  /// In en, this message translates to:
  /// **'Continue as guest'**
  String get continueAsGuest;

  /// Prompt before sign-up link on login screen
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get dontHaveAccount;

  /// Prompt before login link on signup screen
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get alreadyHaveAccount;

  /// Login email/phone field label
  ///
  /// In en, this message translates to:
  /// **'Email / Phone'**
  String get emailOrPhone;

  /// Password field label
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// Confirm password field label
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPassword;

  /// Forgot password link on login screen
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// Login error message
  ///
  /// In en, this message translates to:
  /// **'Incorrect email or password. Please try again.'**
  String get invalidCredentials;

  /// Validation message when requesting a password reset with no email entered
  ///
  /// In en, this message translates to:
  /// **'Enter your email address first.'**
  String get enterEmailFirst;

  /// Confirmation shown after requesting a password reset
  ///
  /// In en, this message translates to:
  /// **'If an account exists, we\'ve sent a password-reset email.'**
  String get passwordResetSentNote;

  /// Email verification screen title
  ///
  /// In en, this message translates to:
  /// **'Verify your email'**
  String get verifyYourEmailTitle;

  /// Email verification instructions when the email address isn't known yet
  ///
  /// In en, this message translates to:
  /// **'Open the verification link we sent to your email, then return here.'**
  String get verifyYourEmailBodyGeneric;

  /// Email verification instructions with the recipient address
  ///
  /// In en, this message translates to:
  /// **'Open the verification link we sent to {email}, then return here.'**
  String verifyYourEmailBody(String email);

  /// Confirmation after resending the verification email
  ///
  /// In en, this message translates to:
  /// **'A new verification email has been sent.'**
  String get verificationResentNote;

  /// Shown when the user says they've verified but the email is still unverified
  ///
  /// In en, this message translates to:
  /// **'Your email is not verified yet. Check your inbox, then try again.'**
  String get verificationStillPendingNote;

  /// Button confirming the user completed email verification
  ///
  /// In en, this message translates to:
  /// **'I have verified my email'**
  String get iHaveVerifiedMyEmail;

  /// Button to resend the verification email
  ///
  /// In en, this message translates to:
  /// **'Resend verification email'**
  String get resendVerificationEmail;

  /// Google sign-in button
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get continueWithGoogle;

  /// No description provided for @signUpWithEmail.
  ///
  /// In en, this message translates to:
  /// **'Sign up with email'**
  String get signUpWithEmail;

  /// No description provided for @onboardingCompleteProfile.
  ///
  /// In en, this message translates to:
  /// **'Complete your profile'**
  String get onboardingCompleteProfile;

  /// No description provided for @onboardingProfileSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tell us a bit about you to finish setting up.'**
  String get onboardingProfileSubtitle;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @fieldCnic.
  ///
  /// In en, this message translates to:
  /// **'CNIC'**
  String get fieldCnic;

  /// No description provided for @businessName.
  ///
  /// In en, this message translates to:
  /// **'Business Name'**
  String get businessName;

  /// No description provided for @businessType.
  ///
  /// In en, this message translates to:
  /// **'Business Type'**
  String get businessType;

  /// No description provided for @selectBusinessType.
  ///
  /// In en, this message translates to:
  /// **'Select business type'**
  String get selectBusinessType;

  /// No description provided for @businessTypeIndividual.
  ///
  /// In en, this message translates to:
  /// **'Individual'**
  String get businessTypeIndividual;

  /// No description provided for @businessTypeRetailer.
  ///
  /// In en, this message translates to:
  /// **'Retailer'**
  String get businessTypeRetailer;

  /// No description provided for @businessTypeRestaurant.
  ///
  /// In en, this message translates to:
  /// **'Restaurant'**
  String get businessTypeRestaurant;

  /// No description provided for @businessTypeWholesaler.
  ///
  /// In en, this message translates to:
  /// **'Wholesaler'**
  String get businessTypeWholesaler;

  /// No description provided for @vehicleNumber.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Number'**
  String get vehicleNumber;

  /// No description provided for @selectVehicleType.
  ///
  /// In en, this message translates to:
  /// **'Select vehicle type'**
  String get selectVehicleType;

  /// No description provided for @vehicleTypeBike.
  ///
  /// In en, this message translates to:
  /// **'Bike'**
  String get vehicleTypeBike;

  /// No description provided for @vehicleTypeRickshaw.
  ///
  /// In en, this message translates to:
  /// **'Rickshaw'**
  String get vehicleTypeRickshaw;

  /// No description provided for @vehicleTypeVan.
  ///
  /// In en, this message translates to:
  /// **'Van'**
  String get vehicleTypeVan;

  /// No description provided for @vehicleTypeTruck.
  ///
  /// In en, this message translates to:
  /// **'Truck'**
  String get vehicleTypeTruck;

  /// No description provided for @cropTypesHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. wheat, rice, mango'**
  String get cropTypesHint;

  /// No description provided for @serviceAreasHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Lahore, Faisalabad'**
  String get serviceAreasHint;

  /// No description provided for @validationRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get validationRequired;

  /// No description provided for @validationCnicInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid CNIC (e.g. 35202-1234567-1)'**
  String get validationCnicInvalid;

  /// No description provided for @validationEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email'**
  String get validationEmailInvalid;

  /// No description provided for @validationPasswordShort.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters'**
  String get validationPasswordShort;

  /// No description provided for @authErrorEmailInUse.
  ///
  /// In en, this message translates to:
  /// **'This email already has an account. Try signing in.'**
  String get authErrorEmailInUse;

  /// No description provided for @authErrorWeakPassword.
  ///
  /// In en, this message translates to:
  /// **'Choose a stronger password.'**
  String get authErrorWeakPassword;

  /// No description provided for @authErrorNetwork.
  ///
  /// In en, this message translates to:
  /// **'No internet connection. Check your network and try again.'**
  String get authErrorNetwork;

  /// No description provided for @authErrorTooManyRequests.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Please try again later.'**
  String get authErrorTooManyRequests;

  /// No description provided for @authErrorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get authErrorGeneric;

  /// Snackbar after successful signup
  ///
  /// In en, this message translates to:
  /// **'Account created! You are now logged in.'**
  String get signUpSuccess;

  /// Snackbar when session expires
  ///
  /// In en, this message translates to:
  /// **'Your session has expired. Please login again.'**
  String get sessionExpiredMessage;

  /// Title for auth-required prompts
  ///
  /// In en, this message translates to:
  /// **'Login Required'**
  String get loginRequired;

  /// Auth prompt reason for cart
  ///
  /// In en, this message translates to:
  /// **'Login or create an account to add products to your cart.'**
  String get loginToAddToCart;

  /// Auth prompt reason for checkout
  ///
  /// In en, this message translates to:
  /// **'Login or create an account to checkout.'**
  String get loginToCheckout;

  /// Auth prompt reason for orders
  ///
  /// In en, this message translates to:
  /// **'Login or create an account to view your orders.'**
  String get loginToViewOrders;

  /// Auth prompt reason for profile
  ///
  /// In en, this message translates to:
  /// **'Login or create an account to manage your profile.'**
  String get loginToViewProfile;

  /// Dismiss button on auth-required sheet
  ///
  /// In en, this message translates to:
  /// **'Continue browsing'**
  String get authRequiredDismiss;

  /// Divider text between login and signup actions
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get authOr;

  /// Heading on signup role picker
  ///
  /// In en, this message translates to:
  /// **'I want to...'**
  String get signUpSelectRole;

  /// Name field label on signup
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get signUpName;

  /// Phone field label on signup
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get signUpPhone;

  /// Step heading for personal info in multi-step signup
  ///
  /// In en, this message translates to:
  /// **'Personal Information'**
  String get personalInfo;

  /// Step heading for farm details in farmer signup
  ///
  /// In en, this message translates to:
  /// **'Farm Information'**
  String get farmInfo;

  /// Farm name field label
  ///
  /// In en, this message translates to:
  /// **'Farm Name'**
  String get farmName;

  /// Farm location field label
  ///
  /// In en, this message translates to:
  /// **'Farm Location'**
  String get farmLocation;

  /// Farm size field label
  ///
  /// In en, this message translates to:
  /// **'Farm Size (acres)'**
  String get farmSize;

  /// Crop types section label
  ///
  /// In en, this message translates to:
  /// **'Crop Types'**
  String get cropTypes;

  /// Certifications field label
  ///
  /// In en, this message translates to:
  /// **'Certifications (optional)'**
  String get certifications;

  /// Step heading for vehicle details in transporter signup
  ///
  /// In en, this message translates to:
  /// **'Vehicle Information'**
  String get vehicleInfo;

  /// Vehicle type field label
  ///
  /// In en, this message translates to:
  /// **'Vehicle Type'**
  String get vehicleType;

  /// Vehicle license number field label
  ///
  /// In en, this message translates to:
  /// **'Vehicle License Number'**
  String get vehicleLicense;

  /// Service area field label
  ///
  /// In en, this message translates to:
  /// **'Service Area'**
  String get serviceArea;

  /// CNIC field label
  ///
  /// In en, this message translates to:
  /// **'CNIC (optional)'**
  String get cnic;

  /// Availability status dropdown label
  ///
  /// In en, this message translates to:
  /// **'Availability'**
  String get availabilityStatus;

  /// Multi-step form progress label
  ///
  /// In en, this message translates to:
  /// **'Step {n} of {m}'**
  String stepNofM(int n, int m);

  /// Next step button label
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// Back step button label
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// Guest account screen title
  ///
  /// In en, this message translates to:
  /// **'Welcome to Farm2Fork'**
  String get welcomeToFarm2Fork;

  /// Guest account screen subtitle
  ///
  /// In en, this message translates to:
  /// **'Login or create an account to access your orders, cart, and full profile.'**
  String get guestWelcomeSubtitle;

  /// Label for dev-mode credential hints
  ///
  /// In en, this message translates to:
  /// **'Dev test accounts'**
  String get devTestAccounts;

  /// Settings tile label for notifications
  ///
  /// In en, this message translates to:
  /// **'Notification Settings'**
  String get notificationSettings;

  /// Settings tile label for language & display settings
  ///
  /// In en, this message translates to:
  /// **'Language & Display'**
  String get languageDisplay;

  /// Settings font size label
  ///
  /// In en, this message translates to:
  /// **'Font Size'**
  String get fontSize;

  /// Tile label for Contact Us screen
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get contactUs;

  /// Tile label for FAQs screen
  ///
  /// In en, this message translates to:
  /// **'FAQs'**
  String get faqs;

  /// Tile label for About Us screen
  ///
  /// In en, this message translates to:
  /// **'About Us'**
  String get aboutUs;

  /// Tile label for Privacy Policy screen
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// Tile label for Terms & Conditions screen
  ///
  /// In en, this message translates to:
  /// **'Terms & Conditions'**
  String get termsConditions;

  /// Section header for application settings
  ///
  /// In en, this message translates to:
  /// **'App Settings'**
  String get appSettings;

  /// Section header for help and policies
  ///
  /// In en, this message translates to:
  /// **'Help & Information'**
  String get helpInformation;

  /// Notifications settings page title
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// Notifications settings page subtitle
  ///
  /// In en, this message translates to:
  /// **'Choose how you want to be notified'**
  String get notificationsSubtitle;

  /// Disclosure note that notification toggles don't persist or trigger real push notifications yet
  ///
  /// In en, this message translates to:
  /// **'Push notifications for orders, deliveries and loans are on for this device. These per-topic switches only apply for this session for now; to stop all notifications, turn them off in your phone\'s settings.'**
  String get notificationsNotYetConnectedNote;

  /// Order updates notification switch label
  ///
  /// In en, this message translates to:
  /// **'Order Updates'**
  String get orderUpdates;

  /// Order updates notification description
  ///
  /// In en, this message translates to:
  /// **'Get notified when order status changes'**
  String get orderUpdatesDesc;

  /// Shipment updates notification switch label
  ///
  /// In en, this message translates to:
  /// **'Shipment Alerts'**
  String get shipmentUpdates;

  /// Shipment updates notification description
  ///
  /// In en, this message translates to:
  /// **'Track active shipments in real-time'**
  String get shipmentUpdatesDesc;

  /// Community updates notification switch label
  ///
  /// In en, this message translates to:
  /// **'Community Updates'**
  String get communityAlerts;

  /// Community updates notification description
  ///
  /// In en, this message translates to:
  /// **'Get alerts on new posts and comments'**
  String get communityAlertsDesc;

  /// Marketing updates notification switch label
  ///
  /// In en, this message translates to:
  /// **'Promotional Messages'**
  String get marketingAlerts;

  /// Marketing updates notification description
  ///
  /// In en, this message translates to:
  /// **'Stay updated on discounts and marketplace campaigns'**
  String get marketingAlertsDesc;

  /// Language & display settings page title
  ///
  /// In en, this message translates to:
  /// **'Language & Display'**
  String get languageDisplayTitle;

  /// Small font scale label
  ///
  /// In en, this message translates to:
  /// **'Small'**
  String get fontSizeSmall;

  /// Medium font scale label
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get fontSizeMedium;

  /// Large font scale label
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get fontSizeLarge;

  /// Extra large font scale label
  ///
  /// In en, this message translates to:
  /// **'Extra Large'**
  String get fontSizeXLarge;

  /// Header for font size preview card
  ///
  /// In en, this message translates to:
  /// **'Font Size Preview Text'**
  String get textScalePreview;

  /// Preview text for font size scaling
  ///
  /// In en, this message translates to:
  /// **'This is a sample sentence to see how font scaling affects readability across the application.'**
  String get textScalePreviewDesc;

  /// Contact us page title
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get contactUsTitle;

  /// Contact us page subtitle
  ///
  /// In en, this message translates to:
  /// **'Get in touch with support team'**
  String get contactUsSubtitle;

  /// Contact us subject field label
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get contactSubject;

  /// Subject general option
  ///
  /// In en, this message translates to:
  /// **'General Inquiry'**
  String get contactSubjectGeneral;

  /// Subject listing option
  ///
  /// In en, this message translates to:
  /// **'Listing Assistance'**
  String get contactSubjectListing;

  /// Subject payment option
  ///
  /// In en, this message translates to:
  /// **'Payment Issue'**
  String get contactSubjectPayment;

  /// Subject transport option
  ///
  /// In en, this message translates to:
  /// **'Transportation Support'**
  String get contactSubjectTransport;

  /// Contact us message field label
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get contactMessage;

  /// Contact us message hint
  ///
  /// In en, this message translates to:
  /// **'Describe your request in detail...'**
  String get contactMessageHint;

  /// Contact us submit button label
  ///
  /// In en, this message translates to:
  /// **'Submit Inquiry'**
  String get contactSubmit;

  /// Support email label
  ///
  /// In en, this message translates to:
  /// **'Support Email'**
  String get contactEmail;

  /// Toll free Helpline label
  ///
  /// In en, this message translates to:
  /// **'Toll-Free Helpline'**
  String get contactPhone;

  /// Headquarters address label
  ///
  /// In en, this message translates to:
  /// **'Headquarters Address'**
  String get contactAddress;

  /// Contact us form success message
  ///
  /// In en, this message translates to:
  /// **'Message noted. Our support inbox isn\'t connected yet, so please also email support@farm2fork.pk for a reply.'**
  String get contactMessageSuccess;

  /// Contact us form validation message
  ///
  /// In en, this message translates to:
  /// **'Please enter your message'**
  String get pleaseEnterMessage;

  /// FAQs page title
  ///
  /// In en, this message translates to:
  /// **'Frequently Asked Questions'**
  String get faqsTitle;

  /// FAQ category General label
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get faqCategoryGeneral;

  /// FAQ category Marketplace label
  ///
  /// In en, this message translates to:
  /// **'Marketplace'**
  String get faqCategoryMarketplace;

  /// FAQ category Security label
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get faqCategorySecurity;

  /// FAQ category Delivery label
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get faqCategoryTransport;

  /// FAQ Question 1
  ///
  /// In en, this message translates to:
  /// **'How does Farm2Fork work?'**
  String get faqQ1;

  /// FAQ Answer 1
  ///
  /// In en, this message translates to:
  /// **'Farm2Fork connects farmers directly with buyers and transporters. Farmers list crops, buyers purchase them, and transporters deliver them, eliminating middlemen.'**
  String get faqA1;

  /// FAQ Question 2
  ///
  /// In en, this message translates to:
  /// **'Is my payment secure?'**
  String get faqQ2;

  /// FAQ Answer 2
  ///
  /// In en, this message translates to:
  /// **'Yes. Farm2Fork uses verified payment escrow models (JazzCash, Bank transfers) where funds are safely released only upon successful cargo delivery.'**
  String get faqA2;

  /// FAQ Question 3
  ///
  /// In en, this message translates to:
  /// **'What is the platform fee?'**
  String get faqQ3;

  /// FAQ Answer 3
  ///
  /// In en, this message translates to:
  /// **'The platform charges a small fee (up to 5%) on successful transactions to cover payment gateway costs, system maintenance, and support.'**
  String get faqA3;

  /// FAQ Question 4
  ///
  /// In en, this message translates to:
  /// **'How do transporters register?'**
  String get faqQ4;

  /// FAQ Answer 4
  ///
  /// In en, this message translates to:
  /// **'Transporters can sign up in the app by selecting the Transporter role and entering their vehicle details, area of service, and license information.'**
  String get faqA4;

  /// About us page title
  ///
  /// In en, this message translates to:
  /// **'About Us'**
  String get aboutUsTitle;

  /// About us page content
  ///
  /// In en, this message translates to:
  /// **'Farm2Fork is an agri-tech initiative built to empower local farmers, bypass predatory middlemen, and guarantee fresh produce for buyers. By securing transactions through transparent blockchain-grade ledger records, we build direct, trustworthy, and efficient supply networks.'**
  String get aboutUsContent;

  /// Privacy policy page title
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicyTitle;

  /// Privacy policy page content
  ///
  /// In en, this message translates to:
  /// **'At Farm2Fork, we value your privacy. We collect profile details (name, email, phone number) and location data to facilitate transactions, listing maps, and shipment tracking. Transaction details are securely recorded to audit delivery steps, and we never sell user data to third parties. The Android app shows ads from Google AdMob, which may use your device\'s advertising ID and ad activity to choose and measure ads. We use Google Analytics to understand how the website and apps are used. It receives your account ID, your activity, order and loan amounts, and delivery city, but not your name, email, phone number or CNIC.'**
  String get privacyPolicyContent;

  /// Terms & Conditions page title
  ///
  /// In en, this message translates to:
  /// **'Terms & Conditions'**
  String get termsConditionsTitle;

  /// Terms & conditions page content
  ///
  /// In en, this message translates to:
  /// **'By using the Farm2Fork application, you agree to fulfill order commitments. Farmers must guarantee correct quality grades, buyers must settle balances upon checkout, and transporters must complete delivery routes securely. Platform fee calculations are fixed by system rules and are non-refundable.'**
  String get termsConditionsContent;

  /// Trace lookup input label
  ///
  /// In en, this message translates to:
  /// **'Product ID or QR link'**
  String get traceInputLabel;

  /// Example product id shown as input hint (not translated: ids are Latin)
  ///
  /// In en, this message translates to:
  /// **'6a2fe77bb77795516febc287'**
  String get traceInputHint;

  /// Validation message for a malformed trace lookup
  ///
  /// In en, this message translates to:
  /// **'That isn\'t a Farm2Fork product ID or QR link. Product IDs are 24 characters long.'**
  String get traceInvalidInput;

  /// Trace lookup submit button
  ///
  /// In en, this message translates to:
  /// **'Trace product'**
  String get traceSearchButton;

  /// Honest note that camera QR scanning is not built yet
  ///
  /// In en, this message translates to:
  /// **'Camera scanning is coming soon. For now, paste the product ID or the link printed with the QR code.'**
  String get traceCameraComingSoon;

  /// Loading message while fetching a product trace
  ///
  /// In en, this message translates to:
  /// **'Loading journey…'**
  String get traceLoading;

  /// Error message when the trace request fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the journey. Check your connection and try again.'**
  String get traceLoadFailed;

  /// Title when a traced product does not exist
  ///
  /// In en, this message translates to:
  /// **'No product found for this code'**
  String get traceNotFoundTitle;

  /// Explanation when a traced product does not exist
  ///
  /// In en, this message translates to:
  /// **'Check the ID or scan the QR code again. Only Farm2Fork listings have a traceable journey.'**
  String get traceNotFoundDesc;

  /// Action to start a new trace lookup
  ///
  /// In en, this message translates to:
  /// **'Trace another product'**
  String get traceSearchAnother;

  /// Banner title when the listing event is committed on Fabric
  ///
  /// In en, this message translates to:
  /// **'Origin verified on ledger'**
  String get traceOriginVerified;

  /// Banner body for a verified origin
  ///
  /// In en, this message translates to:
  /// **'The farmer\'s listing is committed to the Hyperledger Fabric ledger and can\'t be altered.'**
  String get traceOriginVerifiedDesc;

  /// Banner title when the listing event is queued but not committed
  ///
  /// In en, this message translates to:
  /// **'Origin awaiting ledger confirmation'**
  String get traceOriginPending;

  /// Banner body for a pending origin
  ///
  /// In en, this message translates to:
  /// **'The listing is recorded and queued for the ledger. It will show as verified once the commit is confirmed.'**
  String get traceOriginPendingDesc;

  /// Banner title when a listing has no ledger event
  ///
  /// In en, this message translates to:
  /// **'No ledger record for this listing'**
  String get traceOriginMissing;

  /// Banner body when a listing has no ledger event
  ///
  /// In en, this message translates to:
  /// **'This listing was created before ledger recording was enabled, so its origin can\'t be verified on-chain.'**
  String get traceOriginMissingDesc;

  /// Label for the farm a product came from
  ///
  /// In en, this message translates to:
  /// **'Source farm'**
  String get traceSourceFarm;

  /// Shown when the farm profile is missing
  ///
  /// In en, this message translates to:
  /// **'Farm details not provided'**
  String get traceFarmUnknown;

  /// Label for a product's quality grade
  ///
  /// In en, this message translates to:
  /// **'Quality grade'**
  String get traceQualityGrade;

  /// Quality grade value
  ///
  /// In en, this message translates to:
  /// **'Grade {grade}'**
  String traceGradeValue(String grade);

  /// Shown when a product has no grade
  ///
  /// In en, this message translates to:
  /// **'Not graded'**
  String get traceGradeNone;

  /// Label for when a product was listed
  ///
  /// In en, this message translates to:
  /// **'Listed on'**
  String get traceListedOn;

  /// Label for a product id
  ///
  /// In en, this message translates to:
  /// **'Product ID'**
  String get traceProductId;

  /// Listing status: active
  ///
  /// In en, this message translates to:
  /// **'Available on the marketplace'**
  String get traceStatusActive;

  /// Listing status: sold out
  ///
  /// In en, this message translates to:
  /// **'Sold out'**
  String get traceStatusSoldOut;

  /// Listing status: inactive
  ///
  /// In en, this message translates to:
  /// **'No longer listed'**
  String get traceStatusInactive;

  /// Section title for the trace timeline
  ///
  /// In en, this message translates to:
  /// **'Supply chain journey'**
  String get traceJourneyTitle;

  /// How many journey events are committed on the ledger
  ///
  /// In en, this message translates to:
  /// **'{confirmed} of {total} recorded on ledger'**
  String traceLedgerProgress(int confirmed, int total);

  /// Shown when a product has no journey events yet
  ///
  /// In en, this message translates to:
  /// **'Only the listing so far. Sales and deliveries will appear here as they happen.'**
  String get traceJourneyEmpty;

  /// Trace event: product listed
  ///
  /// In en, this message translates to:
  /// **'Listed on marketplace'**
  String get traceEventListed;

  /// Trace event: payment confirmed
  ///
  /// In en, this message translates to:
  /// **'Payment confirmed'**
  String get traceEventPaymentConfirmed;

  /// Trace event: shipment assigned
  ///
  /// In en, this message translates to:
  /// **'Transporter assigned'**
  String get traceEventShipmentAssigned;

  /// Trace event: picked up
  ///
  /// In en, this message translates to:
  /// **'Picked up from farm'**
  String get traceEventShipmentPickedUp;

  /// Trace event: in transit
  ///
  /// In en, this message translates to:
  /// **'In transit'**
  String get traceEventShipmentInTransit;

  /// Trace event: delivered
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get traceEventShipmentDelivered;

  /// Trace event: delivery failed
  ///
  /// In en, this message translates to:
  /// **'Delivery failed'**
  String get traceEventShipmentFailed;

  /// Role badge on a trace event
  ///
  /// In en, this message translates to:
  /// **'Farmer'**
  String get traceRoleFarmer;

  /// Role badge on a trace event
  ///
  /// In en, this message translates to:
  /// **'Buyer'**
  String get traceRoleBuyer;

  /// Role badge on a trace event
  ///
  /// In en, this message translates to:
  /// **'Transporter'**
  String get traceRoleTransporter;

  /// Short reference grouping one sale
  ///
  /// In en, this message translates to:
  /// **'Sale #{reference}'**
  String traceReferenceSale(String reference);

  /// Short reference grouping one delivery
  ///
  /// In en, this message translates to:
  /// **'Delivery #{reference}'**
  String traceReferenceDelivery(String reference);

  /// Ledger state: committed on Fabric
  ///
  /// In en, this message translates to:
  /// **'Recorded on ledger'**
  String get traceLedgerConfirmed;

  /// Ledger state: queued, not yet committed
  ///
  /// In en, this message translates to:
  /// **'Awaiting ledger confirmation'**
  String get traceLedgerPending;

  /// Ledger state: recording failed
  ///
  /// In en, this message translates to:
  /// **'Ledger recording failed'**
  String get traceLedgerFailed;

  /// Fabric block number
  ///
  /// In en, this message translates to:
  /// **'Block {block}'**
  String traceLedgerBlock(int block);

  /// Product detail action opening the trace journey
  ///
  /// In en, this message translates to:
  /// **'View product journey'**
  String get productViewJourney;

  /// Listing card action opening the trace journey
  ///
  /// In en, this message translates to:
  /// **'View journey'**
  String get listingViewJourney;

  /// Listing card action: deactivate listing
  ///
  /// In en, this message translates to:
  /// **'Hide from marketplace'**
  String get listingHide;

  /// Listing card action: reactivate listing
  ///
  /// In en, this message translates to:
  /// **'Show on marketplace'**
  String get listingShow;

  /// Listing card action: delete
  ///
  /// In en, this message translates to:
  /// **'Delete listing'**
  String get listingDelete;

  /// Snackbar after a listing is created
  ///
  /// In en, this message translates to:
  /// **'Listing published'**
  String get listingPublished;

  /// Snackbar when creating a listing fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t publish the listing. Your details are kept - check your connection and try again.'**
  String get listingPublishFailed;

  /// Before-noon marker for 12-hour times (intl's Urdu data only has 'a')
  ///
  /// In en, this message translates to:
  /// **'AM'**
  String get timeAm;

  /// After-noon marker for 12-hour times (intl's Urdu data only has 'p')
  ///
  /// In en, this message translates to:
  /// **'PM'**
  String get timePm;

  /// AI price helper title
  ///
  /// In en, this message translates to:
  /// **'Fair price suggestion'**
  String get aiPriceTitle;

  /// Button: ask for a price suggestion
  ///
  /// In en, this message translates to:
  /// **'Suggest a price'**
  String get aiSuggestPrice;

  /// Suggested price range
  ///
  /// In en, this message translates to:
  /// **'Rs {min} – {max} per {unit}'**
  String aiPriceRange(String min, String max, String unit);

  /// Caveat: price is rule-based
  ///
  /// In en, this message translates to:
  /// **'Rule-based estimate from reference ranges, season and grade — not live market data.'**
  String get aiPriceRuleBased;

  /// Button applying the suggested price
  ///
  /// In en, this message translates to:
  /// **'Use Rs {price}'**
  String aiUsePrice(String price);

  /// No rule for this unit/category
  ///
  /// In en, this message translates to:
  /// **'No official wholesale observation covers this crop or unit. Enter your price manually.'**
  String get aiPriceNoRule;

  /// AI quality check title
  ///
  /// In en, this message translates to:
  /// **'Photo quality check'**
  String get aiQualityTitle;

  /// Warning: untrained model
  ///
  /// In en, this message translates to:
  /// **'Preview model: the grading model isn\'t trained yet, so its grades are not reliable.'**
  String get aiPreviewModel;

  /// Crop selector label
  ///
  /// In en, this message translates to:
  /// **'Crop in the photo'**
  String get aiCropLabel;

  /// Validation: crop required
  ///
  /// In en, this message translates to:
  /// **'Select the crop in the photo.'**
  String get aiNeedCrop;

  /// Button: camera
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get aiTakePhoto;

  /// Button: gallery
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get aiChoosePhoto;

  /// Quality result
  ///
  /// In en, this message translates to:
  /// **'Grade {grade} · {confidence}% confidence'**
  String aiGradeResult(String grade, int confidence);

  /// Result caveat: untrained
  ///
  /// In en, this message translates to:
  /// **'Preview only — don\'t rely on this grade until the model is trained.'**
  String get aiPreviewResult;

  /// Result caveat: crop not trained
  ///
  /// In en, this message translates to:
  /// **'The model has no training data for this crop yet.'**
  String get aiCropNotTrained;

  /// Button applying the suggested grade
  ///
  /// In en, this message translates to:
  /// **'Use grade {grade}'**
  String aiUseGrade(String grade);

  /// Result: grade D
  ///
  /// In en, this message translates to:
  /// **'Below listing grades (D). Consider selling for processing.'**
  String get aiGradeD;

  /// AI service down
  ///
  /// In en, this message translates to:
  /// **'The AI service isn\'t reachable right now. You can still publish your listing.'**
  String get aiUnavailable;

  /// Rate limited
  ///
  /// In en, this message translates to:
  /// **'Too many requests. Please wait a minute and try again.'**
  String get aiTooManyRequests;

  /// Photo rejected
  ///
  /// In en, this message translates to:
  /// **'That photo couldn\'t be used. Try a clear JPEG or PNG under 8 MB.'**
  String get aiInvalidPhoto;

  /// Generic AI failure
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get aiFailed;

  /// Crop name
  ///
  /// In en, this message translates to:
  /// **'Wheat'**
  String get cropWheat;

  /// Crop name
  ///
  /// In en, this message translates to:
  /// **'Rice'**
  String get cropRice;

  /// Crop name
  ///
  /// In en, this message translates to:
  /// **'Mango'**
  String get cropMango;

  /// Crop name
  ///
  /// In en, this message translates to:
  /// **'Maize'**
  String get cropMaize;

  /// Crop name
  ///
  /// In en, this message translates to:
  /// **'Cotton'**
  String get cropCotton;

  /// Crop name
  ///
  /// In en, this message translates to:
  /// **'Sugarcane'**
  String get cropSugarcane;

  /// Listing ledger badge: confirmed
  ///
  /// In en, this message translates to:
  /// **'On ledger'**
  String get ledgerConfirmed;

  /// Listing ledger badge: pending
  ///
  /// In en, this message translates to:
  /// **'Ledger pending'**
  String get ledgerPending;

  /// Listing ledger badge: failed
  ///
  /// In en, this message translates to:
  /// **'Ledger failed'**
  String get ledgerFailed;

  /// Listing ledger badge: none
  ///
  /// In en, this message translates to:
  /// **'No ledger record'**
  String get ledgerMissing;

  /// Farm street or village
  ///
  /// In en, this message translates to:
  /// **'Street / village'**
  String get farmStreet;

  /// Street hint
  ///
  /// In en, this message translates to:
  /// **'e.g. Chak 5, Canal Road'**
  String get farmStreetHint;

  /// Farm city
  ///
  /// In en, this message translates to:
  /// **'City / district'**
  String get farmCity;

  /// Farm province
  ///
  /// In en, this message translates to:
  /// **'Province'**
  String get farmProvince;

  /// Province hint
  ///
  /// In en, this message translates to:
  /// **'Select province'**
  String get farmProvinceHint;

  /// Province
  ///
  /// In en, this message translates to:
  /// **'Punjab'**
  String get provincePunjab;

  /// Province
  ///
  /// In en, this message translates to:
  /// **'Sindh'**
  String get provinceSindh;

  /// Province
  ///
  /// In en, this message translates to:
  /// **'Khyber Pakhtunkhwa'**
  String get provinceKpk;

  /// Province
  ///
  /// In en, this message translates to:
  /// **'Balochistan'**
  String get provinceBalochistan;

  /// Province
  ///
  /// In en, this message translates to:
  /// **'Gilgit-Baltistan'**
  String get provinceGilgitBaltistan;

  /// Province
  ///
  /// In en, this message translates to:
  /// **'Azad Jammu and Kashmir'**
  String get provinceAjk;

  /// Province
  ///
  /// In en, this message translates to:
  /// **'Islamabad Capital Territory'**
  String get provinceIslamabad;

  /// Prompt title shown while farm location is incomplete
  ///
  /// In en, this message translates to:
  /// **'Add your farm\'s pickup location'**
  String get farmLocationPromptTitle;

  /// Prompt body
  ///
  /// In en, this message translates to:
  /// **'Transporters can\'t see or collect your orders until your farm\'s street, city and province are saved.'**
  String get farmLocationPromptBody;

  /// Save button
  ///
  /// In en, this message translates to:
  /// **'Save location'**
  String get farmLocationSave;

  /// Save failure
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the location. Check your connection and try again.'**
  String get farmLocationSaveFailed;

  /// Picker title
  ///
  /// In en, this message translates to:
  /// **'Pin your farm'**
  String get pickFarmLocationTitle;

  /// pickFarmLocationHint
  ///
  /// In en, this message translates to:
  /// **'Move the map so the pin sits on your farm gate. Transporters will navigate to this exact spot.'**
  String get pickFarmLocationHint;

  /// pickDropoffTitle
  ///
  /// In en, this message translates to:
  /// **'Pin the drop-off'**
  String get pickDropoffTitle;

  /// pickDropoffHint
  ///
  /// In en, this message translates to:
  /// **'Move the map so the pin sits where the order should be delivered. The delivery fee is based on this spot.'**
  String get pickDropoffHint;

  /// useMyLocation
  ///
  /// In en, this message translates to:
  /// **'Use my current location'**
  String get useMyLocation;

  /// confirmLocation
  ///
  /// In en, this message translates to:
  /// **'Confirm this spot'**
  String get confirmLocation;

  /// locationOutsidePakistan
  ///
  /// In en, this message translates to:
  /// **'Please choose a location inside Pakistan.'**
  String get locationOutsidePakistan;

  /// locationServiceDisabled
  ///
  /// In en, this message translates to:
  /// **'Location is turned off on this phone. Turn it on, or drag the map to place the pin.'**
  String get locationServiceDisabled;

  /// locationPermissionDenied
  ///
  /// In en, this message translates to:
  /// **'Farm2Fork needs location permission to find you. You can also drag the map to place the pin.'**
  String get locationPermissionDenied;

  /// locationPermissionDeniedForever
  ///
  /// In en, this message translates to:
  /// **'Location permission is blocked. Allow it in Settings. You can also drag the map to place the pin.'**
  String get locationPermissionDeniedForever;

  /// locationUnavailable
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t get your location. Move to open sky and try again. You can also drag the map to place the pin.'**
  String get locationUnavailable;

  /// openSettings
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get openSettings;

  /// pinFarmOnMap
  ///
  /// In en, this message translates to:
  /// **'Pin farm on map'**
  String get pinFarmOnMap;

  /// pinDropoffOnMap
  ///
  /// In en, this message translates to:
  /// **'Pin drop-off on map'**
  String get pinDropoffOnMap;

  /// pinSet
  ///
  /// In en, this message translates to:
  /// **'Location pinned'**
  String get pinSet;

  /// pinOpenMap
  ///
  /// In en, this message translates to:
  /// **'Open map'**
  String get pinOpenMap;

  /// pinChange
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get pinChange;

  /// pinRequired
  ///
  /// In en, this message translates to:
  /// **'Pin the location on the map'**
  String get pinRequired;

  /// deliveryFeePinFirst
  ///
  /// In en, this message translates to:
  /// **'Pin the drop-off to see the delivery fee.'**
  String get deliveryFeePinFirst;

  /// deliveryFeeCalculating
  ///
  /// In en, this message translates to:
  /// **'Calculating delivery fee…'**
  String get deliveryFeeCalculating;

  /// deliveryFeeUnavailable
  ///
  /// In en, this message translates to:
  /// **'Delivery can\'t be priced for this farm yet, so it can\'t be ordered right now.'**
  String get deliveryFeeUnavailable;

  /// deliveryFeeWithDistance
  ///
  /// In en, this message translates to:
  /// **'Delivery ({km} km)'**
  String deliveryFeeWithDistance(String km);

  /// Transporter tab
  ///
  /// In en, this message translates to:
  /// **'Deliveries'**
  String get navDeliveries;

  /// deliveriesTitle
  ///
  /// In en, this message translates to:
  /// **'Deliveries'**
  String get deliveriesTitle;

  /// deliveryHistoryTitle
  ///
  /// In en, this message translates to:
  /// **'Delivery history'**
  String get deliveryHistoryTitle;

  /// noDeliveriesYet
  ///
  /// In en, this message translates to:
  /// **'No deliveries yet. Accepted deliveries will appear here.'**
  String get noDeliveriesYet;

  /// youAreOnline
  ///
  /// In en, this message translates to:
  /// **'You\'re online'**
  String get youAreOnline;

  /// youAreOffline
  ///
  /// In en, this message translates to:
  /// **'You\'re offline'**
  String get youAreOffline;

  /// onlineSubtitle
  ///
  /// In en, this message translates to:
  /// **'You\'ll be offered paid orders from farms within {km} km. Keep the app open so your location stays current.'**
  String onlineSubtitle(String km);

  /// offlineSubtitle
  ///
  /// In en, this message translates to:
  /// **'Go online to receive delivery offers near you.'**
  String get offlineSubtitle;

  /// locationStaleWarning
  ///
  /// In en, this message translates to:
  /// **'Your location is out of date, so you may miss offers. Open the app to refresh it.'**
  String get locationStaleWarning;

  /// offlineHint
  ///
  /// In en, this message translates to:
  /// **'You\'re offline. Turn on the switch above to start receiving deliveries.'**
  String get offlineHint;

  /// noOffersNearby
  ///
  /// In en, this message translates to:
  /// **'No deliveries within {km} km right now. We\'ll notify you when one comes up.'**
  String noOffersNearby(String km);

  /// offersNearYou
  ///
  /// In en, this message translates to:
  /// **'Deliveries near you'**
  String get offersNearYou;

  /// Offer route line
  ///
  /// In en, this message translates to:
  /// **'{farm} ({from}) → {to}'**
  String offerRoute(String farm, String from, String to);

  /// offerDistances
  ///
  /// In en, this message translates to:
  /// **'{toPickup} km to pickup · {trip} km trip'**
  String offerDistances(String toPickup, String trip);

  /// viewOnMap
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get viewOnMap;

  /// acceptDelivery
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get acceptDelivery;

  /// declineDelivery
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get declineDelivery;

  /// offerNoLongerAvailable
  ///
  /// In en, this message translates to:
  /// **'This delivery is no longer available — someone else may have accepted it, or you\'re out of range.'**
  String get offerNoLongerAvailable;

  /// dispatchActionFailed
  ///
  /// In en, this message translates to:
  /// **'That didn\'t work. Check your connection and try again.'**
  String get dispatchActionFailed;

  /// dropoffApproximateNote
  ///
  /// In en, this message translates to:
  /// **'The drop-off is shown approximately (within about 1 km). You\'ll see the exact address after accepting.'**
  String get dropoffApproximateNote;

  /// activeDeliveryTitle
  ///
  /// In en, this message translates to:
  /// **'Your current delivery'**
  String get activeDeliveryTitle;

  /// youEarn
  ///
  /// In en, this message translates to:
  /// **'You earn {amount}'**
  String youEarn(String amount);

  /// navigateToPickup
  ///
  /// In en, this message translates to:
  /// **'Navigate to pickup'**
  String get navigateToPickup;

  /// navigateToDropoff
  ///
  /// In en, this message translates to:
  /// **'Navigate to drop-off'**
  String get navigateToDropoff;

  /// markAllRead
  ///
  /// In en, this message translates to:
  /// **'Mark all read'**
  String get markAllRead;

  /// noNotificationsYet
  ///
  /// In en, this message translates to:
  /// **'No notifications yet.'**
  String get noNotificationsYet;

  /// myAccount
  ///
  /// In en, this message translates to:
  /// **'My account'**
  String get myAccount;

  /// newPost
  ///
  /// In en, this message translates to:
  /// **'New post'**
  String get newPost;

  /// communityEmpty
  ///
  /// In en, this message translates to:
  /// **'No posts yet. Start the conversation!'**
  String get communityEmpty;

  /// communityActionFailed
  ///
  /// In en, this message translates to:
  /// **'That didn\'t work. Please try again.'**
  String get communityActionFailed;

  /// communityRoleFarmer
  ///
  /// In en, this message translates to:
  /// **'Farmer'**
  String get communityRoleFarmer;

  /// communityRoleBuyer
  ///
  /// In en, this message translates to:
  /// **'Buyer'**
  String get communityRoleBuyer;

  /// communityRoleTeam
  ///
  /// In en, this message translates to:
  /// **'Farm2Fork team'**
  String get communityRoleTeam;

  /// postTitleLabel
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get postTitleLabel;

  /// postContentLabel
  ///
  /// In en, this message translates to:
  /// **'What would you like to share?'**
  String get postContentLabel;

  /// postTagsLabel
  ///
  /// In en, this message translates to:
  /// **'Tags (optional)'**
  String get postTagsLabel;

  /// postTagsHint
  ///
  /// In en, this message translates to:
  /// **'e.g. wheat, sowing'**
  String get postTagsHint;

  /// postTooManyTags
  ///
  /// In en, this message translates to:
  /// **'Use at most {max} tags'**
  String postTooManyTags(int max);

  /// postPhotosLabel
  ///
  /// In en, this message translates to:
  /// **'Photos (up to {max})'**
  String postPhotosLabel(int max);

  /// takePhoto
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get takePhoto;

  /// chooseFromGallery
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get chooseFromGallery;

  /// publishPost
  ///
  /// In en, this message translates to:
  /// **'Publish'**
  String get publishPost;

  /// remove
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// removePostConfirm
  ///
  /// In en, this message translates to:
  /// **'Remove this post for everyone?'**
  String get removePostConfirm;

  /// removeCommentConfirm
  ///
  /// In en, this message translates to:
  /// **'Remove this comment?'**
  String get removeCommentConfirm;

  /// send
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// loanStatusPending
  ///
  /// In en, this message translates to:
  /// **'Submitted'**
  String get loanStatusPending;

  /// loanStatusUnderReview
  ///
  /// In en, this message translates to:
  /// **'Under review'**
  String get loanStatusUnderReview;

  /// loanStatusApproved
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get loanStatusApproved;

  /// loanStatusRejected
  ///
  /// In en, this message translates to:
  /// **'Not approved'**
  String get loanStatusRejected;

  /// loanStatusRepaid
  ///
  /// In en, this message translates to:
  /// **'Repaid'**
  String get loanStatusRepaid;

  /// loansFarmerIntroTitle
  ///
  /// In en, this message translates to:
  /// **'Microfinance for your farm'**
  String get loansFarmerIntroTitle;

  /// loansFarmerIntroBody
  ///
  /// In en, this message translates to:
  /// **'Apply for seeds, fertiliser or equipment. A financial partner reviews your farm and Farm2Fork sales history, then approves a monthly repayment plan or explains why not.'**
  String get loansFarmerIntroBody;

  /// loanApply
  ///
  /// In en, this message translates to:
  /// **'Apply for a loan'**
  String get loanApply;

  /// loanOneAtATime
  ///
  /// In en, this message translates to:
  /// **'You can have one application in progress or being repaid at a time.'**
  String get loanOneAtATime;

  /// loansNone
  ///
  /// In en, this message translates to:
  /// **'No applications yet.'**
  String get loansNone;

  /// loanTermsSummary
  ///
  /// In en, this message translates to:
  /// **'{months, plural, =1{1 month} other{{months} months}} · applied {date}'**
  String loanTermsSummary(int months, String date);

  /// loanReviewerNote
  ///
  /// In en, this message translates to:
  /// **'Reviewer: {note}'**
  String loanReviewerNote(String note);

  /// loanRepaidProgress
  ///
  /// In en, this message translates to:
  /// **'Repaid {paid} of {total}'**
  String loanRepaidProgress(String paid, String total);

  /// loanInstalment
  ///
  /// In en, this message translates to:
  /// **'Instalment {n}: {amount}'**
  String loanInstalment(int n, String amount);

  /// loanDueOn
  ///
  /// In en, this message translates to:
  /// **'Due {date}'**
  String loanDueOn(String date);

  /// loanPaidOn
  ///
  /// In en, this message translates to:
  /// **'Paid {date}'**
  String loanPaidOn(String date);

  /// loanMarkPaid
  ///
  /// In en, this message translates to:
  /// **'Mark paid'**
  String get loanMarkPaid;

  /// loanAmountLabel
  ///
  /// In en, this message translates to:
  /// **'Amount (Rs)'**
  String get loanAmountLabel;

  /// loanAmountRange
  ///
  /// In en, this message translates to:
  /// **'Between Rs {min} and Rs {max}'**
  String loanAmountRange(String min, String max);

  /// loanDurationLabel
  ///
  /// In en, this message translates to:
  /// **'Repay over'**
  String get loanDurationLabel;

  /// loanMonths
  ///
  /// In en, this message translates to:
  /// **'{months, plural, =1{1 month} other{{months} months}}'**
  String loanMonths(int months);

  /// loanPurposeLabel
  ///
  /// In en, this message translates to:
  /// **'What is the loan for?'**
  String get loanPurposeLabel;

  /// loanPurposeHint
  ///
  /// In en, this message translates to:
  /// **'e.g. seeds and fertiliser for the wheat season'**
  String get loanPurposeHint;

  /// loanDocumentsLabel
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get loanDocumentsLabel;

  /// loanDocumentsHint
  ///
  /// In en, this message translates to:
  /// **'Photos of your CNIC and land papers speed up the review. Only reviewers can see them.'**
  String get loanDocumentsHint;

  /// loanSubmit
  ///
  /// In en, this message translates to:
  /// **'Submit application'**
  String get loanSubmit;

  /// loanSubmitted
  ///
  /// In en, this message translates to:
  /// **'Application submitted. We\'ll notify you when it\'s reviewed.'**
  String get loanSubmitted;

  /// loanSubmitFailed
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t submit. Check the amount and your connection, then try again.'**
  String get loanSubmitFailed;

  /// loanFilterAll
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get loanFilterAll;

  /// loanQueueEmpty
  ///
  /// In en, this message translates to:
  /// **'No applications here.'**
  String get loanQueueEmpty;

  /// loanReviewTitle
  ///
  /// In en, this message translates to:
  /// **'Loan application'**
  String get loanReviewTitle;

  /// loanLandSize
  ///
  /// In en, this message translates to:
  /// **'Land: {acres} acres'**
  String loanLandSize(String acres);

  /// loanCrops
  ///
  /// In en, this message translates to:
  /// **'Crops: {crops}'**
  String loanCrops(String crops);

  /// loanSalesHistory
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No delivered orders yet} =1{1 delivered order · {revenue}} other{{count} delivered orders · {revenue}}}'**
  String loanSalesHistory(int count, String revenue);

  /// loanDocumentN
  ///
  /// In en, this message translates to:
  /// **'Document {n}'**
  String loanDocumentN(int n);

  /// loanDocumentsExpire
  ///
  /// In en, this message translates to:
  /// **'Links expire after about 10 minutes; reopen the application for new ones.'**
  String get loanDocumentsExpire;

  /// loanStartReview
  ///
  /// In en, this message translates to:
  /// **'Start review'**
  String get loanStartReview;

  /// loanApprove
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get loanApprove;

  /// loanReject
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get loanReject;

  /// loanRejectTitle
  ///
  /// In en, this message translates to:
  /// **'Reason for rejection'**
  String get loanRejectTitle;

  /// loanRejectHint
  ///
  /// In en, this message translates to:
  /// **'The farmer will see this'**
  String get loanRejectHint;

  /// loanActionFailed
  ///
  /// In en, this message translates to:
  /// **'That didn\'t work. Refresh and try again.'**
  String get loanActionFailed;

  /// Demo scan trigger button; no camera scanning is wired up yet
  ///
  /// In en, this message translates to:
  /// **'Simulate Scan (Scan Tomatoes)'**
  String get traceScannerSimulateScan;

  /// Product name shown for the demo trace journey
  ///
  /// In en, this message translates to:
  /// **'Organic Tomatoes'**
  String get traceScannerDemoProductName;

  /// Subtitle confirming the trace journey is backed by the blockchain ledger
  ///
  /// In en, this message translates to:
  /// **'Verified Blockchain Trace Ledger'**
  String get traceScannerVerifiedLedger;

  /// No description provided for @continueSafepay.
  ///
  /// In en, this message translates to:
  /// **'Continue with Safepay'**
  String get continueSafepay;

  /// No description provided for @paymentServerStatus.
  ///
  /// In en, this message translates to:
  /// **'Payment status is confirmed by the server. Return here after checkout and refresh if confirmation is still pending.'**
  String get paymentServerStatus;

  /// No description provided for @paymentCheckoutClosed.
  ///
  /// In en, this message translates to:
  /// **'Checkout was closed. Your saved order is still available to pay.'**
  String get paymentCheckoutClosed;

  /// No description provided for @paymentActionFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open or refresh checkout. Your order is saved. Try again or view your orders.'**
  String get paymentActionFailed;

  /// No description provided for @paymentOrderNumber.
  ///
  /// In en, this message translates to:
  /// **'Order {number}'**
  String paymentOrderNumber(int number);

  /// No description provided for @deliveryLatitude.
  ///
  /// In en, this message translates to:
  /// **'Delivery latitude'**
  String get deliveryLatitude;

  /// No description provided for @deliveryLongitude.
  ///
  /// In en, this message translates to:
  /// **'Delivery longitude'**
  String get deliveryLongitude;

  /// No description provided for @locationInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter valid coordinates inside Pakistan.'**
  String get locationInvalid;

  /// No description provided for @getDeliveryQuote.
  ///
  /// In en, this message translates to:
  /// **'Get delivery quote'**
  String get getDeliveryQuote;

  /// No description provided for @deliveryQuoteRequired.
  ///
  /// In en, this message translates to:
  /// **'Review a delivery quote before placing your order.'**
  String get deliveryQuoteRequired;

  /// No description provided for @deliveryQuoteFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not price delivery. Check your location and ask the farmer to complete their pickup location, then retry.'**
  String get deliveryQuoteFailed;

  /// No description provided for @deliveryFee.
  ///
  /// In en, this message translates to:
  /// **'Delivery fee'**
  String get deliveryFee;

  /// No description provided for @deliveryDistance.
  ///
  /// In en, this message translates to:
  /// **'Estimated delivery distance: {distance} km'**
  String deliveryDistance(String distance);

  /// No description provided for @farmPickupLocation.
  ///
  /// In en, this message translates to:
  /// **'Farm pickup location'**
  String get farmPickupLocation;

  /// No description provided for @farmPickupHelp.
  ///
  /// In en, this message translates to:
  /// **'Save your farm address and map pin so buyers can price delivery and transporters can collect orders.'**
  String get farmPickupHelp;

  /// No description provided for @farmPickupSave.
  ///
  /// In en, this message translates to:
  /// **'Save pickup location'**
  String get farmPickupSave;

  /// No description provided for @farmPickupSaved.
  ///
  /// In en, this message translates to:
  /// **'Pickup location saved.'**
  String get farmPickupSaved;

  /// No description provided for @farmPickupFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load or save your farm location. Check the details and retry.'**
  String get farmPickupFailed;

  /// No description provided for @farmPickupAfterSignup.
  ///
  /// In en, this message translates to:
  /// **'After creating your account, open Listings to save your farm pickup address and map coordinates.'**
  String get farmPickupAfterSignup;

  /// No description provided for @dispatchTitle.
  ///
  /// In en, this message translates to:
  /// **'Delivery availability'**
  String get dispatchTitle;

  /// No description provided for @dispatchLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading availability…'**
  String get dispatchLoading;

  /// No description provided for @dispatchOnline.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get dispatchOnline;

  /// No description provided for @dispatchOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get dispatchOffline;

  /// No description provided for @dispatchFresh.
  ///
  /// In en, this message translates to:
  /// **'Current location is ready for nearby offers.'**
  String get dispatchFresh;

  /// No description provided for @dispatchStale.
  ///
  /// In en, this message translates to:
  /// **'Share your current location to receive and accept offers.'**
  String get dispatchStale;

  /// No description provided for @dispatchRadius.
  ///
  /// In en, this message translates to:
  /// **'Pickup radius'**
  String get dispatchRadius;

  /// No description provided for @dispatchActive.
  ///
  /// In en, this message translates to:
  /// **'Finish your active delivery before accepting another.'**
  String get dispatchActive;

  /// No description provided for @dispatchUpdated.
  ///
  /// In en, this message translates to:
  /// **'Location last shared'**
  String get dispatchUpdated;

  /// No description provided for @dispatchHelp.
  ///
  /// In en, this message translates to:
  /// **'Copy your current coordinates from your map app. Update them when you move or when your location expires.'**
  String get dispatchHelp;

  /// No description provided for @dispatchLatitude.
  ///
  /// In en, this message translates to:
  /// **'Current latitude'**
  String get dispatchLatitude;

  /// No description provided for @dispatchLongitude.
  ///
  /// In en, this message translates to:
  /// **'Current longitude'**
  String get dispatchLongitude;

  /// No description provided for @dispatchGoOnline.
  ///
  /// In en, this message translates to:
  /// **'Go online'**
  String get dispatchGoOnline;

  /// No description provided for @dispatchGoOffline.
  ///
  /// In en, this message translates to:
  /// **'Go offline'**
  String get dispatchGoOffline;

  /// No description provided for @dispatchUpdateLocation.
  ///
  /// In en, this message translates to:
  /// **'Share current location'**
  String get dispatchUpdateLocation;

  /// No description provided for @dispatchRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh status and offers'**
  String get dispatchRefresh;

  /// No description provided for @dispatchError.
  ///
  /// In en, this message translates to:
  /// **'Could not update availability. Check your connection and retry.'**
  String get dispatchError;

  /// No description provided for @dispatchDecline.
  ///
  /// In en, this message translates to:
  /// **'Decline offer'**
  String get dispatchDecline;

  /// No description provided for @dispatchEarning.
  ///
  /// In en, this message translates to:
  /// **'Delivery earning'**
  String get dispatchEarning;

  /// No description provided for @dispatchPickupDistance.
  ///
  /// In en, this message translates to:
  /// **'Distance to farm'**
  String get dispatchPickupDistance;

  /// No description provided for @dispatchDeliveryDistance.
  ///
  /// In en, this message translates to:
  /// **'Estimated delivery distance'**
  String get dispatchDeliveryDistance;

  /// No description provided for @pushDescription.
  ///
  /// In en, this message translates to:
  /// **'Enable push alerts on this device. Your notification inbox is always available. One device per account receives push alerts.'**
  String get pushDescription;

  /// No description provided for @pushEnable.
  ///
  /// In en, this message translates to:
  /// **'Enable push notifications'**
  String get pushEnable;

  /// No description provided for @pushDisable.
  ///
  /// In en, this message translates to:
  /// **'Disable push notifications'**
  String get pushDisable;

  /// No description provided for @pushDenied.
  ///
  /// In en, this message translates to:
  /// **'Allow notifications in device settings, then try again.'**
  String get pushDenied;

  /// No description provided for @pushSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in to enable notifications.'**
  String get pushSignIn;

  /// No description provided for @pushInbox.
  ///
  /// In en, this message translates to:
  /// **'Notification inbox'**
  String get pushInbox;

  /// No description provided for @pushReadAll.
  ///
  /// In en, this message translates to:
  /// **'Mark all as read'**
  String get pushReadAll;

  /// No description provided for @pushEmpty.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet.'**
  String get pushEmpty;

  /// Generic save button
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// Sticky save button on the edit profile screen
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveChanges;

  /// Tooltip for the password visibility toggle
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get showPassword;

  /// Tooltip for the password visibility toggle
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get hidePassword;

  /// Badge: the account email is verified
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get verifiedBadge;

  /// Badge: the account email is not verified yet
  ///
  /// In en, this message translates to:
  /// **'Not verified'**
  String get notVerifiedBadge;

  /// Label of an optional field
  ///
  /// In en, this message translates to:
  /// **'{label} (optional)'**
  String fieldOptional(String label);

  /// Login screen title
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get loginTitle;

  /// Login screen subtitle
  ///
  /// In en, this message translates to:
  /// **'Sign in to buy, sell or deliver fresh produce.'**
  String get loginSubtitle;

  /// Divider between Google and email sign-in
  ///
  /// In en, this message translates to:
  /// **'or use email'**
  String get authOrUseEmail;

  /// Login: empty password message
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get loginPasswordRequired;

  /// Sign-up progress label
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String onboardingStepLabel(int current, int total);

  /// Sign-up role step title
  ///
  /// In en, this message translates to:
  /// **'How will you use Farm2Fork?'**
  String get onboardingRoleTitle;

  /// Sign-up role step subtitle
  ///
  /// In en, this message translates to:
  /// **'Choose the role that fits you. It sets up the right tools.'**
  String get onboardingRoleSubtitle;

  /// Sign-up account step title
  ///
  /// In en, this message translates to:
  /// **'Create your sign-in'**
  String get onboardingAccountTitle;

  /// Sign-up account step subtitle
  ///
  /// In en, this message translates to:
  /// **'Use an email you can open. We\'ll send a verification link.'**
  String get onboardingAccountSubtitle;

  /// Sign-up buyer details step title
  ///
  /// In en, this message translates to:
  /// **'About you'**
  String get onboardingBuyerTitle;

  /// Sign-up buyer details step subtitle
  ///
  /// In en, this message translates to:
  /// **'Tell us who is buying.'**
  String get onboardingBuyerSubtitle;

  /// Sign-up farmer details step title
  ///
  /// In en, this message translates to:
  /// **'About you and your farm'**
  String get onboardingFarmTitle;

  /// Sign-up farmer details step subtitle
  ///
  /// In en, this message translates to:
  /// **'Buyers see your farm name next to your produce.'**
  String get onboardingFarmSubtitle;

  /// Sign-up transporter details step title
  ///
  /// In en, this message translates to:
  /// **'About you and your vehicle'**
  String get onboardingVehicleTitle;

  /// Sign-up transporter details step subtitle
  ///
  /// In en, this message translates to:
  /// **'Vehicle details help match you with deliveries.'**
  String get onboardingVehicleSubtitle;

  /// Sign-up farm pickup step title
  ///
  /// In en, this message translates to:
  /// **'Where do you load produce?'**
  String get onboardingPickupTitle;

  /// Sign-up farm pickup step subtitle
  ///
  /// In en, this message translates to:
  /// **'Transporters collect from this address. You can change it later in Listings.'**
  String get onboardingPickupSubtitle;

  /// Sign-up identity step title
  ///
  /// In en, this message translates to:
  /// **'Your identity'**
  String get onboardingIdentityTitle;

  /// Sign-up identity step subtitle
  ///
  /// In en, this message translates to:
  /// **'Your CNIC is only ever shown masked in the app.'**
  String get onboardingIdentitySubtitle;

  /// Label above the Google identity chip
  ///
  /// In en, this message translates to:
  /// **'Signed in with Google'**
  String get onboardingSignedInWithGoogle;

  /// Hint for the full name field
  ///
  /// In en, this message translates to:
  /// **'The name you want shown on your profile'**
  String get fullNameHint;

  /// Full name too short
  ///
  /// In en, this message translates to:
  /// **'Enter your full name (at least 2 letters)'**
  String get validationNameShort;

  /// Note shown when the buyer type is Individual
  ///
  /// In en, this message translates to:
  /// **'Buying for yourself or your household. No business name needed.'**
  String get businessIndividualNote;

  /// Invalid farm size
  ///
  /// In en, this message translates to:
  /// **'Enter acres as a number, like 12.5'**
  String get validationAcres;

  /// Invalid vehicle number
  ///
  /// In en, this message translates to:
  /// **'Enter the number plate (3 to 20 characters)'**
  String get validationVehicleNumber;

  /// CNIC field hint
  ///
  /// In en, this message translates to:
  /// **'35202-1234567-1'**
  String get cnicHint;

  /// Live CNIC digit counter
  ///
  /// In en, this message translates to:
  /// **'{count} of 13 digits'**
  String cnicDigitsProgress(int count);

  /// CNIC field complete
  ///
  /// In en, this message translates to:
  /// **'13 digits entered'**
  String get cnicComplete;

  /// Phone field hint
  ///
  /// In en, this message translates to:
  /// **'0300 1234567'**
  String get phoneHint;

  /// Normalised phone preview
  ///
  /// In en, this message translates to:
  /// **'Saved as {number}'**
  String phoneSavedAs(String number);

  /// Invalid phone number
  ///
  /// In en, this message translates to:
  /// **'Enter a valid phone number, like 0300 1234567'**
  String get validationPhoneInvalid;

  /// Password rule under the field
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters. Mix letters and numbers to make it stronger.'**
  String get passwordRuleHint;

  /// Password strength level
  ///
  /// In en, this message translates to:
  /// **'Weak'**
  String get passwordStrengthWeak;

  /// Password strength level
  ///
  /// In en, this message translates to:
  /// **'Okay'**
  String get passwordStrengthFair;

  /// Password strength level
  ///
  /// In en, this message translates to:
  /// **'Strong'**
  String get passwordStrengthStrong;

  /// Password strength with level
  ///
  /// In en, this message translates to:
  /// **'Password strength: {strength}'**
  String passwordStrengthIs(String strength);

  /// Resend cooldown label
  ///
  /// In en, this message translates to:
  /// **'Resend email in {seconds}s'**
  String verifyResendIn(int seconds);

  /// Hint on the verify email screen
  ///
  /// In en, this message translates to:
  /// **'Can\'t find it? Check your spam or junk folder.'**
  String get verifyCheckSpam;

  /// Leaves the verify screen and returns to login
  ///
  /// In en, this message translates to:
  /// **'Use a different email'**
  String get verifyUseDifferentEmail;

  /// Profile section header
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get profileSectionAccount;

  /// Profile section header
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get profileSectionPreferences;

  /// Edit profile entry and screen title
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get editProfile;

  /// Profile load error
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your profile. Check your connection and try again.'**
  String get profileLoadFailed;

  /// Edit profile section
  ///
  /// In en, this message translates to:
  /// **'Personal details'**
  String get profileSectionPersonal;

  /// Edit profile section
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get profileSectionBusiness;

  /// Edit profile section
  ///
  /// In en, this message translates to:
  /// **'Farm'**
  String get profileSectionFarm;

  /// Edit profile section
  ///
  /// In en, this message translates to:
  /// **'Vehicle'**
  String get profileSectionVehicle;

  /// Edit profile read-only section
  ///
  /// In en, this message translates to:
  /// **'Sign-in and identity'**
  String get profileSectionIdentity;

  /// Note under read-only email and CNIC
  ///
  /// In en, this message translates to:
  /// **'These can\'t be changed in the app. Contact support if something is wrong.'**
  String get profileIdentityLocked;

  /// Farm location row when empty
  ///
  /// In en, this message translates to:
  /// **'Not set yet'**
  String get profileFarmLocationNotSet;

  /// Snack after saving the profile
  ///
  /// In en, this message translates to:
  /// **'Profile updated.'**
  String get profileSaved;

  /// Profile save error
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save your changes. Check your connection and try again.'**
  String get profileSaveFailed;

  /// Field-level error returned by the server
  ///
  /// In en, this message translates to:
  /// **'“{field}” was not accepted. Check it and try again.'**
  String profileFieldRejected(String field);

  /// Unsaved changes dialog title
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get discardChangesTitle;

  /// Unsaved changes dialog body
  ///
  /// In en, this message translates to:
  /// **'You have unsaved changes. If you leave now, they\'ll be lost.'**
  String get discardChangesMessage;

  /// Unsaved changes dialog confirm
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discardChanges;

  /// Unsaved changes dialog cancel
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get keepEditing;

  /// Profile photo button
  ///
  /// In en, this message translates to:
  /// **'Change photo'**
  String get profilePhotoChange;

  /// Profile photo button
  ///
  /// In en, this message translates to:
  /// **'Add photo'**
  String get profilePhotoAdd;

  /// Profile photo button
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get profilePhotoRemove;

  /// Photo source option
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get profilePhotoGallery;

  /// Photo source option
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get profilePhotoCamera;

  /// Cropper toolbar title
  ///
  /// In en, this message translates to:
  /// **'Crop photo'**
  String get profilePhotoCropTitle;

  /// Photo upload progress
  ///
  /// In en, this message translates to:
  /// **'Uploading photo…'**
  String get profilePhotoUploading;

  /// Photo upload success
  ///
  /// In en, this message translates to:
  /// **'Photo updated.'**
  String get profilePhotoUpdated;

  /// Photo removal success
  ///
  /// In en, this message translates to:
  /// **'Photo removed.'**
  String get profilePhotoRemoved;

  /// Photo upload error
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t update your photo. Check your connection and try again.'**
  String get profilePhotoFailed;

  /// Photo picker error
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open your photos or camera. Check the app\'s permissions in Settings.'**
  String get profilePhotoPickFailed;

  /// Accessibility label of an avatar
  ///
  /// In en, this message translates to:
  /// **'Profile photo of {name}'**
  String profilePhotoOf(String name);

  /// No description provided for @cropOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get cropOther;

  /// No description provided for @aiOtherCropNoGrading.
  ///
  /// In en, this message translates to:
  /// **'AI grading is not available for this crop. You can still list it and choose a quality grade manually.'**
  String get aiOtherCropNoGrading;

  /// No description provided for @aiGradeAdvisory.
  ///
  /// In en, this message translates to:
  /// **'This grade is a model suggestion. Review it before choosing to use it.'**
  String get aiGradeAdvisory;

  /// No description provided for @editListingTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit listing'**
  String get editListingTitle;

  /// No description provided for @listingEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get listingEdit;

  /// No description provided for @listingUpdated.
  ///
  /// In en, this message translates to:
  /// **'Listing updated'**
  String get listingUpdated;

  /// No description provided for @listingActionFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save this change. Please try again.'**
  String get listingActionFailed;

  /// No description provided for @listingPhotos.
  ///
  /// In en, this message translates to:
  /// **'Product photos'**
  String get listingPhotos;

  /// No description provided for @listingPhotosHint.
  ///
  /// In en, this message translates to:
  /// **'Up to 4 JPEG, PNG or WebP photos, 5 MB each. The first photo is the cover.'**
  String get listingPhotosHint;

  /// No description provided for @listingAddPhoto.
  ///
  /// In en, this message translates to:
  /// **'Add photo'**
  String get listingAddPhoto;

  /// No description provided for @listingPhotoError.
  ///
  /// In en, this message translates to:
  /// **'Choose a JPEG, PNG or WebP photo under 5 MB. Check photo access and try again.'**
  String get listingPhotoError;

  /// No description provided for @listingUseCover.
  ///
  /// In en, this message translates to:
  /// **'Use as cover'**
  String get listingUseCover;

  /// No description provided for @cancelUnpaidOrder.
  ///
  /// In en, this message translates to:
  /// **'Cancel unpaid order'**
  String get cancelUnpaidOrder;

  /// No description provided for @cancelUnpaidOrderConfirm.
  ///
  /// In en, this message translates to:
  /// **'Cancel this unpaid draft order? No payment has been started.'**
  String get cancelUnpaidOrderConfirm;

  /// No description provided for @orderCancelFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not cancel this order. Refresh its status; a started payment must be handled through support.'**
  String get orderCancelFailed;

  /// No description provided for @pushUnread.
  ///
  /// In en, this message translates to:
  /// **'Unread'**
  String get pushUnread;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @notificationAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get notificationAll;

  /// No description provided for @notificationInboxHint.
  ///
  /// In en, this message translates to:
  /// **'Order, delivery and account updates.'**
  String get notificationInboxHint;

  /// No description provided for @notificationUpdating.
  ///
  /// In en, this message translates to:
  /// **'Updating…'**
  String get notificationUpdating;

  /// No description provided for @notificationUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not mark notifications as read. Please try again.'**
  String get notificationUpdateFailed;

  /// No description provided for @notificationCaughtUp.
  ///
  /// In en, this message translates to:
  /// **'You’re all caught up'**
  String get notificationCaughtUp;

  /// No description provided for @notificationEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'New order, delivery and account updates will appear here.'**
  String get notificationEmptyHint;

  /// No description provided for @notificationViewRelated.
  ///
  /// In en, this message translates to:
  /// **'View related activity'**
  String get notificationViewRelated;

  /// No description provided for @notificationViewInbox.
  ///
  /// In en, this message translates to:
  /// **'Open notification inbox'**
  String get notificationViewInbox;

  /// No description provided for @notificationDeviceAlerts.
  ///
  /// In en, this message translates to:
  /// **'Device alerts'**
  String get notificationDeviceAlerts;

  /// No description provided for @notificationEnabled.
  ///
  /// In en, this message translates to:
  /// **'Enabled on this device'**
  String get notificationEnabled;

  /// No description provided for @notificationDisabled.
  ///
  /// In en, this message translates to:
  /// **'Disabled on this device'**
  String get notificationDisabled;

  /// No description provided for @profileOverviewHint.
  ///
  /// In en, this message translates to:
  /// **'Manage your details, preferences and notifications.'**
  String get profileOverviewHint;

  /// No description provided for @profileEditHint.
  ///
  /// In en, this message translates to:
  /// **'Your contact details, business or farm information.'**
  String get profileEditHint;

  /// No description provided for @profileNotificationHint.
  ///
  /// In en, this message translates to:
  /// **'Read your order and delivery updates.'**
  String get profileNotificationHint;

  /// No description provided for @profilePreferencesHint.
  ///
  /// In en, this message translates to:
  /// **'Choose how Farm2Fork works for you.'**
  String get profilePreferencesHint;

  /// No description provided for @foregroundLocationNote.
  ///
  /// In en, this message translates to:
  /// **'Location is shared only while this app is open. Keep it open to receive work and update your delivery location.'**
  String get foregroundLocationNote;

  /// No description provided for @deliveryCodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Delivery code'**
  String get deliveryCodeTitle;

  /// No description provided for @deliveryCodeHelp.
  ///
  /// In en, this message translates to:
  /// **'Ask the buyer for their current code after handing over the goods.'**
  String get deliveryCodeHelp;

  /// No description provided for @buyerCodeHelp.
  ///
  /// In en, this message translates to:
  /// **'Share this code with your driver only after you receive the goods. A new code invalidates the previous code.'**
  String get buyerCodeHelp;

  /// No description provided for @revealDeliveryCode.
  ///
  /// In en, this message translates to:
  /// **'Show delivery code'**
  String get revealDeliveryCode;

  /// No description provided for @reissueDeliveryCode.
  ///
  /// In en, this message translates to:
  /// **'Issue a new code'**
  String get reissueDeliveryCode;

  /// No description provided for @verifyDelivery.
  ///
  /// In en, this message translates to:
  /// **'Verify code and complete'**
  String get verifyDelivery;

  /// No description provided for @deliveryCodeError.
  ///
  /// In en, this message translates to:
  /// **'Could not verify this code. Check the current code with the buyer and try again. The delivery remains active until verified.'**
  String get deliveryCodeError;

  /// No description provided for @reportDeliveryProblem.
  ///
  /// In en, this message translates to:
  /// **'Report a delivery problem'**
  String get reportDeliveryProblem;

  /// No description provided for @problemBeforePickup.
  ///
  /// In en, this message translates to:
  /// **'This report stops this assignment. An administrator must resolve it before reassignment.'**
  String get problemBeforePickup;

  /// No description provided for @problemInCustody.
  ///
  /// In en, this message translates to:
  /// **'You have picked up the goods. Keep them safe; an administrator must resolve custody before another driver can be assigned.'**
  String get problemInCustody;

  /// No description provided for @pickupUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Pickup unavailable'**
  String get pickupUnavailable;

  /// No description provided for @recipientUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Recipient unavailable'**
  String get recipientUnavailable;

  /// No description provided for @vehicleIssue.
  ///
  /// In en, this message translates to:
  /// **'Vehicle issue'**
  String get vehicleIssue;

  /// No description provided for @otherDeliveryProblem.
  ///
  /// In en, this message translates to:
  /// **'Other problem'**
  String get otherDeliveryProblem;

  /// No description provided for @optionalDeliveryNote.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get optionalDeliveryNote;

  /// No description provided for @problemReportSuccess.
  ///
  /// In en, this message translates to:
  /// **'Problem recorded. Awaiting administrator resolution.'**
  String get problemReportSuccess;

  /// No description provided for @navigationUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Could not open navigation. Use the address shown on this delivery.'**
  String get navigationUnavailable;

  /// No description provided for @deliveryEarnings.
  ///
  /// In en, this message translates to:
  /// **'Delivery earnings'**
  String get deliveryEarnings;

  /// No description provided for @earnedTotal.
  ///
  /// In en, this message translates to:
  /// **'Earned'**
  String get earnedTotal;

  /// No description provided for @unpaidTotal.
  ///
  /// In en, this message translates to:
  /// **'Unpaid'**
  String get unpaidTotal;

  /// No description provided for @paidTotal.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get paidTotal;

  /// No description provided for @manualPayoutNote.
  ///
  /// In en, this message translates to:
  /// **'Payouts shown here are payments recorded by an administrator after an external transfer.'**
  String get manualPayoutNote;

  /// No description provided for @payoutRecords.
  ///
  /// In en, this message translates to:
  /// **'Payout records'**
  String get payoutRecords;

  /// No description provided for @noEarningsYet.
  ///
  /// In en, this message translates to:
  /// **'No verified delivery earnings yet.'**
  String get noEarningsYet;

  /// No description provided for @noPayoutsYet.
  ///
  /// In en, this message translates to:
  /// **'No payouts recorded yet.'**
  String get noPayoutsYet;

  /// No description provided for @deliveryUnitUnavailable.
  ///
  /// In en, this message translates to:
  /// **'unit unavailable'**
  String get deliveryUnitUnavailable;

  /// No description provided for @earningsLedgerScope.
  ///
  /// In en, this message translates to:
  /// **'Totals include deliveries completed with buyer confirmation. Earlier deliveries require reconciliation.'**
  String get earningsLedgerScope;

  /// No description provided for @payoutCorrectionRecord.
  ///
  /// In en, this message translates to:
  /// **'Record correction; no bank transfer was reversed'**
  String get payoutCorrectionRecord;

  /// No description provided for @deliveryReconcileRequired.
  ///
  /// In en, this message translates to:
  /// **'The last action could not be confirmed. Refresh the delivery before trying another action.'**
  String get deliveryReconcileRequired;

  /// Button: show the place in Google Maps
  ///
  /// In en, this message translates to:
  /// **'Open in Google Maps'**
  String get openInGoogleMaps;

  /// deliveryMapTitle
  ///
  /// In en, this message translates to:
  /// **'Live delivery map'**
  String get deliveryMapTitle;

  /// mapYourFarm
  ///
  /// In en, this message translates to:
  /// **'Your farm'**
  String get mapYourFarm;

  /// mapYourDropoff
  ///
  /// In en, this message translates to:
  /// **'Your drop-off'**
  String get mapYourDropoff;

  /// mapTransporter
  ///
  /// In en, this message translates to:
  /// **'Transporter'**
  String get mapTransporter;

  /// transporterLocationWaiting
  ///
  /// In en, this message translates to:
  /// **'The transporter\'s position appears here while their app is open.'**
  String get transporterLocationWaiting;

  /// transporterLocationJustNow
  ///
  /// In en, this message translates to:
  /// **'Transporter position updated just now.'**
  String get transporterLocationJustNow;

  /// Age of the transporter position
  ///
  /// In en, this message translates to:
  /// **'Transporter position updated {minutes} min ago.'**
  String transporterLocationMinutes(int minutes);

  /// No description provided for @orderQrTitle.
  ///
  /// In en, this message translates to:
  /// **'Order QR'**
  String get orderQrTitle;

  /// No description provided for @orderQrDescription.
  ///
  /// In en, this message translates to:
  /// **'Scan to follow this order from farm to delivery.'**
  String get orderQrDescription;

  /// No description provided for @orderJourneyTitle.
  ///
  /// In en, this message translates to:
  /// **'Order journey'**
  String get orderJourneyTitle;

  /// No description provided for @orderJourneyPublic.
  ///
  /// In en, this message translates to:
  /// **'This public journey keeps addresses, payment amounts and personal details private.'**
  String get orderJourneyPublic;

  /// No description provided for @orderQrUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The QR is unavailable. Payment may still be processing or the order may have been refunded.'**
  String get orderQrUnavailable;

  /// No description provided for @orderQrCopied.
  ///
  /// In en, this message translates to:
  /// **'Order link copied'**
  String get orderQrCopied;

  /// No description provided for @orderQrCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get orderQrCopy;

  /// No description provided for @orderQrShare.
  ///
  /// In en, this message translates to:
  /// **'Share QR'**
  String get orderQrShare;

  /// No description provided for @orderQrView.
  ///
  /// In en, this message translates to:
  /// **'View journey'**
  String get orderQrView;

  /// No description provided for @orderTraceNotFound.
  ///
  /// In en, this message translates to:
  /// **'Order journey unavailable'**
  String get orderTraceNotFound;

  /// No description provided for @orderTraceNotFoundDesc.
  ///
  /// In en, this message translates to:
  /// **'Check the QR link. Only confirmed, paid orders have a public journey.'**
  String get orderTraceNotFoundDesc;

  /// No description provided for @orderTracePaidAt.
  ///
  /// In en, this message translates to:
  /// **'Payment confirmed'**
  String get orderTracePaidAt;

  /// No description provided for @orderTraceLedgerUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Ledger readback is unavailable. Recorded events are shown below; independent verification is pending.'**
  String get orderTraceLedgerUnavailable;

  /// No description provided for @orderTraceLedgerChecked.
  ///
  /// In en, this message translates to:
  /// **'Ledger records checked'**
  String get orderTraceLedgerChecked;

  /// No description provided for @orderPrivateDetails.
  ///
  /// In en, this message translates to:
  /// **'Private order details'**
  String get orderPrivateDetails;

  /// No description provided for @qrScanCamera.
  ///
  /// In en, this message translates to:
  /// **'Scan QR code'**
  String get qrScanCamera;

  /// No description provided for @qrCameraHint.
  ///
  /// In en, this message translates to:
  /// **'Point your camera at a Farm2Fork product or order QR code.'**
  String get qrCameraHint;

  /// No description provided for @qrCameraUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Camera unavailable. Allow camera access in Settings, or paste your QR link below.'**
  String get qrCameraUnavailable;

  /// No description provided for @qrCameraTorch.
  ///
  /// In en, this message translates to:
  /// **'Toggle torch'**
  String get qrCameraTorch;

  /// No description provided for @qrInvalidCode.
  ///
  /// In en, this message translates to:
  /// **'This is not a Farm2Fork QR code. Try another code or paste a valid link.'**
  String get qrInvalidCode;

  /// No description provided for @qrUseLink.
  ///
  /// In en, this message translates to:
  /// **'Paste a link instead'**
  String get qrUseLink;

  /// No description provided for @qrScanAgain.
  ///
  /// In en, this message translates to:
  /// **'Scan again'**
  String get qrScanAgain;

  /// No description provided for @orderTraceLedgerMismatch.
  ///
  /// In en, this message translates to:
  /// **'Ledger readback did not match this event. Verification is incomplete.'**
  String get orderTraceLedgerMismatch;

  /// No description provided for @aiReviewRecovery.
  ///
  /// In en, this message translates to:
  /// **'Photo needs review. Retake a clear crop photo or choose the grade manually.'**
  String get aiReviewRecovery;

  /// No description provided for @aiWholesaleBasis.
  ///
  /// In en, this message translates to:
  /// **'Official wholesale reference, not a farm-gate or live price. Set your own listing price.'**
  String get aiWholesaleBasis;

  /// No description provided for @aiWholesaleObservation.
  ///
  /// In en, this message translates to:
  /// **'Historical observation: {date} · {source} · {market} ({count} markets) · {currency}'**
  String aiWholesaleObservation(
    String date,
    String source,
    String market,
    int count,
    String currency,
  );

  /// cityPickerChooseProvince
  ///
  /// In en, this message translates to:
  /// **'Choose your province'**
  String get cityPickerChooseProvince;

  /// cityPickerSearchHint
  ///
  /// In en, this message translates to:
  /// **'Search for your city'**
  String get cityPickerSearchHint;

  /// cityPickerClearSearch
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get cityPickerClearSearch;

  /// cityPickerChangeProvince
  ///
  /// In en, this message translates to:
  /// **'Change province'**
  String get cityPickerChangeProvince;

  /// cityPickerNoResults
  ///
  /// In en, this message translates to:
  /// **'No city found. Check the spelling or pick another province.'**
  String get cityPickerNoResults;

  /// cityPickerLoadFailed
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the city list. Please try again.'**
  String get cityPickerLoadFailed;

  /// cityPickerFieldHint
  ///
  /// In en, this message translates to:
  /// **'Choose province and city'**
  String get cityPickerFieldHint;

  /// cityPickerRequired
  ///
  /// In en, this message translates to:
  /// **'Please choose your city.'**
  String get cityPickerRequired;

  /// pinFarFromCityTitle
  ///
  /// In en, this message translates to:
  /// **'Is this the right place?'**
  String get pinFarFromCityTitle;

  /// pinFarFromCityKeep
  ///
  /// In en, this message translates to:
  /// **'Yes, use this spot'**
  String get pinFarFromCityKeep;

  /// pinFarFromCityMove
  ///
  /// In en, this message translates to:
  /// **'No, move the pin'**
  String get pinFarFromCityMove;

  /// locationDataCredits
  ///
  /// In en, this message translates to:
  /// **'Location data'**
  String get locationDataCredits;

  /// locationTimeout
  ///
  /// In en, this message translates to:
  /// **'Finding your location is taking too long. Move to open sky and try again, or drag the map to place the pin.'**
  String get locationTimeout;

  /// locationLowAccuracy
  ///
  /// In en, this message translates to:
  /// **'Your location is not exact. Check the pin and drag the map to fix it.'**
  String get locationLowAccuracy;

  /// mapAttributionOpenStreetMap
  ///
  /// In en, this message translates to:
  /// **'© OpenStreetMap contributors'**
  String get mapAttributionOpenStreetMap;

  /// cityPickerCityCount
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 city} other{{count} cities}}'**
  String cityPickerCityCount(int count);

  /// pinFarFromCityBody
  ///
  /// In en, this message translates to:
  /// **'This pin is about {km} km from {city}. Is this where you mean?'**
  String pinFarFromCityBody(String km, String city);

  /// No description provided for @deliveryStepPickup.
  ///
  /// In en, this message translates to:
  /// **'Pick up'**
  String get deliveryStepPickup;

  /// No description provided for @deliveryStepOnTheWay.
  ///
  /// In en, this message translates to:
  /// **'On the way'**
  String get deliveryStepOnTheWay;

  /// No description provided for @deliveryStepHandover.
  ///
  /// In en, this message translates to:
  /// **'Hand over'**
  String get deliveryStepHandover;

  /// No description provided for @nextStepHeadToPickup.
  ///
  /// In en, this message translates to:
  /// **'Go to the farm and collect the order.'**
  String get nextStepHeadToPickup;

  /// No description provided for @nextStepStartTrip.
  ///
  /// In en, this message translates to:
  /// **'Order collected. Start the trip to the buyer.'**
  String get nextStepStartTrip;

  /// No description provided for @nextStepHandover.
  ///
  /// In en, this message translates to:
  /// **'Hand over the order and enter the buyer\'s code.'**
  String get nextStepHandover;

  /// No description provided for @onlineShort.
  ///
  /// In en, this message translates to:
  /// **'Receiving offers within {km} km'**
  String onlineShort(String km);

  /// No description provided for @locationOpenAppNote.
  ///
  /// In en, this message translates to:
  /// **'Keep the app open so your location stays current.'**
  String get locationOpenAppNote;

  /// No description provided for @toPickupKm.
  ///
  /// In en, this message translates to:
  /// **'{km} km to pickup'**
  String toPickupKm(String km);

  /// No description provided for @tripKm.
  ///
  /// In en, this message translates to:
  /// **'{km} km trip'**
  String tripKm(String km);

  /// No description provided for @callContact.
  ///
  /// In en, this message translates to:
  /// **'Call {name}'**
  String callContact(String name);

  /// No description provided for @reportProblemShort.
  ///
  /// In en, this message translates to:
  /// **'Report a problem'**
  String get reportProblemShort;

  /// No description provided for @communityRoleTransporter.
  ///
  /// In en, this message translates to:
  /// **'Transporter'**
  String get communityRoleTransporter;

  /// No description provided for @feedSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search posts'**
  String get feedSearchHint;

  /// No description provided for @feedSortLatest.
  ///
  /// In en, this message translates to:
  /// **'Latest'**
  String get feedSortLatest;

  /// No description provided for @feedSortTop.
  ///
  /// In en, this message translates to:
  /// **'Most liked'**
  String get feedSortTop;

  /// No description provided for @feedTrending.
  ///
  /// In en, this message translates to:
  /// **'Topics'**
  String get feedTrending;

  /// No description provided for @postKindAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get postKindAll;

  /// No description provided for @postKindDiscussion.
  ///
  /// In en, this message translates to:
  /// **'Discussion'**
  String get postKindDiscussion;

  /// No description provided for @postKindQuestion.
  ///
  /// In en, this message translates to:
  /// **'Question'**
  String get postKindQuestion;

  /// No description provided for @postKindTip.
  ///
  /// In en, this message translates to:
  /// **'Tip'**
  String get postKindTip;

  /// No description provided for @postKindMarket.
  ///
  /// In en, this message translates to:
  /// **'Buy & sell'**
  String get postKindMarket;

  /// No description provided for @postKindLabel.
  ///
  /// In en, this message translates to:
  /// **'What are you sharing?'**
  String get postKindLabel;

  /// No description provided for @replyAction.
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get replyAction;

  /// No description provided for @reportAction.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get reportAction;

  /// No description provided for @reportTitle.
  ///
  /// In en, this message translates to:
  /// **'Report this'**
  String get reportTitle;

  /// No description provided for @reportSubtitle.
  ///
  /// In en, this message translates to:
  /// **'The Farm2Fork team will look at it. The author is not told who reported.'**
  String get reportSubtitle;

  /// No description provided for @reportReasonSpam.
  ///
  /// In en, this message translates to:
  /// **'Spam or advertising'**
  String get reportReasonSpam;

  /// No description provided for @reportReasonAbuse.
  ///
  /// In en, this message translates to:
  /// **'Abuse or harassment'**
  String get reportReasonAbuse;

  /// No description provided for @reportReasonMisinformation.
  ///
  /// In en, this message translates to:
  /// **'Wrong or misleading information'**
  String get reportReasonMisinformation;

  /// No description provided for @reportReasonScam.
  ///
  /// In en, this message translates to:
  /// **'Scam or fraud'**
  String get reportReasonScam;

  /// No description provided for @reportReasonOther.
  ///
  /// In en, this message translates to:
  /// **'Something else'**
  String get reportReasonOther;

  /// No description provided for @reportNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Add a detail (optional)'**
  String get reportNoteHint;

  /// No description provided for @reportSubmit.
  ///
  /// In en, this message translates to:
  /// **'Send report'**
  String get reportSubmit;

  /// No description provided for @reportSent.
  ///
  /// In en, this message translates to:
  /// **'Thanks. The team will review it.'**
  String get reportSent;

  /// No description provided for @reportAlreadySent.
  ///
  /// In en, this message translates to:
  /// **'You have already reported this.'**
  String get reportAlreadySent;

  /// No description provided for @editPost.
  ///
  /// In en, this message translates to:
  /// **'Edit post'**
  String get editPost;

  /// No description provided for @postEdited.
  ///
  /// In en, this message translates to:
  /// **'Edited'**
  String get postEdited;

  /// No description provided for @communityNoResults.
  ///
  /// In en, this message translates to:
  /// **'No posts match. Try other words or clear the filters.'**
  String get communityNoResults;

  /// No description provided for @moreOptions.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get moreOptions;

  /// No description provided for @feedLikeCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 like} other{{count} likes}}'**
  String feedLikeCount(int count);

  /// No description provided for @replyingTo.
  ///
  /// In en, this message translates to:
  /// **'Replying to {name}'**
  String replyingTo(String name);

  /// No description provided for @yourRating.
  ///
  /// In en, this message translates to:
  /// **'Your rating'**
  String get yourRating;

  /// No description provided for @rateOrder.
  ///
  /// In en, this message translates to:
  /// **'Rate this order'**
  String get rateOrder;

  /// No description provided for @rateOrderTitle.
  ///
  /// In en, this message translates to:
  /// **'How was this order?'**
  String get rateOrderTitle;

  /// No description provided for @rateOrderHint.
  ///
  /// In en, this message translates to:
  /// **'Your rating is shown on the farmer\'s profile and helps other buyers.'**
  String get rateOrderHint;

  /// No description provided for @reviewCommentHint.
  ///
  /// In en, this message translates to:
  /// **'Tell other buyers about quality, packing and delivery (optional)'**
  String get reviewCommentHint;

  /// No description provided for @submitReview.
  ///
  /// In en, this message translates to:
  /// **'Submit review'**
  String get submitReview;

  /// No description provided for @reviewThanks.
  ///
  /// In en, this message translates to:
  /// **'Thanks for your review.'**
  String get reviewThanks;

  /// No description provided for @farmerReplyLabel.
  ///
  /// In en, this message translates to:
  /// **'Farmer\'s reply'**
  String get farmerReplyLabel;

  /// No description provided for @buyerReviews.
  ///
  /// In en, this message translates to:
  /// **'Buyer reviews'**
  String get buyerReviews;

  /// No description provided for @noReviewsYet.
  ///
  /// In en, this message translates to:
  /// **'No reviews yet. They appear here after buyers rate delivered orders.'**
  String get noReviewsYet;

  /// No description provided for @replyToReview.
  ///
  /// In en, this message translates to:
  /// **'Reply to this review'**
  String get replyToReview;

  /// No description provided for @replyOnceHint.
  ///
  /// In en, this message translates to:
  /// **'You can reply once. Buyers will see it.'**
  String get replyOnceHint;

  /// No description provided for @mandiRates.
  ///
  /// In en, this message translates to:
  /// **'Mandi rates'**
  String get mandiRates;

  /// No description provided for @mandiRatesHint.
  ///
  /// In en, this message translates to:
  /// **'Latest official market prices'**
  String get mandiRatesHint;

  /// No description provided for @mandiRatesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No rate list has been published yet. Check back soon.'**
  String get mandiRatesEmpty;

  /// No description provided for @mandiRatesNote.
  ///
  /// In en, this message translates to:
  /// **'Official wholesale prices. Use them as a guide when you set or compare a price.'**
  String get mandiRatesNote;

  /// No description provided for @mandiRatesSearch.
  ///
  /// In en, this message translates to:
  /// **'Search a crop'**
  String get mandiRatesSearch;

  /// No description provided for @mandiRatesNoMatch.
  ///
  /// In en, this message translates to:
  /// **'This list has no crop with that name.'**
  String get mandiRatesNoMatch;

  /// No description provided for @unit40Kg.
  ///
  /// In en, this message translates to:
  /// **'40 kg'**
  String get unit40Kg;

  /// No description provided for @unit100Kg.
  ///
  /// In en, this message translates to:
  /// **'100 kg'**
  String get unit100Kg;

  /// No description provided for @ratingOutOfFive.
  ///
  /// In en, this message translates to:
  /// **'{rating} out of 5'**
  String ratingOutOfFive(String rating);

  /// No description provided for @reviewCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 review} other{{count} reviews}}'**
  String reviewCount(int count);

  /// No description provided for @mandiRatesObserved.
  ///
  /// In en, this message translates to:
  /// **'Prices of {date} · {source}'**
  String mandiRatesObserved(String date, String source);

  /// No description provided for @mandiRatePer.
  ///
  /// In en, this message translates to:
  /// **'per {unit}'**
  String mandiRatePer(String unit);

  /// No description provided for @mandiRateFair.
  ///
  /// In en, this message translates to:
  /// **'Fair price {amount}'**
  String mandiRateFair(String amount);

  /// No description provided for @aiReasonHeading.
  ///
  /// In en, this message translates to:
  /// **'No AI grade for this photo'**
  String get aiReasonHeading;

  /// No description provided for @aiReasonOtherCrop.
  ///
  /// In en, this message translates to:
  /// **'This looks like {seen}, not {crop}. Choose the right crop or take another photo.'**
  String aiReasonOtherCrop(String seen, String crop);

  /// No description provided for @aiReasonCropNotSeen.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t recognise {crop} in this photo. Take one that clearly shows your crop.'**
  String aiReasonCropNotSeen(String crop);

  /// No description provided for @aiReasonUnsure.
  ///
  /// In en, this message translates to:
  /// **'The AI isn\'t sure enough to suggest a grade for this photo.'**
  String get aiReasonUnsure;

  /// No description provided for @aiReasonUnfamiliar.
  ///
  /// In en, this message translates to:
  /// **'The AI can\'t grade this kind of photo reliably yet.'**
  String get aiReasonUnfamiliar;

  /// No description provided for @aiProblemBlurry.
  ///
  /// In en, this message translates to:
  /// **'The photo is blurry. Hold the phone steady and tap the crop to focus.'**
  String get aiProblemBlurry;

  /// No description provided for @aiProblemTooDark.
  ///
  /// In en, this message translates to:
  /// **'The photo is too dark. Take it in daylight or near a window.'**
  String get aiProblemTooDark;

  /// No description provided for @aiProblemTooBright.
  ///
  /// In en, this message translates to:
  /// **'The photo is too bright. Move out of direct sunlight.'**
  String get aiProblemTooBright;

  /// No description provided for @aiProblemTooFar.
  ///
  /// In en, this message translates to:
  /// **'The crop is too far away. Move closer.'**
  String get aiProblemTooFar;

  /// No description provided for @aiProblemObstructed.
  ///
  /// In en, this message translates to:
  /// **'Something is covering the crop. Clear it and try again.'**
  String get aiProblemObstructed;

  /// No description provided for @aiProblemMixedProduce.
  ///
  /// In en, this message translates to:
  /// **'There is more than one crop in the photo. Photograph one crop at a time.'**
  String get aiProblemMixedProduce;

  /// No description provided for @aiProblemWatermarkOrGraphic.
  ///
  /// In en, this message translates to:
  /// **'The photo has a watermark or text on it. Use your own photo of your crop.'**
  String get aiProblemWatermarkOrGraphic;

  /// No description provided for @aiProblemLowResolution.
  ///
  /// In en, this message translates to:
  /// **'The photo is too small to show detail. Use your phone\'s camera and move closer.'**
  String get aiProblemLowResolution;

  /// No description provided for @aiGuideTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose the grade yourself'**
  String get aiGuideTitle;

  /// No description provided for @aiGuideGrainHow.
  ///
  /// In en, this message translates to:
  /// **'Take a handful from the middle of the sack and count 100 grains. How many are broken, damaged or discoloured?'**
  String get aiGuideGrainHow;

  /// No description provided for @aiGuideGrainA.
  ///
  /// In en, this message translates to:
  /// **'Fewer than 5'**
  String get aiGuideGrainA;

  /// No description provided for @aiGuideGrainB.
  ///
  /// In en, this message translates to:
  /// **'5 to 14'**
  String get aiGuideGrainB;

  /// No description provided for @aiGuideGrainC.
  ///
  /// In en, this message translates to:
  /// **'15 to 29'**
  String get aiGuideGrainC;

  /// No description provided for @aiGuideGrainNote.
  ///
  /// In en, this message translates to:
  /// **'30 or more is below our listing grades.'**
  String get aiGuideGrainNote;

  /// No description provided for @aiGuideMangoHow.
  ///
  /// In en, this message translates to:
  /// **'Look at several mangoes from the lot, not only the best ones.'**
  String get aiGuideMangoHow;

  /// No description provided for @aiGuideMangoA.
  ///
  /// In en, this message translates to:
  /// **'Clean skin with almost no marks'**
  String get aiGuideMangoA;

  /// No description provided for @aiGuideMangoB.
  ///
  /// In en, this message translates to:
  /// **'A few light marks, firm and sound'**
  String get aiGuideMangoB;

  /// No description provided for @aiGuideMangoC.
  ///
  /// In en, this message translates to:
  /// **'Clear spots or bruises, but not rotten'**
  String get aiGuideMangoC;

  /// No description provided for @aiGuideMangoNote.
  ///
  /// In en, this message translates to:
  /// **'Do not list rotten mangoes.'**
  String get aiGuideMangoNote;

  /// No description provided for @aiGuideOtherHow.
  ///
  /// In en, this message translates to:
  /// **'Check several pieces from the lot, not only the best ones.'**
  String get aiGuideOtherHow;

  /// No description provided for @aiGuideOtherA.
  ///
  /// In en, this message translates to:
  /// **'Clean and fresh, almost no damage'**
  String get aiGuideOtherA;

  /// No description provided for @aiGuideOtherB.
  ///
  /// In en, this message translates to:
  /// **'Small marks, a little uneven'**
  String get aiGuideOtherB;

  /// No description provided for @aiGuideOtherC.
  ///
  /// In en, this message translates to:
  /// **'Clear damage, but still usable'**
  String get aiGuideOtherC;

  /// No description provided for @aiGuideOtherNote.
  ///
  /// In en, this message translates to:
  /// **'Do not list rotten or spoiled produce.'**
  String get aiGuideOtherNote;

  /// No description provided for @aiGuideSource.
  ///
  /// In en, this message translates to:
  /// **'This is a Farm2Fork guide, not an official standard.'**
  String get aiGuideSource;

  /// No description provided for @aiGuideGrade.
  ///
  /// In en, this message translates to:
  /// **'Grade {grade}'**
  String aiGuideGrade(String grade);

  /// No description provided for @aiGuideChosen.
  ///
  /// In en, this message translates to:
  /// **'Listing grade set to {grade}.'**
  String aiGuideChosen(String grade);

  /// No description provided for @traceEventShipmentIssueReported.
  ///
  /// In en, this message translates to:
  /// **'Delivery problem reported'**
  String get traceEventShipmentIssueReported;

  /// No description provided for @traceEventShipmentReassigned.
  ///
  /// In en, this message translates to:
  /// **'New transporter assigned'**
  String get traceEventShipmentReassigned;

  /// No description provided for @traceEventShipmentResumed.
  ///
  /// In en, this message translates to:
  /// **'Delivery resumed'**
  String get traceEventShipmentResumed;

  /// No description provided for @traceEventShipmentReturned.
  ///
  /// In en, this message translates to:
  /// **'Returned to the farm'**
  String get traceEventShipmentReturned;

  /// No description provided for @traceRoleAdmin.
  ///
  /// In en, this message translates to:
  /// **'Farm2Fork team'**
  String get traceRoleAdmin;

  /// No description provided for @traceLedgerRecords.
  ///
  /// In en, this message translates to:
  /// **'{count} ledger records'**
  String traceLedgerRecords(int count);

  /// No description provided for @journeyReplay.
  ///
  /// In en, this message translates to:
  /// **'Play again'**
  String get journeyReplay;

  /// No description provided for @journeyUpdated.
  ///
  /// In en, this message translates to:
  /// **'Last update {date}'**
  String journeyUpdated(String date);

  /// No description provided for @journeyLanes.
  ///
  /// In en, this message translates to:
  /// **'Choose a delivery'**
  String get journeyLanes;

  /// No description provided for @journeyLaneWaiting.
  ///
  /// In en, this message translates to:
  /// **'Latest sale'**
  String get journeyLaneWaiting;

  /// No description provided for @journeyStopStartProduct.
  ///
  /// In en, this message translates to:
  /// **'Listed'**
  String get journeyStopStartProduct;

  /// No description provided for @journeyStopStartOrder.
  ///
  /// In en, this message translates to:
  /// **'Ordered'**
  String get journeyStopStartOrder;

  /// No description provided for @journeyStopPaidProduct.
  ///
  /// In en, this message translates to:
  /// **'Sold'**
  String get journeyStopPaidProduct;

  /// No description provided for @journeyStopPaidOrder.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get journeyStopPaidOrder;

  /// No description provided for @journeyStopPickedUp.
  ///
  /// In en, this message translates to:
  /// **'Picked up'**
  String get journeyStopPickedUp;

  /// No description provided for @journeyStopInTransit.
  ///
  /// In en, this message translates to:
  /// **'On the way'**
  String get journeyStopInTransit;

  /// No description provided for @journeyStopDelivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get journeyStopDelivered;

  /// No description provided for @journeyStateDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get journeyStateDone;

  /// No description provided for @journeyStateCurrent.
  ///
  /// In en, this message translates to:
  /// **'Next step'**
  String get journeyStateCurrent;

  /// No description provided for @journeyStateUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Not reached yet'**
  String get journeyStateUpcoming;

  /// No description provided for @journeyStateProblem.
  ///
  /// In en, this message translates to:
  /// **'On hold'**
  String get journeyStateProblem;

  /// No description provided for @journeyStateSkipped.
  ///
  /// In en, this message translates to:
  /// **'Did not happen'**
  String get journeyStateSkipped;

  /// No description provided for @journeyListed.
  ///
  /// In en, this message translates to:
  /// **'At the farm, ready for a buyer'**
  String get journeyListed;

  /// No description provided for @journeyListedDesc.
  ///
  /// In en, this message translates to:
  /// **'This produce is listed and hasn\'t been sold yet. Its delivery will appear here once someone buys it.'**
  String get journeyListedDesc;

  /// No description provided for @journeySoldOut.
  ///
  /// In en, this message translates to:
  /// **'Sold out'**
  String get journeySoldOut;

  /// No description provided for @journeySoldOutDesc.
  ///
  /// In en, this message translates to:
  /// **'The farmer has no stock left in this listing. No delivery has been recorded for it.'**
  String get journeySoldOutDesc;

  /// No description provided for @journeyUnlisted.
  ///
  /// In en, this message translates to:
  /// **'No longer for sale'**
  String get journeyUnlisted;

  /// No description provided for @journeyUnlistedDesc.
  ///
  /// In en, this message translates to:
  /// **'The farmer took this listing down before a delivery was recorded.'**
  String get journeyUnlistedDesc;

  /// No description provided for @journeyUnpaid.
  ///
  /// In en, this message translates to:
  /// **'Waiting for payment'**
  String get journeyUnpaid;

  /// No description provided for @journeyUnpaidDesc.
  ///
  /// In en, this message translates to:
  /// **'The order is placed. The journey starts once payment is confirmed.'**
  String get journeyUnpaidDesc;

  /// No description provided for @journeyPaymentFailed.
  ///
  /// In en, this message translates to:
  /// **'Payment did not go through'**
  String get journeyPaymentFailed;

  /// No description provided for @journeyPaymentFailedDesc.
  ///
  /// In en, this message translates to:
  /// **'The order is still open, but nothing leaves the farm until payment succeeds.'**
  String get journeyPaymentFailedDesc;

  /// No description provided for @journeyCancelled.
  ///
  /// In en, this message translates to:
  /// **'Order cancelled'**
  String get journeyCancelled;

  /// No description provided for @journeyCancelledDesc.
  ///
  /// In en, this message translates to:
  /// **'This order was cancelled, so nothing was sent.'**
  String get journeyCancelledDesc;

  /// No description provided for @journeyAwaitingTransporter.
  ///
  /// In en, this message translates to:
  /// **'Paid, waiting for a transporter'**
  String get journeyAwaitingTransporter;

  /// No description provided for @journeyAwaitingTransporterDesc.
  ///
  /// In en, this message translates to:
  /// **'The produce is still at the farm. The delivery is open for a nearby transporter to accept.'**
  String get journeyAwaitingTransporterDesc;

  /// No description provided for @journeyAssigned.
  ///
  /// In en, this message translates to:
  /// **'A transporter is heading to the farm'**
  String get journeyAssigned;

  /// No description provided for @journeyAssignedDesc.
  ///
  /// In en, this message translates to:
  /// **'The delivery has been accepted. Next, the produce is collected from the farm.'**
  String get journeyAssignedDesc;

  /// No description provided for @journeyReassigned.
  ///
  /// In en, this message translates to:
  /// **'A new transporter is heading to the farm'**
  String get journeyReassigned;

  /// No description provided for @journeyReassignedDesc.
  ///
  /// In en, this message translates to:
  /// **'The delivery was handed to another transporter before pickup. The produce is still at the farm.'**
  String get journeyReassignedDesc;

  /// No description provided for @journeyPickedUp.
  ///
  /// In en, this message translates to:
  /// **'Picked up from the farm'**
  String get journeyPickedUp;

  /// No description provided for @journeyPickedUpDesc.
  ///
  /// In en, this message translates to:
  /// **'The transporter has the produce and will set off for the buyer.'**
  String get journeyPickedUpDesc;

  /// No description provided for @journeyInTransit.
  ///
  /// In en, this message translates to:
  /// **'On the way to the buyer'**
  String get journeyInTransit;

  /// No description provided for @journeyInTransitDesc.
  ///
  /// In en, this message translates to:
  /// **'The produce has left the farm and is on the road.'**
  String get journeyInTransitDesc;

  /// No description provided for @journeyResumed.
  ///
  /// In en, this message translates to:
  /// **'Back on the way'**
  String get journeyResumed;

  /// No description provided for @journeyResumedDesc.
  ///
  /// In en, this message translates to:
  /// **'A delivery problem was sorted out and the transporter is carrying on.'**
  String get journeyResumedDesc;

  /// No description provided for @journeyDelivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered to the buyer'**
  String get journeyDelivered;

  /// No description provided for @journeyDeliveredDesc.
  ///
  /// In en, this message translates to:
  /// **'The journey from the farm to the buyer is complete.'**
  String get journeyDeliveredDesc;

  /// No description provided for @journeyProblem.
  ///
  /// In en, this message translates to:
  /// **'Delivery on hold'**
  String get journeyProblem;

  /// No description provided for @journeyProblemDesc.
  ///
  /// In en, this message translates to:
  /// **'The transporter reported a problem. The Farm2Fork team has to resolve it before the delivery can continue.'**
  String get journeyProblemDesc;

  /// No description provided for @journeyReturned.
  ///
  /// In en, this message translates to:
  /// **'Returned to the farm'**
  String get journeyReturned;

  /// No description provided for @journeyReturnedDesc.
  ///
  /// In en, this message translates to:
  /// **'The delivery could not be completed, so the produce went back to the farmer.'**
  String get journeyReturnedDesc;

  /// No description provided for @journeyRefunded.
  ///
  /// In en, this message translates to:
  /// **'Cancelled and refunded'**
  String get journeyRefunded;

  /// No description provided for @journeyRefundedDesc.
  ///
  /// In en, this message translates to:
  /// **'This order did not reach the buyer. The payment has been refunded.'**
  String get journeyRefundedDesc;

  /// No description provided for @journeyDetailsMissing.
  ///
  /// In en, this message translates to:
  /// **'Some delivery details couldn\'t be loaded, so this may be behind. Open the order again to check.'**
  String get journeyDetailsMissing;

  /// No description provided for @traceOriginUnverified.
  ///
  /// In en, this message translates to:
  /// **'Origin could not be verified on ledger'**
  String get traceOriginUnverified;

  /// No description provided for @traceOriginUnverifiedDesc.
  ///
  /// In en, this message translates to:
  /// **'The ledger doesn\'t hold a matching record for this listing. Treat its origin as unverified.'**
  String get traceOriginUnverifiedDesc;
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
      <String>['en', 'ur'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ur':
      return AppLocalizationsUr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
