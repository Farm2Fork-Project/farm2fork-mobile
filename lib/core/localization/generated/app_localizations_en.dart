// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Farm2Fork';

  @override
  String get selectLanguage => 'Select Language';

  @override
  String get english => 'English';

  @override
  String get urdu => 'Urdu';

  @override
  String get login => 'Login';

  @override
  String get logout => 'Logout';

  @override
  String get logoutConfirmTitle => 'Log out?';

  @override
  String get logoutConfirmMessage =>
      'You\'ll need to sign in again to access your account.';

  @override
  String get welcome => 'Welcome';

  @override
  String get marketplace => 'Marketplace';

  @override
  String get cart => 'Cart';

  @override
  String get orders => 'Orders';

  @override
  String get profile => 'Profile';

  @override
  String get settings => 'Settings';

  @override
  String get navHome => 'Home';

  @override
  String get navCart => 'Cart';

  @override
  String get navOrders => 'Orders';

  @override
  String get navProfile => 'Profile';

  @override
  String get navListings => 'Listings';

  @override
  String get navCreateListing => 'Create';

  @override
  String get navTrace => 'Trace';

  @override
  String get navShipments => 'History';

  @override
  String get navLoans => 'Loans';

  @override
  String get navFeed => 'Feed';

  @override
  String get errorOccurred => 'An error occurred. Please try again.';

  @override
  String get retry => 'Retry';

  @override
  String get noDataFound => 'No data found.';

  @override
  String get loading => 'Loading...';

  @override
  String get featureComingSoon => 'Coming soon';

  @override
  String get traceScannerTitle => 'Trace produce';

  @override
  String get traceScannerDescription =>
      'Enter a product ID or paste the link from a Farm2Fork QR code to see where the produce came from and each step recorded on the blockchain ledger.';

  @override
  String get paymentOptionsNote =>
      'Payments will support multiple options such as cash, JazzCash, and other gateways once the provider is finalized.';

  @override
  String get authWelcomeTitle => 'Farm2Fork Access';

  @override
  String get authWelcomeSubtitle =>
      'Choose the account role you want to preview. Real login will connect here after the backend auth module is ready.';

  @override
  String get chooseYourRole => 'Choose your role';

  @override
  String continueAsRole(String role) {
    return 'Continue as $role';
  }

  @override
  String get roleFarmer => 'Farmer';

  @override
  String get roleBuyer => 'Buyer';

  @override
  String get roleTransporter => 'Transporter';

  @override
  String get roleFinancialPartner => 'Financial Partner';

  @override
  String get roleAdmin => 'Admin';

  @override
  String get farmerRoleDescription =>
      'Manage produce listings, orders, and community updates.';

  @override
  String get buyerRoleDescription =>
      'Buy fresh produce, scan QR codes, and track your orders.';

  @override
  String get transporterRoleDescription =>
      'View shipment tasks and update delivery progress.';

  @override
  String get financialPartnerRoleDescription =>
      'Review loan requests and farmer finance activity.';

  @override
  String get adminRoleDescription =>
      'Monitor marketplace, orders, finance, and platform activity.';

  @override
  String signedInAsRole(String role) {
    return 'Signed in as $role';
  }

  @override
  String get listingsTitle => 'My Listings';

  @override
  String get listingsDescription =>
      'Review active produce listings, update stock, and manage farm inventory.';

  @override
  String get createListingTitle => 'Create Listing';

  @override
  String get createListingDescription =>
      'Add crop details, quantity, grade, price, and harvest information for buyers.';

  @override
  String get listingStepProduceDetails => 'Produce Details';

  @override
  String get listingStepPricingQuantity => 'Pricing & Quantity';

  @override
  String get produceName => 'Produce Name';

  @override
  String get produceNameHint => 'e.g., Organic Tomatoes';

  @override
  String get category => 'Category';

  @override
  String get descriptionHint =>
      'Describe freshness, farming practices, harvest date, etc.';

  @override
  String get priceWithCurrency => 'Price (PKR)';

  @override
  String get priceHint => 'e.g., 150';

  @override
  String get pleaseEnterValidPrice => 'Please enter a valid price';

  @override
  String get quantityHint => 'e.g., 250';

  @override
  String get pleaseEnterValidQuantity => 'Please enter a valid quantity';

  @override
  String get unit => 'Unit';

  @override
  String get feedTitle => 'Farm Feed';

  @override
  String get feedDescription =>
      'Share updates, ask questions, and follow trusted activity across the Farm2Fork network.';

  @override
  String feedCommentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Comments',
      one: '1 Comment',
    );
    return '$_temp0';
  }

  @override
  String get feedCommentsTitle => 'Comments';

  @override
  String get feedNoCommentsYet => 'No comments yet.';

  @override
  String get feedAddCommentHint => 'Add a comment...';

  @override
  String get shipmentsTitle => 'Shipments';

  @override
  String get shipmentsDescription =>
      'Track assigned pickups, delivery status, and QR-linked shipment movement.';

  @override
  String get availableDeliveries => 'Available deliveries';

  @override
  String get myDeliveries => 'My deliveries';

  @override
  String get deliveryRequest => 'Delivery request';

  @override
  String deliveryItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String get claimDelivery => 'Claim delivery';

  @override
  String get shipmentTracking => 'Shipment tracking';

  @override
  String get shipmentTimeline => 'Shipment timeline';

  @override
  String get shipmentAssigned => 'Assigned';

  @override
  String get shipmentPickedUp => 'Picked up';

  @override
  String get shipmentInTransit => 'In transit';

  @override
  String get shipmentDelivered => 'Delivered';

  @override
  String get shipmentFailed => 'Failed';

  @override
  String get trackDelivery => 'Track delivery';

  @override
  String shipmentNumber(String id) {
    return 'Shipment #$id';
  }

  @override
  String get pickupFarm => 'Pickup farm';

  @override
  String get deliveryDestination => 'Delivery destination';

  @override
  String get confirmPickup => 'Confirm crop pickup';

  @override
  String get startTransit => 'Depart — in transit';

  @override
  String get confirmDelivery => 'Confirm final delivery';

  @override
  String shipmentStatusUpdate(String status) {
    return 'Transporter updated status to $status.';
  }

  @override
  String get loansTitle => 'Loans';

  @override
  String get loansDescription =>
      'Review farmer finance requests, repayment status, and partner decisions.';

  @override
  String get changeLanguage => 'تبدیل کریں (Change Language)';

  @override
  String get allCategories => 'All';

  @override
  String get categoryVegetables => 'Vegetables';

  @override
  String get categoryFruits => 'Fruits';

  @override
  String get categoryGrains => 'Grains';

  @override
  String get categoryDairy => 'Dairy';

  @override
  String get searchHint => 'Search products, farms...';

  @override
  String get addToCart => 'Add to Cart';

  @override
  String get addedToCart => 'Added to cart';

  @override
  String get outOfStock => 'Out of Stock';

  @override
  String get productDetails => 'Product Details';

  @override
  String get farmerInfo => 'Farmer Info';

  @override
  String priceAmountWithUnit(String amount, String unit) {
    return 'Rs $amount / $unit';
  }

  @override
  String currencyAmount(String amount) {
    return 'Rs $amount';
  }

  @override
  String quantityAmountWithUnit(String amount, String unit) {
    return '$amount $unit';
  }

  @override
  String get unitKg => 'kg';

  @override
  String get unitTon => 'ton';

  @override
  String get unitDozen => 'dozen';

  @override
  String get unitPiece => 'piece';

  @override
  String get unitLitre => 'litre';

  @override
  String get quantity => 'Quantity';

  @override
  String get description => 'Description';

  @override
  String get qualityGrade => 'Quality Grade';

  @override
  String qualityGradeWithValue(String grade) {
    return 'Quality Grade: $grade';
  }

  @override
  String get gradeA => 'A';

  @override
  String get gradeB => 'B';

  @override
  String get gradeC => 'C';

  @override
  String get yourCart => 'Your Cart';

  @override
  String get cartEmpty => 'Your cart is empty';

  @override
  String get cartEmptySubtitle =>
      'Browse the marketplace and add fresh produce.';

  @override
  String get shopNow => 'Shop Now';

  @override
  String get clearCart => 'Clear cart';

  @override
  String get clearCartConfirmTitle => 'Clear cart?';

  @override
  String get clearCartConfirmMessage =>
      'This removes every item from your cart. This can\'t be undone.';

  @override
  String get cancel => 'Cancel';

  @override
  String get subtotal => 'Subtotal';

  @override
  String platformFeeWithPercent(String percent) {
    return 'Platform Fee ($percent%)';
  }

  @override
  String get grandTotal => 'Grand Total';

  @override
  String get checkout => 'Checkout';

  @override
  String checkoutForFarmer(String farmerName) {
    return 'Checkout for $farmerName';
  }

  @override
  String get checkoutTitle => 'Checkout';

  @override
  String get ordersTabActive => 'Active';

  @override
  String get ordersTabCompleted => 'Completed';

  @override
  String get orderStatusPending => 'Pending';

  @override
  String get orderStatusPaid => 'Paid';

  @override
  String get orderStatusProcessing => 'Processing';

  @override
  String get orderStatusShipped => 'Shipped';

  @override
  String get orderStatusDelivered => 'Delivered';

  @override
  String get orderStatusCancelled => 'Cancelled';

  @override
  String orderNumber(String id) {
    return 'Order #$id';
  }

  @override
  String get shippingAddress => 'Shipping Address';

  @override
  String get streetAddress => 'Street Address';

  @override
  String get city => 'City';

  @override
  String get province => 'Province';

  @override
  String get zipCode => 'Postal Code';

  @override
  String get orderSummary => 'Order Summary';

  @override
  String orderForFarmer(String farmerName) {
    return 'Order for $farmerName';
  }

  @override
  String get separateOrdersNote =>
      'Items from different farmers are placed as separate orders.';

  @override
  String placeOrderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Place $count Orders',
      one: 'Place 1 Order',
    );
    return '$_temp0';
  }

  @override
  String ordersPlacedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count orders placed successfully',
      one: '1 order placed successfully',
    );
    return '$_temp0';
  }

  @override
  String get orderPlacementFailed =>
      'Could not place your order. Please try again.';

  @override
  String get paymentTitle => 'Payment';

  @override
  String get paymentPending => 'Payment pending';

  @override
  String get paymentPendingDescription =>
      'Your payment was created and is waiting for confirmation. This screen doesn\'t update automatically — check back or refresh to see the latest status.';

  @override
  String get checkPaymentStatus => 'Check payment status';

  @override
  String paymentOrdersReadyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count orders are ready for payment',
      one: '1 order is ready for payment',
    );
    return '$_temp0';
  }

  @override
  String get completeTestPayment => 'Complete test payment';

  @override
  String get paymentComplete => 'Payment complete';

  @override
  String paymentCompletedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count order payments completed',
      one: '1 order payment completed',
    );
    return '$_temp0';
  }

  @override
  String get paymentFailed => 'Payment could not be completed';

  @override
  String paymentFailedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count order payments failed',
      one: '1 order payment failed',
    );
    return '$_temp0';
  }

  @override
  String get viewOrders => 'View orders';

  @override
  String get fieldRequired => 'This field is required';

  @override
  String get removeItem => 'Remove';

  @override
  String get itemRemoved => 'Item removed';

  @override
  String get deleteListingConfirmTitle => 'Delete listing?';

  @override
  String get deleteListingConfirmMessage =>
      'This removes the product from the marketplace. Your listing and history are kept. You can show it again.';

  @override
  String get rating => 'Rating';

  @override
  String get soldBy => 'Sold by';

  @override
  String get location => 'Location';

  @override
  String totalSales(int count) {
    return '$count sales';
  }

  @override
  String get productStatusActive => 'Available';

  @override
  String get productStatusInactive => 'Inactive';

  @override
  String get productStatusSoldOut => 'Sold out';

  @override
  String get signUp => 'Sign Up';

  @override
  String get createAccount => 'Create Account';

  @override
  String get continueAsGuest => 'Continue as guest';

  @override
  String get dontHaveAccount => 'Don\'t have an account?';

  @override
  String get alreadyHaveAccount => 'Already have an account?';

  @override
  String get emailOrPhone => 'Email / Phone';

  @override
  String get password => 'Password';

  @override
  String get confirmPassword => 'Confirm Password';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get invalidCredentials =>
      'Incorrect email or password. Please try again.';

  @override
  String get enterEmailFirst => 'Enter your email address first.';

  @override
  String get passwordResetSentNote =>
      'If an account exists, we\'ve sent a password-reset email.';

  @override
  String get verifyYourEmailTitle => 'Verify your email';

  @override
  String get verifyYourEmailBodyGeneric =>
      'Open the verification link we sent to your email, then return here.';

  @override
  String verifyYourEmailBody(String email) {
    return 'Open the verification link we sent to $email, then return here.';
  }

  @override
  String get verificationResentNote =>
      'A new verification email has been sent.';

  @override
  String get verificationStillPendingNote =>
      'Your email is not verified yet. Check your inbox, then try again.';

  @override
  String get iHaveVerifiedMyEmail => 'I have verified my email';

  @override
  String get resendVerificationEmail => 'Resend verification email';

  @override
  String get continueWithGoogle => 'Continue with Google';

  @override
  String get signUpWithEmail => 'Sign up with email';

  @override
  String get onboardingCompleteProfile => 'Complete your profile';

  @override
  String get onboardingProfileSubtitle =>
      'Tell us a bit about you to finish setting up.';

  @override
  String get email => 'Email';

  @override
  String get fieldCnic => 'CNIC';

  @override
  String get businessName => 'Business Name';

  @override
  String get businessType => 'Business Type';

  @override
  String get selectBusinessType => 'Select business type';

  @override
  String get businessTypeIndividual => 'Individual';

  @override
  String get businessTypeRetailer => 'Retailer';

  @override
  String get businessTypeRestaurant => 'Restaurant';

  @override
  String get businessTypeWholesaler => 'Wholesaler';

  @override
  String get vehicleNumber => 'Vehicle Number';

  @override
  String get selectVehicleType => 'Select vehicle type';

  @override
  String get vehicleTypeBike => 'Bike';

  @override
  String get vehicleTypeRickshaw => 'Rickshaw';

  @override
  String get vehicleTypeVan => 'Van';

  @override
  String get vehicleTypeTruck => 'Truck';

  @override
  String get cropTypesHint => 'e.g. wheat, rice, mango';

  @override
  String get serviceAreasHint => 'e.g. Lahore, Faisalabad';

  @override
  String get validationRequired => 'This field is required';

  @override
  String get validationCnicInvalid =>
      'Enter a valid CNIC (e.g. 35202-1234567-1)';

  @override
  String get validationEmailInvalid => 'Enter a valid email';

  @override
  String get validationPasswordShort =>
      'Password must be at least 8 characters';

  @override
  String get authErrorEmailInUse =>
      'This email already has an account. Try signing in.';

  @override
  String get authErrorWeakPassword => 'Choose a stronger password.';

  @override
  String get authErrorNetwork =>
      'No internet connection. Check your network and try again.';

  @override
  String get authErrorTooManyRequests =>
      'Too many attempts. Please try again later.';

  @override
  String get authErrorGeneric => 'Something went wrong. Please try again.';

  @override
  String get signUpSuccess => 'Account created! You are now logged in.';

  @override
  String get sessionExpiredMessage =>
      'Your session has expired. Please login again.';

  @override
  String get loginRequired => 'Login Required';

  @override
  String get loginToAddToCart =>
      'Login or create an account to add products to your cart.';

  @override
  String get loginToCheckout => 'Login or create an account to checkout.';

  @override
  String get loginToViewOrders =>
      'Login or create an account to view your orders.';

  @override
  String get loginToViewProfile =>
      'Login or create an account to manage your profile.';

  @override
  String get authRequiredDismiss => 'Continue browsing';

  @override
  String get authOr => 'or';

  @override
  String get signUpSelectRole => 'I want to...';

  @override
  String get signUpName => 'Full Name';

  @override
  String get signUpPhone => 'Phone Number';

  @override
  String get personalInfo => 'Personal Information';

  @override
  String get farmInfo => 'Farm Information';

  @override
  String get farmName => 'Farm Name';

  @override
  String get farmLocation => 'Farm Location';

  @override
  String get farmSize => 'Farm Size (acres)';

  @override
  String get cropTypes => 'Crop Types';

  @override
  String get certifications => 'Certifications (optional)';

  @override
  String get vehicleInfo => 'Vehicle Information';

  @override
  String get vehicleType => 'Vehicle Type';

  @override
  String get vehicleLicense => 'Vehicle License Number';

  @override
  String get serviceArea => 'Service Area';

  @override
  String get cnic => 'CNIC (optional)';

  @override
  String get availabilityStatus => 'Availability';

  @override
  String stepNofM(int n, int m) {
    return 'Step $n of $m';
  }

  @override
  String get next => 'Next';

  @override
  String get back => 'Back';

  @override
  String get welcomeToFarm2Fork => 'Welcome to Farm2Fork';

  @override
  String get guestWelcomeSubtitle =>
      'Login or create an account to access your orders, cart, and full profile.';

  @override
  String get devTestAccounts => 'Dev test accounts';

  @override
  String get notificationSettings => 'Notification Settings';

  @override
  String get languageDisplay => 'Language & Display';

  @override
  String get fontSize => 'Font Size';

  @override
  String get contactUs => 'Contact Us';

  @override
  String get faqs => 'FAQs';

  @override
  String get aboutUs => 'About Us';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get termsConditions => 'Terms & Conditions';

  @override
  String get appSettings => 'App Settings';

  @override
  String get helpInformation => 'Help & Information';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsSubtitle => 'Choose how you want to be notified';

  @override
  String get notificationsNotYetConnectedNote =>
      'Push notifications for orders, deliveries and loans are on for this device. These per-topic switches only apply for this session for now; to stop all notifications, turn them off in your phone\'s settings.';

  @override
  String get orderUpdates => 'Order Updates';

  @override
  String get orderUpdatesDesc => 'Get notified when order status changes';

  @override
  String get shipmentUpdates => 'Shipment Alerts';

  @override
  String get shipmentUpdatesDesc => 'Track active shipments in real-time';

  @override
  String get communityAlerts => 'Community Updates';

  @override
  String get communityAlertsDesc => 'Get alerts on new posts and comments';

  @override
  String get marketingAlerts => 'Promotional Messages';

  @override
  String get marketingAlertsDesc =>
      'Stay updated on discounts and marketplace campaigns';

  @override
  String get languageDisplayTitle => 'Language & Display';

  @override
  String get fontSizeSmall => 'Small';

  @override
  String get fontSizeMedium => 'Medium';

  @override
  String get fontSizeLarge => 'Large';

  @override
  String get fontSizeXLarge => 'Extra Large';

  @override
  String get textScalePreview => 'Font Size Preview Text';

  @override
  String get textScalePreviewDesc =>
      'This is a sample sentence to see how font scaling affects readability across the application.';

  @override
  String get contactUsTitle => 'Contact Us';

  @override
  String get contactUsSubtitle => 'Get in touch with support team';

  @override
  String get contactSubject => 'Subject';

  @override
  String get contactSubjectGeneral => 'General Inquiry';

  @override
  String get contactSubjectListing => 'Listing Assistance';

  @override
  String get contactSubjectPayment => 'Payment Issue';

  @override
  String get contactSubjectTransport => 'Transportation Support';

  @override
  String get contactMessage => 'Message';

  @override
  String get contactMessageHint => 'Describe your request in detail...';

  @override
  String get contactSubmit => 'Submit Inquiry';

  @override
  String get contactEmail => 'Support Email';

  @override
  String get contactPhone => 'Toll-Free Helpline';

  @override
  String get contactAddress => 'Headquarters Address';

  @override
  String get contactMessageSuccess =>
      'Message noted. Our support inbox isn\'t connected yet, so please also email support@farm2fork.pk for a reply.';

  @override
  String get pleaseEnterMessage => 'Please enter your message';

  @override
  String get faqsTitle => 'Frequently Asked Questions';

  @override
  String get faqCategoryGeneral => 'General';

  @override
  String get faqCategoryMarketplace => 'Marketplace';

  @override
  String get faqCategorySecurity => 'Security';

  @override
  String get faqCategoryTransport => 'Delivery';

  @override
  String get faqQ1 => 'How does Farm2Fork work?';

  @override
  String get faqA1 =>
      'Farm2Fork connects farmers directly with buyers and transporters. Farmers list crops, buyers purchase them, and transporters deliver them, eliminating middlemen.';

  @override
  String get faqQ2 => 'Is my payment secure?';

  @override
  String get faqA2 =>
      'Yes. Farm2Fork uses verified payment escrow models (JazzCash, Bank transfers) where funds are safely released only upon successful cargo delivery.';

  @override
  String get faqQ3 => 'What is the platform fee?';

  @override
  String get faqA3 =>
      'The platform charges a small fee (up to 5%) on successful transactions to cover payment gateway costs, system maintenance, and support.';

  @override
  String get faqQ4 => 'How do transporters register?';

  @override
  String get faqA4 =>
      'Transporters can sign up in the app by selecting the Transporter role and entering their vehicle details, area of service, and license information.';

  @override
  String get aboutUsTitle => 'About Us';

  @override
  String get aboutUsContent =>
      'Farm2Fork is an agri-tech initiative built to empower local farmers, bypass predatory middlemen, and guarantee fresh produce for buyers. By securing transactions through transparent blockchain-grade ledger records, we build direct, trustworthy, and efficient supply networks.';

  @override
  String get privacyPolicyTitle => 'Privacy Policy';

  @override
  String get privacyPolicyContent =>
      'At Farm2Fork, we value your privacy. We collect profile details (name, email, phone number) and location data to facilitate transactions, listing maps, and shipment tracking. Transaction details are securely recorded to audit delivery steps, and we never sell user data to third parties. The Android app shows ads from Google AdMob, which may use your device\'s advertising ID and ad activity to choose and measure ads. We use Google Analytics to understand how the website and apps are used. It receives your account ID, your activity, order and loan amounts, and delivery city, but not your name, email, phone number or CNIC.';

  @override
  String get termsConditionsTitle => 'Terms & Conditions';

  @override
  String get termsConditionsContent =>
      'By using the Farm2Fork application, you agree to fulfill order commitments. Farmers must guarantee correct quality grades, buyers must settle balances upon checkout, and transporters must complete delivery routes securely. Platform fee calculations are fixed by system rules and are non-refundable.';

  @override
  String get traceInputLabel => 'Product ID or QR link';

  @override
  String get traceInputHint => '6a2fe77bb77795516febc287';

  @override
  String get traceInvalidInput =>
      'That isn\'t a Farm2Fork product ID or QR link. Product IDs are 24 characters long.';

  @override
  String get traceSearchButton => 'Trace product';

  @override
  String get traceCameraComingSoon =>
      'Camera scanning is coming soon. For now, paste the product ID or the link printed with the QR code.';

  @override
  String get traceLoading => 'Loading journey…';

  @override
  String get traceLoadFailed =>
      'Couldn\'t load the journey. Check your connection and try again.';

  @override
  String get traceNotFoundTitle => 'No product found for this code';

  @override
  String get traceNotFoundDesc =>
      'Check the ID or scan the QR code again. Only Farm2Fork listings have a traceable journey.';

  @override
  String get traceSearchAnother => 'Trace another product';

  @override
  String get traceOriginVerified => 'Origin verified on ledger';

  @override
  String get traceOriginVerifiedDesc =>
      'The farmer\'s listing is committed to the Hyperledger Fabric ledger and can\'t be altered.';

  @override
  String get traceOriginPending => 'Origin awaiting ledger confirmation';

  @override
  String get traceOriginPendingDesc =>
      'The listing is recorded and queued for the ledger. It will show as verified once the commit is confirmed.';

  @override
  String get traceOriginMissing => 'No ledger record for this listing';

  @override
  String get traceOriginMissingDesc =>
      'This listing was created before ledger recording was enabled, so its origin can\'t be verified on-chain.';

  @override
  String get traceSourceFarm => 'Source farm';

  @override
  String get traceFarmUnknown => 'Farm details not provided';

  @override
  String get traceQualityGrade => 'Quality grade';

  @override
  String traceGradeValue(String grade) {
    return 'Grade $grade';
  }

  @override
  String get traceGradeNone => 'Not graded';

  @override
  String get traceListedOn => 'Listed on';

  @override
  String get traceProductId => 'Product ID';

  @override
  String get traceStatusActive => 'Available on the marketplace';

  @override
  String get traceStatusSoldOut => 'Sold out';

  @override
  String get traceStatusInactive => 'No longer listed';

  @override
  String get traceJourneyTitle => 'Supply chain journey';

  @override
  String traceLedgerProgress(int confirmed, int total) {
    return '$confirmed of $total recorded on ledger';
  }

  @override
  String get traceJourneyEmpty =>
      'Only the listing so far. Sales and deliveries will appear here as they happen.';

  @override
  String get traceEventListed => 'Listed on marketplace';

  @override
  String get traceEventPaymentConfirmed => 'Payment confirmed';

  @override
  String get traceEventShipmentAssigned => 'Transporter assigned';

  @override
  String get traceEventShipmentPickedUp => 'Picked up from farm';

  @override
  String get traceEventShipmentInTransit => 'In transit';

  @override
  String get traceEventShipmentDelivered => 'Delivered';

  @override
  String get traceEventShipmentFailed => 'Delivery failed';

  @override
  String get traceRoleFarmer => 'Farmer';

  @override
  String get traceRoleBuyer => 'Buyer';

  @override
  String get traceRoleTransporter => 'Transporter';

  @override
  String traceReferenceSale(String reference) {
    return 'Sale #$reference';
  }

  @override
  String traceReferenceDelivery(String reference) {
    return 'Delivery #$reference';
  }

  @override
  String get traceLedgerConfirmed => 'Recorded on ledger';

  @override
  String get traceLedgerPending => 'Awaiting ledger confirmation';

  @override
  String get traceLedgerFailed => 'Ledger recording failed';

  @override
  String traceLedgerBlock(int block) {
    return 'Block $block';
  }

  @override
  String get productViewJourney => 'View product journey';

  @override
  String get listingViewJourney => 'View journey';

  @override
  String get listingHide => 'Hide from marketplace';

  @override
  String get listingShow => 'Show on marketplace';

  @override
  String get listingDelete => 'Delete listing';

  @override
  String get listingPublished => 'Listing published';

  @override
  String get listingPublishFailed =>
      'Couldn\'t publish the listing. Your details are kept - check your connection and try again.';

  @override
  String get timeAm => 'AM';

  @override
  String get timePm => 'PM';

  @override
  String get aiPriceTitle => 'Fair price suggestion';

  @override
  String get aiSuggestPrice => 'Suggest a price';

  @override
  String aiPriceRange(String min, String max, String unit) {
    return 'Rs $min – $max per $unit';
  }

  @override
  String get aiPriceRuleBased =>
      'Rule-based estimate from reference ranges, season and grade — not live market data.';

  @override
  String aiUsePrice(String price) {
    return 'Use Rs $price';
  }

  @override
  String get aiPriceNoRule =>
      'No official wholesale observation covers this crop or unit. Enter your price manually.';

  @override
  String get aiQualityTitle => 'Photo quality check';

  @override
  String get aiPreviewModel =>
      'Preview model: the grading model isn\'t trained yet, so its grades are not reliable.';

  @override
  String get aiCropLabel => 'Crop in the photo';

  @override
  String get aiNeedCrop => 'Select the crop in the photo.';

  @override
  String get aiTakePhoto => 'Take a photo';

  @override
  String get aiChoosePhoto => 'Choose from gallery';

  @override
  String aiGradeResult(String grade, int confidence) {
    return 'Grade $grade · $confidence% confidence';
  }

  @override
  String get aiPreviewResult =>
      'Preview only — don\'t rely on this grade until the model is trained.';

  @override
  String get aiCropNotTrained =>
      'The model has no training data for this crop yet.';

  @override
  String aiUseGrade(String grade) {
    return 'Use grade $grade';
  }

  @override
  String get aiGradeD =>
      'Below listing grades (D). Consider selling for processing.';

  @override
  String get aiUnavailable =>
      'The AI service isn\'t reachable right now. You can still publish your listing.';

  @override
  String get aiTooManyRequests =>
      'Too many requests. Please wait a minute and try again.';

  @override
  String get aiInvalidPhoto =>
      'That photo couldn\'t be used. Try a clear JPEG or PNG under 8 MB.';

  @override
  String get aiFailed => 'Something went wrong. Please try again.';

  @override
  String get cropWheat => 'Wheat';

  @override
  String get cropRice => 'Rice';

  @override
  String get cropMango => 'Mango';

  @override
  String get cropMaize => 'Maize';

  @override
  String get cropCotton => 'Cotton';

  @override
  String get cropSugarcane => 'Sugarcane';

  @override
  String get ledgerConfirmed => 'On ledger';

  @override
  String get ledgerPending => 'Ledger pending';

  @override
  String get ledgerFailed => 'Ledger failed';

  @override
  String get ledgerMissing => 'No ledger record';

  @override
  String get farmStreet => 'Street / village';

  @override
  String get farmStreetHint => 'e.g. Chak 5, Canal Road';

  @override
  String get farmCity => 'City / district';

  @override
  String get farmProvince => 'Province';

  @override
  String get farmProvinceHint => 'Select province';

  @override
  String get provincePunjab => 'Punjab';

  @override
  String get provinceSindh => 'Sindh';

  @override
  String get provinceKpk => 'Khyber Pakhtunkhwa';

  @override
  String get provinceBalochistan => 'Balochistan';

  @override
  String get provinceGilgitBaltistan => 'Gilgit-Baltistan';

  @override
  String get provinceAjk => 'Azad Jammu and Kashmir';

  @override
  String get provinceIslamabad => 'Islamabad Capital Territory';

  @override
  String get farmLocationPromptTitle => 'Add your farm\'s pickup location';

  @override
  String get farmLocationPromptBody =>
      'Transporters can\'t see or collect your orders until your farm\'s street, city and province are saved.';

  @override
  String get farmLocationSave => 'Save location';

  @override
  String get farmLocationSaveFailed =>
      'Couldn\'t save the location. Check your connection and try again.';

  @override
  String get pickFarmLocationTitle => 'Pin your farm';

  @override
  String get pickFarmLocationHint =>
      'Move the map so the pin sits on your farm gate. Transporters will navigate to this exact spot.';

  @override
  String get pickDropoffTitle => 'Pin the drop-off';

  @override
  String get pickDropoffHint =>
      'Move the map so the pin sits where the order should be delivered. The delivery fee is based on this spot.';

  @override
  String get useMyLocation => 'Use my current location';

  @override
  String get confirmLocation => 'Confirm this spot';

  @override
  String get locationOutsidePakistan =>
      'Please choose a location inside Pakistan.';

  @override
  String get locationServiceDisabled =>
      'Location is turned off on this phone. Turn it on, or drag the map to place the pin.';

  @override
  String get locationPermissionDenied =>
      'Farm2Fork needs location permission to find you. You can also drag the map to place the pin.';

  @override
  String get locationPermissionDeniedForever =>
      'Location permission is blocked. Allow it in Settings. You can also drag the map to place the pin.';

  @override
  String get locationUnavailable =>
      'Couldn\'t get your location. Move to open sky and try again. You can also drag the map to place the pin.';

  @override
  String get openSettings => 'Settings';

  @override
  String get pinFarmOnMap => 'Pin farm on map';

  @override
  String get pinDropoffOnMap => 'Pin drop-off on map';

  @override
  String get pinSet => 'Location pinned';

  @override
  String get pinOpenMap => 'Open map';

  @override
  String get pinChange => 'Change';

  @override
  String get pinRequired => 'Pin the location on the map';

  @override
  String get deliveryFeePinFirst => 'Pin the drop-off to see the delivery fee.';

  @override
  String get deliveryFeeCalculating => 'Calculating delivery fee…';

  @override
  String get deliveryFeeUnavailable =>
      'Delivery can\'t be priced for this farm yet, so it can\'t be ordered right now.';

  @override
  String deliveryFeeWithDistance(String km) {
    return 'Delivery ($km km)';
  }

  @override
  String get navDeliveries => 'Deliveries';

  @override
  String get deliveriesTitle => 'Deliveries';

  @override
  String get deliveryHistoryTitle => 'Delivery history';

  @override
  String get noDeliveriesYet =>
      'No deliveries yet. Accepted deliveries will appear here.';

  @override
  String get youAreOnline => 'You\'re online';

  @override
  String get youAreOffline => 'You\'re offline';

  @override
  String onlineSubtitle(String km) {
    return 'You\'ll be offered paid orders from farms within $km km. Keep the app open so your location stays current.';
  }

  @override
  String get offlineSubtitle =>
      'Go online to receive delivery offers near you.';

  @override
  String get locationStaleWarning =>
      'Your location is out of date, so you may miss offers. Open the app to refresh it.';

  @override
  String get offlineHint =>
      'You\'re offline. Turn on the switch above to start receiving deliveries.';

  @override
  String noOffersNearby(String km) {
    return 'No deliveries within $km km right now. We\'ll notify you when one comes up.';
  }

  @override
  String get offersNearYou => 'Deliveries near you';

  @override
  String offerRoute(String farm, String from, String to) {
    return '$farm ($from) → $to';
  }

  @override
  String offerDistances(String toPickup, String trip) {
    return '$toPickup km to pickup · $trip km trip';
  }

  @override
  String get viewOnMap => 'Map';

  @override
  String get acceptDelivery => 'Accept';

  @override
  String get declineDelivery => 'Decline';

  @override
  String get offerNoLongerAvailable =>
      'This delivery is no longer available — someone else may have accepted it, or you\'re out of range.';

  @override
  String get dispatchActionFailed =>
      'That didn\'t work. Check your connection and try again.';

  @override
  String get dropoffApproximateNote =>
      'The drop-off is shown approximately (within about 1 km). You\'ll see the exact address after accepting.';

  @override
  String get activeDeliveryTitle => 'Your current delivery';

  @override
  String youEarn(String amount) {
    return 'You earn $amount';
  }

  @override
  String get navigateToPickup => 'Navigate to pickup';

  @override
  String get navigateToDropoff => 'Navigate to drop-off';

  @override
  String get markAllRead => 'Mark all read';

  @override
  String get noNotificationsYet => 'No notifications yet.';

  @override
  String get myAccount => 'My account';

  @override
  String get newPost => 'New post';

  @override
  String get communityEmpty => 'No posts yet. Start the conversation!';

  @override
  String get communityActionFailed => 'That didn\'t work. Please try again.';

  @override
  String get communityRoleFarmer => 'Farmer';

  @override
  String get communityRoleBuyer => 'Buyer';

  @override
  String get communityRoleTeam => 'Farm2Fork team';

  @override
  String get postTitleLabel => 'Title';

  @override
  String get postContentLabel => 'What would you like to share?';

  @override
  String get postTagsLabel => 'Tags (optional)';

  @override
  String get postTagsHint => 'e.g. wheat, sowing';

  @override
  String postTooManyTags(int max) {
    return 'Use at most $max tags';
  }

  @override
  String postPhotosLabel(int max) {
    return 'Photos (up to $max)';
  }

  @override
  String get takePhoto => 'Camera';

  @override
  String get chooseFromGallery => 'Gallery';

  @override
  String get publishPost => 'Publish';

  @override
  String get remove => 'Remove';

  @override
  String get removePostConfirm => 'Remove this post for everyone?';

  @override
  String get removeCommentConfirm => 'Remove this comment?';

  @override
  String get send => 'Send';

  @override
  String get loanStatusPending => 'Submitted';

  @override
  String get loanStatusUnderReview => 'Under review';

  @override
  String get loanStatusApproved => 'Approved';

  @override
  String get loanStatusRejected => 'Not approved';

  @override
  String get loanStatusRepaid => 'Repaid';

  @override
  String get loansFarmerIntroTitle => 'Microfinance for your farm';

  @override
  String get loansFarmerIntroBody =>
      'Apply for seeds, fertiliser or equipment. A financial partner reviews your farm and Farm2Fork sales history, then approves a monthly repayment plan or explains why not.';

  @override
  String get loanApply => 'Apply for a loan';

  @override
  String get loanOneAtATime =>
      'You can have one application in progress or being repaid at a time.';

  @override
  String get loansNone => 'No applications yet.';

  @override
  String loanTermsSummary(int months, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months months',
      one: '1 month',
    );
    return '$_temp0 · applied $date';
  }

  @override
  String loanReviewerNote(String note) {
    return 'Reviewer: $note';
  }

  @override
  String loanRepaidProgress(String paid, String total) {
    return 'Repaid $paid of $total';
  }

  @override
  String loanInstalment(int n, String amount) {
    return 'Instalment $n: $amount';
  }

  @override
  String loanDueOn(String date) {
    return 'Due $date';
  }

  @override
  String loanPaidOn(String date) {
    return 'Paid $date';
  }

  @override
  String get loanMarkPaid => 'Mark paid';

  @override
  String get loanAmountLabel => 'Amount (Rs)';

  @override
  String loanAmountRange(String min, String max) {
    return 'Between Rs $min and Rs $max';
  }

  @override
  String get loanDurationLabel => 'Repay over';

  @override
  String loanMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months months',
      one: '1 month',
    );
    return '$_temp0';
  }

  @override
  String get loanPurposeLabel => 'What is the loan for?';

  @override
  String get loanPurposeHint =>
      'e.g. seeds and fertiliser for the wheat season';

  @override
  String get loanDocumentsLabel => 'Documents';

  @override
  String get loanDocumentsHint =>
      'Photos of your CNIC and land papers speed up the review. Only reviewers can see them.';

  @override
  String get loanSubmit => 'Submit application';

  @override
  String get loanSubmitted =>
      'Application submitted. We\'ll notify you when it\'s reviewed.';

  @override
  String get loanSubmitFailed =>
      'Couldn\'t submit. Check the amount and your connection, then try again.';

  @override
  String get loanFilterAll => 'All';

  @override
  String get loanQueueEmpty => 'No applications here.';

  @override
  String get loanReviewTitle => 'Loan application';

  @override
  String loanLandSize(String acres) {
    return 'Land: $acres acres';
  }

  @override
  String loanCrops(String crops) {
    return 'Crops: $crops';
  }

  @override
  String loanSalesHistory(int count, String revenue) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count delivered orders · $revenue',
      one: '1 delivered order · $revenue',
      zero: 'No delivered orders yet',
    );
    return '$_temp0';
  }

  @override
  String loanDocumentN(int n) {
    return 'Document $n';
  }

  @override
  String get loanDocumentsExpire =>
      'Links expire after about 10 minutes; reopen the application for new ones.';

  @override
  String get loanStartReview => 'Start review';

  @override
  String get loanApprove => 'Approve';

  @override
  String get loanReject => 'Reject';

  @override
  String get loanRejectTitle => 'Reason for rejection';

  @override
  String get loanRejectHint => 'The farmer will see this';

  @override
  String get loanActionFailed => 'That didn\'t work. Refresh and try again.';

  @override
  String get traceScannerSimulateScan => 'Simulate Scan (Scan Tomatoes)';

  @override
  String get traceScannerDemoProductName => 'Organic Tomatoes';

  @override
  String get traceScannerVerifiedLedger => 'Verified Blockchain Trace Ledger';

  @override
  String get continueSafepay => 'Continue with Safepay';

  @override
  String get paymentServerStatus =>
      'Payment status is confirmed by the server. Return here after checkout and refresh if confirmation is still pending.';

  @override
  String get paymentCheckoutClosed =>
      'Checkout was closed. Your saved order is still available to pay.';

  @override
  String get paymentActionFailed =>
      'Could not open or refresh checkout. Your order is saved. Try again or view your orders.';

  @override
  String paymentOrderNumber(int number) {
    return 'Order $number';
  }

  @override
  String get deliveryLatitude => 'Delivery latitude';

  @override
  String get deliveryLongitude => 'Delivery longitude';

  @override
  String get locationInvalid => 'Enter valid coordinates inside Pakistan.';

  @override
  String get getDeliveryQuote => 'Get delivery quote';

  @override
  String get deliveryQuoteRequired =>
      'Review a delivery quote before placing your order.';

  @override
  String get deliveryQuoteFailed =>
      'Could not price delivery. Check your location and ask the farmer to complete their pickup location, then retry.';

  @override
  String get deliveryFee => 'Delivery fee';

  @override
  String deliveryDistance(String distance) {
    return 'Estimated delivery distance: $distance km';
  }

  @override
  String get farmPickupLocation => 'Farm pickup location';

  @override
  String get farmPickupHelp =>
      'Save your farm address and map pin so buyers can price delivery and transporters can collect orders.';

  @override
  String get farmPickupSave => 'Save pickup location';

  @override
  String get farmPickupSaved => 'Pickup location saved.';

  @override
  String get farmPickupFailed =>
      'Could not load or save your farm location. Check the details and retry.';

  @override
  String get farmPickupAfterSignup =>
      'After creating your account, open Listings to save your farm pickup address and map coordinates.';

  @override
  String get dispatchTitle => 'Delivery availability';

  @override
  String get dispatchLoading => 'Loading availability…';

  @override
  String get dispatchOnline => 'Online';

  @override
  String get dispatchOffline => 'Offline';

  @override
  String get dispatchFresh => 'Current location is ready for nearby offers.';

  @override
  String get dispatchStale =>
      'Share your current location to receive and accept offers.';

  @override
  String get dispatchRadius => 'Pickup radius';

  @override
  String get dispatchActive =>
      'Finish your active delivery before accepting another.';

  @override
  String get dispatchUpdated => 'Location last shared';

  @override
  String get dispatchHelp =>
      'Copy your current coordinates from your map app. Update them when you move or when your location expires.';

  @override
  String get dispatchLatitude => 'Current latitude';

  @override
  String get dispatchLongitude => 'Current longitude';

  @override
  String get dispatchGoOnline => 'Go online';

  @override
  String get dispatchGoOffline => 'Go offline';

  @override
  String get dispatchUpdateLocation => 'Share current location';

  @override
  String get dispatchRefresh => 'Refresh status and offers';

  @override
  String get dispatchError =>
      'Could not update availability. Check your connection and retry.';

  @override
  String get dispatchDecline => 'Decline offer';

  @override
  String get dispatchEarning => 'Delivery earning';

  @override
  String get dispatchPickupDistance => 'Distance to farm';

  @override
  String get dispatchDeliveryDistance => 'Estimated delivery distance';

  @override
  String get pushDescription =>
      'Enable push alerts on this device. Your notification inbox is always available. One device per account receives push alerts.';

  @override
  String get pushEnable => 'Enable push notifications';

  @override
  String get pushDisable => 'Disable push notifications';

  @override
  String get pushDenied =>
      'Allow notifications in device settings, then try again.';

  @override
  String get pushSignIn => 'Sign in to enable notifications.';

  @override
  String get pushInbox => 'Notification inbox';

  @override
  String get pushReadAll => 'Mark all as read';

  @override
  String get pushEmpty => 'No notifications yet.';

  @override
  String get save => 'Save';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get verifiedBadge => 'Verified';

  @override
  String get notVerifiedBadge => 'Not verified';

  @override
  String fieldOptional(String label) {
    return '$label (optional)';
  }

  @override
  String get loginTitle => 'Welcome back';

  @override
  String get loginSubtitle => 'Sign in to buy, sell or deliver fresh produce.';

  @override
  String get authOrUseEmail => 'or use email';

  @override
  String get loginPasswordRequired => 'Enter your password';

  @override
  String onboardingStepLabel(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get onboardingRoleTitle => 'How will you use Farm2Fork?';

  @override
  String get onboardingRoleSubtitle =>
      'Choose the role that fits you. It sets up the right tools.';

  @override
  String get onboardingAccountTitle => 'Create your sign-in';

  @override
  String get onboardingAccountSubtitle =>
      'Use an email you can open. We\'ll send a verification link.';

  @override
  String get onboardingBuyerTitle => 'About you';

  @override
  String get onboardingBuyerSubtitle => 'Tell us who is buying.';

  @override
  String get onboardingFarmTitle => 'About you and your farm';

  @override
  String get onboardingFarmSubtitle =>
      'Buyers see your farm name next to your produce.';

  @override
  String get onboardingVehicleTitle => 'About you and your vehicle';

  @override
  String get onboardingVehicleSubtitle =>
      'Vehicle details help match you with deliveries.';

  @override
  String get onboardingPickupTitle => 'Where do you load produce?';

  @override
  String get onboardingPickupSubtitle =>
      'Transporters collect from this address. You can change it later in Listings.';

  @override
  String get onboardingIdentityTitle => 'Your identity';

  @override
  String get onboardingIdentitySubtitle =>
      'Your CNIC is only ever shown masked in the app.';

  @override
  String get onboardingSignedInWithGoogle => 'Signed in with Google';

  @override
  String get fullNameHint => 'The name you want shown on your profile';

  @override
  String get validationNameShort => 'Enter your full name (at least 2 letters)';

  @override
  String get businessIndividualNote =>
      'Buying for yourself or your household. No business name needed.';

  @override
  String get validationAcres => 'Enter acres as a number, like 12.5';

  @override
  String get validationVehicleNumber =>
      'Enter the number plate (3 to 20 characters)';

  @override
  String get cnicHint => '35202-1234567-1';

  @override
  String cnicDigitsProgress(int count) {
    return '$count of 13 digits';
  }

  @override
  String get cnicComplete => '13 digits entered';

  @override
  String get phoneHint => '0300 1234567';

  @override
  String phoneSavedAs(String number) {
    return 'Saved as $number';
  }

  @override
  String get validationPhoneInvalid =>
      'Enter a valid phone number, like 0300 1234567';

  @override
  String get passwordRuleHint =>
      'At least 8 characters. Mix letters and numbers to make it stronger.';

  @override
  String get passwordStrengthWeak => 'Weak';

  @override
  String get passwordStrengthFair => 'Okay';

  @override
  String get passwordStrengthStrong => 'Strong';

  @override
  String passwordStrengthIs(String strength) {
    return 'Password strength: $strength';
  }

  @override
  String verifyResendIn(int seconds) {
    return 'Resend email in ${seconds}s';
  }

  @override
  String get verifyCheckSpam =>
      'Can\'t find it? Check your spam or junk folder.';

  @override
  String get verifyUseDifferentEmail => 'Use a different email';

  @override
  String get profileSectionAccount => 'Account';

  @override
  String get profileSectionPreferences => 'Preferences';

  @override
  String get editProfile => 'Edit profile';

  @override
  String get profileLoadFailed =>
      'Couldn\'t load your profile. Check your connection and try again.';

  @override
  String get profileSectionPersonal => 'Personal details';

  @override
  String get profileSectionBusiness => 'Business';

  @override
  String get profileSectionFarm => 'Farm';

  @override
  String get profileSectionVehicle => 'Vehicle';

  @override
  String get profileSectionIdentity => 'Sign-in and identity';

  @override
  String get profileIdentityLocked =>
      'These can\'t be changed in the app. Contact support if something is wrong.';

  @override
  String get profileFarmLocationNotSet => 'Not set yet';

  @override
  String get profileSaved => 'Profile updated.';

  @override
  String get profileSaveFailed =>
      'Couldn\'t save your changes. Check your connection and try again.';

  @override
  String profileFieldRejected(String field) {
    return '“$field” was not accepted. Check it and try again.';
  }

  @override
  String get discardChangesTitle => 'Discard changes?';

  @override
  String get discardChangesMessage =>
      'You have unsaved changes. If you leave now, they\'ll be lost.';

  @override
  String get discardChanges => 'Discard';

  @override
  String get keepEditing => 'Keep editing';

  @override
  String get profilePhotoChange => 'Change photo';

  @override
  String get profilePhotoAdd => 'Add photo';

  @override
  String get profilePhotoRemove => 'Remove photo';

  @override
  String get profilePhotoGallery => 'Choose from gallery';

  @override
  String get profilePhotoCamera => 'Take a photo';

  @override
  String get profilePhotoCropTitle => 'Crop photo';

  @override
  String get profilePhotoUploading => 'Uploading photo…';

  @override
  String get profilePhotoUpdated => 'Photo updated.';

  @override
  String get profilePhotoRemoved => 'Photo removed.';

  @override
  String get profilePhotoFailed =>
      'Couldn\'t update your photo. Check your connection and try again.';

  @override
  String get profilePhotoPickFailed =>
      'Couldn\'t open your photos or camera. Check the app\'s permissions in Settings.';

  @override
  String profilePhotoOf(String name) {
    return 'Profile photo of $name';
  }

  @override
  String get cropOther => 'Other';

  @override
  String get aiOtherCropNoGrading =>
      'AI grading is not available for this crop. You can still list it and choose a quality grade manually.';

  @override
  String get aiGradeAdvisory =>
      'This grade is a model suggestion. Review it before choosing to use it.';

  @override
  String get editListingTitle => 'Edit listing';

  @override
  String get listingEdit => 'Edit';

  @override
  String get listingUpdated => 'Listing updated';

  @override
  String get listingActionFailed =>
      'Could not save this change. Please try again.';

  @override
  String get listingPhotos => 'Product photos';

  @override
  String get listingPhotosHint =>
      'Up to 4 JPEG, PNG or WebP photos, 5 MB each. The first photo is the cover.';

  @override
  String get listingAddPhoto => 'Add photo';

  @override
  String get listingPhotoError =>
      'Choose a JPEG, PNG or WebP photo under 5 MB. Check photo access and try again.';

  @override
  String get listingUseCover => 'Use as cover';

  @override
  String get cancelUnpaidOrder => 'Cancel unpaid order';

  @override
  String get cancelUnpaidOrderConfirm =>
      'Cancel this unpaid draft order? No payment has been started.';

  @override
  String get orderCancelFailed =>
      'Could not cancel this order. Refresh its status; a started payment must be handled through support.';

  @override
  String get pushUnread => 'Unread';

  @override
  String get close => 'Close';

  @override
  String get notificationAll => 'All';

  @override
  String get notificationInboxHint => 'Order, delivery and account updates.';

  @override
  String get notificationUpdating => 'Updating…';

  @override
  String get notificationUpdateFailed =>
      'Could not mark notifications as read. Please try again.';

  @override
  String get notificationCaughtUp => 'You’re all caught up';

  @override
  String get notificationEmptyHint =>
      'New order, delivery and account updates will appear here.';

  @override
  String get notificationViewRelated => 'View related activity';

  @override
  String get notificationViewInbox => 'Open notification inbox';

  @override
  String get notificationDeviceAlerts => 'Device alerts';

  @override
  String get notificationEnabled => 'Enabled on this device';

  @override
  String get notificationDisabled => 'Disabled on this device';

  @override
  String get profileOverviewHint =>
      'Manage your details, preferences and notifications.';

  @override
  String get profileEditHint =>
      'Your contact details, business or farm information.';

  @override
  String get profileNotificationHint => 'Read your order and delivery updates.';

  @override
  String get profilePreferencesHint => 'Choose how Farm2Fork works for you.';

  @override
  String get foregroundLocationNote =>
      'Location is shared only while this app is open. Keep it open to receive work and update your delivery location.';

  @override
  String get deliveryCodeTitle => 'Delivery code';

  @override
  String get deliveryCodeHelp =>
      'Ask the buyer for their current code after handing over the goods.';

  @override
  String get buyerCodeHelp =>
      'Share this code with your driver only after you receive the goods. A new code invalidates the previous code.';

  @override
  String get revealDeliveryCode => 'Show delivery code';

  @override
  String get reissueDeliveryCode => 'Issue a new code';

  @override
  String get verifyDelivery => 'Verify code and complete';

  @override
  String get deliveryCodeError =>
      'Could not verify this code. Check the current code with the buyer and try again. The delivery remains active until verified.';

  @override
  String get reportDeliveryProblem => 'Report a delivery problem';

  @override
  String get problemBeforePickup =>
      'This report stops this assignment. An administrator must resolve it before reassignment.';

  @override
  String get problemInCustody =>
      'You have picked up the goods. Keep them safe; an administrator must resolve custody before another driver can be assigned.';

  @override
  String get pickupUnavailable => 'Pickup unavailable';

  @override
  String get recipientUnavailable => 'Recipient unavailable';

  @override
  String get vehicleIssue => 'Vehicle issue';

  @override
  String get otherDeliveryProblem => 'Other problem';

  @override
  String get optionalDeliveryNote => 'Note (optional)';

  @override
  String get problemReportSuccess =>
      'Problem recorded. Awaiting administrator resolution.';

  @override
  String get navigationUnavailable =>
      'Could not open navigation. Use the address shown on this delivery.';

  @override
  String get deliveryEarnings => 'Delivery earnings';

  @override
  String get earnedTotal => 'Earned';

  @override
  String get unpaidTotal => 'Unpaid';

  @override
  String get paidTotal => 'Paid';

  @override
  String get manualPayoutNote =>
      'Payouts shown here are payments recorded by an administrator after an external transfer.';

  @override
  String get payoutRecords => 'Payout records';

  @override
  String get noEarningsYet => 'No verified delivery earnings yet.';

  @override
  String get noPayoutsYet => 'No payouts recorded yet.';

  @override
  String get deliveryUnitUnavailable => 'unit unavailable';

  @override
  String get earningsLedgerScope =>
      'Totals include deliveries completed with buyer confirmation. Earlier deliveries require reconciliation.';

  @override
  String get payoutCorrectionRecord =>
      'Record correction; no bank transfer was reversed';

  @override
  String get deliveryReconcileRequired =>
      'The last action could not be confirmed. Refresh the delivery before trying another action.';

  @override
  String get openInGoogleMaps => 'Open in Google Maps';

  @override
  String get deliveryMapTitle => 'Live delivery map';

  @override
  String get mapYourFarm => 'Your farm';

  @override
  String get mapYourDropoff => 'Your drop-off';

  @override
  String get mapTransporter => 'Transporter';

  @override
  String get transporterLocationWaiting =>
      'The transporter\'s position appears here while their app is open.';

  @override
  String get transporterLocationJustNow =>
      'Transporter position updated just now.';

  @override
  String transporterLocationMinutes(int minutes) {
    return 'Transporter position updated $minutes min ago.';
  }

  @override
  String get orderQrTitle => 'Order QR';

  @override
  String get orderQrDescription =>
      'Scan to follow this order from farm to delivery.';

  @override
  String get orderJourneyTitle => 'Order journey';

  @override
  String get orderJourneyPublic =>
      'This public journey keeps addresses, payment amounts and personal details private.';

  @override
  String get orderQrUnavailable =>
      'The QR is unavailable. Payment may still be processing or the order may have been refunded.';

  @override
  String get orderQrCopied => 'Order link copied';

  @override
  String get orderQrCopy => 'Copy link';

  @override
  String get orderQrShare => 'Share QR';

  @override
  String get orderQrView => 'View journey';

  @override
  String get orderTraceNotFound => 'Order journey unavailable';

  @override
  String get orderTraceNotFoundDesc =>
      'Check the QR link. Only confirmed, paid orders have a public journey.';

  @override
  String get orderTracePaidAt => 'Payment confirmed';

  @override
  String get orderTraceLedgerUnavailable =>
      'Ledger readback is unavailable. Recorded events are shown below; independent verification is pending.';

  @override
  String get orderTraceLedgerChecked => 'Ledger records checked';

  @override
  String get orderPrivateDetails => 'Private order details';

  @override
  String get qrScanCamera => 'Scan QR code';

  @override
  String get qrCameraHint =>
      'Point your camera at a Farm2Fork product or order QR code.';

  @override
  String get qrCameraUnavailable =>
      'Camera unavailable. Allow camera access in Settings, or paste your QR link below.';

  @override
  String get qrCameraTorch => 'Toggle torch';

  @override
  String get qrInvalidCode =>
      'This is not a Farm2Fork QR code. Try another code or paste a valid link.';

  @override
  String get qrUseLink => 'Paste a link instead';

  @override
  String get qrScanAgain => 'Scan again';

  @override
  String get orderTraceLedgerMismatch =>
      'Ledger readback did not match this event. Verification is incomplete.';

  @override
  String get aiReviewRecovery =>
      'Photo needs review. Retake a clear crop photo or choose the grade manually.';

  @override
  String get aiWholesaleBasis =>
      'Official wholesale reference, not a farm-gate or live price. Set your own listing price.';

  @override
  String aiWholesaleObservation(
    String date,
    String source,
    String market,
    int count,
    String currency,
  ) {
    return 'Historical observation: $date · $source · $market ($count markets) · $currency';
  }

  @override
  String get cityPickerChooseProvince => 'Choose your province';

  @override
  String get cityPickerSearchHint => 'Search for your city';

  @override
  String get cityPickerClearSearch => 'Clear search';

  @override
  String get cityPickerChangeProvince => 'Change province';

  @override
  String get cityPickerNoResults =>
      'No city found. Check the spelling or pick another province.';

  @override
  String get cityPickerLoadFailed =>
      'Couldn\'t load the city list. Please try again.';

  @override
  String get cityPickerFieldHint => 'Choose province and city';

  @override
  String get cityPickerRequired => 'Please choose your city.';

  @override
  String get pinFarFromCityTitle => 'Is this the right place?';

  @override
  String get pinFarFromCityKeep => 'Yes, use this spot';

  @override
  String get pinFarFromCityMove => 'No, move the pin';

  @override
  String get locationDataCredits => 'Location data';

  @override
  String get locationTimeout =>
      'Finding your location is taking too long. Move to open sky and try again, or drag the map to place the pin.';

  @override
  String get locationLowAccuracy =>
      'Your location is not exact. Check the pin and drag the map to fix it.';

  @override
  String get mapAttributionOpenStreetMap => '© OpenStreetMap contributors';

  @override
  String cityPickerCityCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cities',
      one: '1 city',
    );
    return '$_temp0';
  }

  @override
  String pinFarFromCityBody(String km, String city) {
    return 'This pin is about $km km from $city. Is this where you mean?';
  }

  @override
  String get deliveryStepPickup => 'Pick up';

  @override
  String get deliveryStepOnTheWay => 'On the way';

  @override
  String get deliveryStepHandover => 'Hand over';

  @override
  String get nextStepHeadToPickup => 'Go to the farm and collect the order.';

  @override
  String get nextStepStartTrip =>
      'Order collected. Start the trip to the buyer.';

  @override
  String get nextStepHandover =>
      'Hand over the order and enter the buyer\'s code.';

  @override
  String onlineShort(String km) {
    return 'Receiving offers within $km km';
  }

  @override
  String get locationOpenAppNote =>
      'Keep the app open so your location stays current.';

  @override
  String toPickupKm(String km) {
    return '$km km to pickup';
  }

  @override
  String tripKm(String km) {
    return '$km km trip';
  }

  @override
  String callContact(String name) {
    return 'Call $name';
  }

  @override
  String get reportProblemShort => 'Report a problem';

  @override
  String get communityRoleTransporter => 'Transporter';

  @override
  String get feedSearchHint => 'Search posts';

  @override
  String get feedSortLatest => 'Latest';

  @override
  String get feedSortTop => 'Most liked';

  @override
  String get feedTrending => 'Topics';

  @override
  String get postKindAll => 'All';

  @override
  String get postKindDiscussion => 'Discussion';

  @override
  String get postKindQuestion => 'Question';

  @override
  String get postKindTip => 'Tip';

  @override
  String get postKindMarket => 'Buy & sell';

  @override
  String get postKindLabel => 'What are you sharing?';

  @override
  String get replyAction => 'Reply';

  @override
  String get reportAction => 'Report';

  @override
  String get reportTitle => 'Report this';

  @override
  String get reportSubtitle =>
      'The Farm2Fork team will look at it. The author is not told who reported.';

  @override
  String get reportReasonSpam => 'Spam or advertising';

  @override
  String get reportReasonAbuse => 'Abuse or harassment';

  @override
  String get reportReasonMisinformation => 'Wrong or misleading information';

  @override
  String get reportReasonScam => 'Scam or fraud';

  @override
  String get reportReasonOther => 'Something else';

  @override
  String get reportNoteHint => 'Add a detail (optional)';

  @override
  String get reportSubmit => 'Send report';

  @override
  String get reportSent => 'Thanks. The team will review it.';

  @override
  String get reportAlreadySent => 'You have already reported this.';

  @override
  String get editPost => 'Edit post';

  @override
  String get postEdited => 'Edited';

  @override
  String get communityNoResults =>
      'No posts match. Try other words or clear the filters.';

  @override
  String get moreOptions => 'More options';

  @override
  String feedLikeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count likes',
      one: '1 like',
    );
    return '$_temp0';
  }

  @override
  String replyingTo(String name) {
    return 'Replying to $name';
  }

  @override
  String get yourRating => 'Your rating';

  @override
  String get rateOrder => 'Rate this order';

  @override
  String get rateOrderTitle => 'How was this order?';

  @override
  String get rateOrderHint =>
      'Your rating is shown on the farmer\'s profile and helps other buyers.';

  @override
  String get reviewCommentHint =>
      'Tell other buyers about quality, packing and delivery (optional)';

  @override
  String get submitReview => 'Submit review';

  @override
  String get reviewThanks => 'Thanks for your review.';

  @override
  String get farmerReplyLabel => 'Farmer\'s reply';

  @override
  String get buyerReviews => 'Buyer reviews';

  @override
  String get noReviewsYet =>
      'No reviews yet. They appear here after buyers rate delivered orders.';

  @override
  String get replyToReview => 'Reply to this review';

  @override
  String get replyOnceHint => 'You can reply once. Buyers will see it.';

  @override
  String get mandiRates => 'Mandi rates';

  @override
  String get mandiRatesHint => 'Latest official market prices';

  @override
  String get mandiRatesEmpty =>
      'No rate list has been published yet. Check back soon.';

  @override
  String get mandiRatesNote =>
      'Official wholesale prices. Use them as a guide when you set or compare a price.';

  @override
  String get mandiRatesSearch => 'Search a crop';

  @override
  String get mandiRatesNoMatch => 'This list has no crop with that name.';

  @override
  String get unit40Kg => '40 kg';

  @override
  String get unit100Kg => '100 kg';

  @override
  String ratingOutOfFive(String rating) {
    return '$rating out of 5';
  }

  @override
  String reviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reviews',
      one: '1 review',
    );
    return '$_temp0';
  }

  @override
  String mandiRatesObserved(String date, String source) {
    return 'Prices of $date · $source';
  }

  @override
  String mandiRatePer(String unit) {
    return 'per $unit';
  }

  @override
  String mandiRateFair(String amount) {
    return 'Fair price $amount';
  }

  @override
  String get aiReasonHeading => 'No AI grade for this photo';

  @override
  String aiReasonOtherCrop(String seen, String crop) {
    return 'This looks like $seen, not $crop. Choose the right crop or take another photo.';
  }

  @override
  String aiReasonCropNotSeen(String crop) {
    return 'We couldn\'t recognise $crop in this photo. Take one that clearly shows your crop.';
  }

  @override
  String get aiReasonUnsure =>
      'The AI isn\'t sure enough to suggest a grade for this photo.';

  @override
  String get aiReasonUnfamiliar =>
      'The AI can\'t grade this kind of photo reliably yet.';

  @override
  String get aiProblemBlurry =>
      'The photo is blurry. Hold the phone steady and tap the crop to focus.';

  @override
  String get aiProblemTooDark =>
      'The photo is too dark. Take it in daylight or near a window.';

  @override
  String get aiProblemTooBright =>
      'The photo is too bright. Move out of direct sunlight.';

  @override
  String get aiProblemTooFar => 'The crop is too far away. Move closer.';

  @override
  String get aiProblemObstructed =>
      'Something is covering the crop. Clear it and try again.';

  @override
  String get aiProblemMixedProduce =>
      'There is more than one crop in the photo. Photograph one crop at a time.';

  @override
  String get aiProblemWatermarkOrGraphic =>
      'The photo has a watermark or text on it. Use your own photo of your crop.';

  @override
  String get aiProblemLowResolution =>
      'The photo is too small to show detail. Use your phone\'s camera and move closer.';

  @override
  String get aiGuideTitle => 'Choose the grade yourself';

  @override
  String get aiGuideGrainHow =>
      'Take a handful from the middle of the sack and count 100 grains. How many are broken, damaged or discoloured?';

  @override
  String get aiGuideGrainA => 'Fewer than 5';

  @override
  String get aiGuideGrainB => '5 to 14';

  @override
  String get aiGuideGrainC => '15 to 29';

  @override
  String get aiGuideGrainNote => '30 or more is below our listing grades.';

  @override
  String get aiGuideMangoHow =>
      'Look at several mangoes from the lot, not only the best ones.';

  @override
  String get aiGuideMangoA => 'Clean skin with almost no marks';

  @override
  String get aiGuideMangoB => 'A few light marks, firm and sound';

  @override
  String get aiGuideMangoC => 'Clear spots or bruises, but not rotten';

  @override
  String get aiGuideMangoNote => 'Do not list rotten mangoes.';

  @override
  String get aiGuideOtherHow =>
      'Check several pieces from the lot, not only the best ones.';

  @override
  String get aiGuideOtherA => 'Clean and fresh, almost no damage';

  @override
  String get aiGuideOtherB => 'Small marks, a little uneven';

  @override
  String get aiGuideOtherC => 'Clear damage, but still usable';

  @override
  String get aiGuideOtherNote => 'Do not list rotten or spoiled produce.';

  @override
  String get aiGuideSource =>
      'This is a Farm2Fork guide, not an official standard.';

  @override
  String aiGuideGrade(String grade) {
    return 'Grade $grade';
  }

  @override
  String aiGuideChosen(String grade) {
    return 'Listing grade set to $grade.';
  }

  @override
  String get traceEventShipmentIssueReported => 'Delivery problem reported';

  @override
  String get traceEventShipmentReassigned => 'New transporter assigned';

  @override
  String get traceEventShipmentResumed => 'Delivery resumed';

  @override
  String get traceEventShipmentReturned => 'Returned to the farm';

  @override
  String get traceRoleAdmin => 'Farm2Fork team';

  @override
  String traceLedgerRecords(int count) {
    return '$count ledger records';
  }

  @override
  String get journeyReplay => 'Play again';

  @override
  String journeyUpdated(String date) {
    return 'Last update $date';
  }

  @override
  String get journeyLanes => 'Choose a delivery';

  @override
  String get journeyLaneWaiting => 'Latest sale';

  @override
  String get journeyStopStartProduct => 'Listed';

  @override
  String get journeyStopStartOrder => 'Ordered';

  @override
  String get journeyStopPaidProduct => 'Sold';

  @override
  String get journeyStopPaidOrder => 'Paid';

  @override
  String get journeyStopPickedUp => 'Picked up';

  @override
  String get journeyStopInTransit => 'On the way';

  @override
  String get journeyStopDelivered => 'Delivered';

  @override
  String get journeyStateDone => 'Done';

  @override
  String get journeyStateCurrent => 'Next step';

  @override
  String get journeyStateUpcoming => 'Not reached yet';

  @override
  String get journeyStateProblem => 'On hold';

  @override
  String get journeyStateSkipped => 'Did not happen';

  @override
  String get journeyListed => 'At the farm, ready for a buyer';

  @override
  String get journeyListedDesc =>
      'This produce is listed and hasn\'t been sold yet. Its delivery will appear here once someone buys it.';

  @override
  String get journeySoldOut => 'Sold out';

  @override
  String get journeySoldOutDesc =>
      'The farmer has no stock left in this listing. No delivery has been recorded for it.';

  @override
  String get journeyUnlisted => 'No longer for sale';

  @override
  String get journeyUnlistedDesc =>
      'The farmer took this listing down before a delivery was recorded.';

  @override
  String get journeyUnpaid => 'Waiting for payment';

  @override
  String get journeyUnpaidDesc =>
      'The order is placed. The journey starts once payment is confirmed.';

  @override
  String get journeyPaymentFailed => 'Payment did not go through';

  @override
  String get journeyPaymentFailedDesc =>
      'The order is still open, but nothing leaves the farm until payment succeeds.';

  @override
  String get journeyCancelled => 'Order cancelled';

  @override
  String get journeyCancelledDesc =>
      'This order was cancelled, so nothing was sent.';

  @override
  String get journeyAwaitingTransporter => 'Paid, waiting for a transporter';

  @override
  String get journeyAwaitingTransporterDesc =>
      'The produce is still at the farm. The delivery is open for a nearby transporter to accept.';

  @override
  String get journeyAssigned => 'A transporter is heading to the farm';

  @override
  String get journeyAssignedDesc =>
      'The delivery has been accepted. Next, the produce is collected from the farm.';

  @override
  String get journeyReassigned => 'A new transporter is heading to the farm';

  @override
  String get journeyReassignedDesc =>
      'The delivery was handed to another transporter before pickup. The produce is still at the farm.';

  @override
  String get journeyPickedUp => 'Picked up from the farm';

  @override
  String get journeyPickedUpDesc =>
      'The transporter has the produce and will set off for the buyer.';

  @override
  String get journeyInTransit => 'On the way to the buyer';

  @override
  String get journeyInTransitDesc =>
      'The produce has left the farm and is on the road.';

  @override
  String get journeyResumed => 'Back on the way';

  @override
  String get journeyResumedDesc =>
      'A delivery problem was sorted out and the transporter is carrying on.';

  @override
  String get journeyDelivered => 'Delivered to the buyer';

  @override
  String get journeyDeliveredDesc =>
      'The journey from the farm to the buyer is complete.';

  @override
  String get journeyProblem => 'Delivery on hold';

  @override
  String get journeyProblemDesc =>
      'The transporter reported a problem. The Farm2Fork team has to resolve it before the delivery can continue.';

  @override
  String get journeyReturned => 'Returned to the farm';

  @override
  String get journeyReturnedDesc =>
      'The delivery could not be completed, so the produce went back to the farmer.';

  @override
  String get journeyRefunded => 'Cancelled and refunded';

  @override
  String get journeyRefundedDesc =>
      'This order did not reach the buyer. The payment has been refunded.';

  @override
  String get journeyDetailsMissing =>
      'Some delivery details couldn\'t be loaded, so this may be behind. Open the order again to check.';

  @override
  String get traceOriginUnverified => 'Origin could not be verified on ledger';

  @override
  String get traceOriginUnverifiedDesc =>
      'The ledger doesn\'t hold a matching record for this listing. Treat its origin as unverified.';
}
