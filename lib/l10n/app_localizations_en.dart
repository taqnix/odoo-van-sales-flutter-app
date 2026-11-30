// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Van Sales';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get close => 'Close';

  @override
  String get done => 'Done';

  @override
  String get retry => 'Retry';

  @override
  String get discard => 'Discard';

  @override
  String get delete => 'Delete';

  @override
  String get add => 'Add';

  @override
  String get edit => 'Edit';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get back => 'Back';

  @override
  String get next => 'Next';

  @override
  String get continueLabel => 'Continue';

  @override
  String get confirm => 'Confirm';

  @override
  String get search => 'Search';

  @override
  String get loading => 'Loading…';

  @override
  String get none => 'None';

  @override
  String get optional => 'Optional';

  @override
  String get required => 'Required';

  @override
  String get settings => 'Settings';

  @override
  String get somethingWentWrong => 'Something went wrong. Please try again.';

  @override
  String get trackingNotificationTitle => 'Van Sales is sharing your location';

  @override
  String get trackingNotificationText =>
      'Your route is shared with your supervisor while you work.';

  @override
  String get sessionExpiredNotice =>
      'Your session expired. Sign in again; your pending changes are kept.';

  @override
  String get today => 'Today';

  @override
  String get tomorrow => 'Tomorrow';

  @override
  String get yesterday => 'Yesterday';

  @override
  String distanceMeters(String value) {
    return '$value m';
  }

  @override
  String distanceKilometers(String value) {
    return '$value km';
  }

  @override
  String durationMinutes(int count) {
    return '$count min';
  }

  @override
  String durationHours(int count) {
    return '$count h';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get justNow => 'just now';

  @override
  String minutesAgo(int count) {
    return '$count min ago';
  }

  @override
  String hoursAgo(int count) {
    return '$count h ago';
  }

  @override
  String daysAgo(int count) {
    return '$count d ago';
  }

  @override
  String get online => 'Online';

  @override
  String get offline => 'Offline';

  @override
  String offlinePending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pending',
      one: '1 pending',
    );
    return 'Offline · $_temp0';
  }

  @override
  String pendingChanges(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count to send',
      one: '1 to send',
    );
    return '$_temp0';
  }

  @override
  String get syncing => 'Syncing…';

  @override
  String get syncFailed => 'Sync failed';

  @override
  String get syncDone => 'Synced';

  @override
  String syncIssuesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sync issues',
      one: '1 sync issue',
    );
    return '$_temp0';
  }

  @override
  String get syncStatusTitle => 'Synchronisation';

  @override
  String get connection => 'Connection';

  @override
  String get waitingToSend => 'Waiting to be sent';

  @override
  String get lastSync => 'Last sync';

  @override
  String get never => 'Never';

  @override
  String get lastError => 'Last error';

  @override
  String get syncNow => 'Sync now';

  @override
  String get call => 'Call';

  @override
  String get whatsapp => 'WhatsApp';

  @override
  String get sms => 'SMS';

  @override
  String get email => 'Email';

  @override
  String get navigate => 'Navigate';

  @override
  String get navigateWith => 'Navigate with';

  @override
  String get noCoordinates => 'This customer has no map position.';

  @override
  String get notes => 'Notes';

  @override
  String get history => 'History';

  @override
  String get share => 'Share';

  @override
  String get signature => 'Signature';

  @override
  String get signHere => 'Sign here';

  @override
  String get signatureInstruction => 'Ask the customer to sign with a finger.';

  @override
  String get signerName => 'Name of the signer';

  @override
  String get signerNameRequired => 'Enter the name of the signer.';

  @override
  String get signatureEmpty => 'Please sign first.';

  @override
  String get saveSignature => 'Save signature';

  @override
  String get clear => 'Clear';

  @override
  String get scan => 'Scan';

  @override
  String get enterCodeManually => 'Enter a code manually';

  @override
  String get torch => 'Torch';

  @override
  String get cameraUnavailable =>
      'The camera is not available. Type the code below or search the catalog.';

  @override
  String get takePhoto => 'Take photo';

  @override
  String get chooseFromGallery => 'Gallery';

  @override
  String get loginSubtitle => 'Sign in with your salesman account';

  @override
  String get serverAddress => 'Server address';

  @override
  String get serverAddressInvalid =>
      'Enter a valid address, e.g. https://odoo.example.com';

  @override
  String get loginField => 'Email or login';

  @override
  String get password => 'Password';

  @override
  String get signIn => 'Sign in';

  @override
  String get loginInvalid => 'Wrong login or password.';

  @override
  String get loginNetworkError =>
      'Cannot reach the server. Check the address and your connection.';

  @override
  String get loginTimeout => 'The server did not answer in time. Try again.';

  @override
  String get loginServerNotFound => 'This address is not a Van Sales server.';

  @override
  String get settingsGeneral => 'General';

  @override
  String get settingsSync => 'Synchronisation';

  @override
  String get settingsData => 'Data';

  @override
  String get language => 'Language';

  @override
  String get languageSystem => 'Same as phone';

  @override
  String get appearance => 'Appearance';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get neverSynced => 'Not synced yet';

  @override
  String lastSyncAt(String date) {
    return 'Last sync: $date';
  }

  @override
  String get syncIssues => 'Sync issues';

  @override
  String waitingChanges(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count changes waiting to be sent',
      one: '1 change waiting to be sent',
      zero: 'Nothing waiting to be sent',
    );
    return '$_temp0';
  }

  @override
  String get tracking => 'Location tracking';

  @override
  String get trackingDiagnostics => 'Tracking diagnostics';

  @override
  String get trackingModeOff => 'Off';

  @override
  String get trackingModeOnJob => 'Only during visits';

  @override
  String get trackingModeOnShift => 'During work hours';

  @override
  String get clearLocalData => 'Clear local data';

  @override
  String get clearLocalDataHint =>
      'Removes customers, products, receipts and the stock stored on this phone';

  @override
  String get clearLocalDataConfirm =>
      'All data stored on this phone will be deleted and downloaded again. Continue?';

  @override
  String clearLocalDataBlocked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count changes have not been sent to the server yet.',
      one: '1 change has not been sent to the server yet.',
    );
    return '$_temp0 Clearing now deletes them for good.';
  }

  @override
  String get clearAnyway => 'Delete anyway';

  @override
  String get localDataCleared => 'Local data cleared.';

  @override
  String get debugSection => 'Developer';

  @override
  String get simulateOffline => 'Simulate offline';

  @override
  String get simulateOfflineHint =>
      'Debug builds only: every request fails like a lost connection';

  @override
  String get about => 'About';

  @override
  String get appVersion => 'App version';

  @override
  String get server => 'Server';

  @override
  String get openSourceLicenses => 'Open source licences';

  @override
  String get signOut => 'Sign out';

  @override
  String get signOutConfirm =>
      'Sign out and remove the data stored on this phone?';

  @override
  String signOutPendingWarning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count changes have not been sent yet.',
      one: '1 change has not been sent yet.',
    );
    return '$_temp0 Signing out deletes them. Sync first if you can.';
  }

  @override
  String get signOutAnyway => 'Sign out anyway';

  @override
  String get noSyncIssues => 'No sync issues';

  @override
  String get noSyncIssuesMessage =>
      'Everything you did on this phone was accepted by the server.';

  @override
  String get syncIssuesIntro =>
      'The server did not accept these items. Retry them, or discard them. Discarding a sale or payment that already happened removes its effect on stock, balance and cash.';

  @override
  String get statusRejected => 'Rejected';

  @override
  String get statusConflict => 'Conflict';

  @override
  String issueRecorded(String date) {
    return 'Done on the phone at $date';
  }

  @override
  String get codeNotAllowed => 'Not allowed.';

  @override
  String get codeNotFound => 'Not found on the server.';

  @override
  String get codeInvalidPayload => 'The server could not read this change.';

  @override
  String get codeTooManyAttempts => 'Failed too many times.';

  @override
  String get trackingStatus => 'Tracking';

  @override
  String get trackingRunning => 'Tracking is running';

  @override
  String get trackingStopped => 'Tracking is not running';

  @override
  String get trackingRecording =>
      'Points are stored and sent to your supervisor';

  @override
  String get trackingIdleOff => 'Tracking is switched off by your company.';

  @override
  String get trackingIdleOutsideHours => 'Outside of work hours.';

  @override
  String get trackingIdleNoPermission => 'Location permission is missing.';

  @override
  String get trackingIdleServiceOff =>
      'Location services are switched off on the phone.';

  @override
  String get trackingIdleSignedOut => 'Sign in to start.';

  @override
  String get trackingMode => 'Mode';

  @override
  String get workHours => 'Work hours';

  @override
  String get trackingIntervals => 'Interval (moving / still)';

  @override
  String trackingIntervalsValue(int moving, int idle) {
    return '$moving s / $idle s';
  }

  @override
  String get locationPermission => 'Location permission';

  @override
  String get accessAlways => 'Always';

  @override
  String get accessWhileInUse => 'While using the app';

  @override
  String get accessDenied => 'Denied';

  @override
  String get accessDeniedForever => 'Denied (change in phone settings)';

  @override
  String get accessServiceDisabled => 'Location services off';

  @override
  String get accessNotDetermined => 'Not asked yet';

  @override
  String get battery => 'Battery';

  @override
  String get lowBatteryMode => 'low battery mode';

  @override
  String get lastFix => 'Last position';

  @override
  String get lastPointStored => 'Last point stored';

  @override
  String get pointsQueued => 'Points waiting to be sent';

  @override
  String get lastSend => 'Last upload';

  @override
  String get sendNow => 'Send now';

  @override
  String trackingSent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count points sent',
      one: '1 point sent',
      zero: 'Nothing to send',
    );
    return '$_temp0';
  }

  @override
  String get enableLocation => 'Allow location access';

  @override
  String get privacy => 'Privacy';

  @override
  String get locationRationaleTitle => 'Share your location while you work';

  @override
  String get locationRationaleBody =>
      'Van Sales uses your location to check that you are at the customer before a visit and so your supervisor can follow the route.';

  @override
  String get locationAlwaysHint =>
      'For tracking in the background choose “Always” when the phone asks.';

  @override
  String get allowLocation => 'Allow location';

  @override
  String get notNow => 'Not now';

  @override
  String get locationDeniedMessage =>
      'Location was not allowed. You can change this later in Settings.';

  @override
  String get locationBlocked =>
      'Location is blocked for this app. Open the phone settings to allow it.';

  @override
  String get offlineRefreshHint =>
      'You are offline. Changes are saved and will be sent when the connection is back.';

  @override
  String get locationReasonNavigate =>
      'Directions and distance to every customer';

  @override
  String get loginNoVan =>
      'No van is assigned to this account. Ask your supervisor.';

  @override
  String get loginNotSalesman => 'This account is not a van salesman.';

  @override
  String get trackingIdleNoVisit => 'Waiting for a visit to start.';

  @override
  String get locationReasonVisits =>
      'Check that you are at the customer when a visit starts';

  @override
  String get locationReasonRoute =>
      'Let your supervisor follow the route on the map';

  @override
  String get noticeSyncIssue =>
      'Something could not be sent. See Settings > Sync issues.';

  @override
  String get noticeFlagged =>
      'The server flagged a document for your supervisor (price, stock or credit).';

  @override
  String get noticeLoadReady => 'A new load is waiting for you.';

  @override
  String get tabToday => 'Today';

  @override
  String get tabRoute => 'Route';

  @override
  String get tabStock => 'Stock';

  @override
  String get tabReceipts => 'Receipts';

  @override
  String greeting(String name) {
    return 'Hello, $name';
  }

  @override
  String get open => 'Open';

  @override
  String get phone => 'Phone';

  @override
  String get street => 'Street';

  @override
  String get city => 'City';

  @override
  String get photo => 'Photo';

  @override
  String get quantity => 'Quantity';

  @override
  String get sign => 'Sign';

  @override
  String get redo => 'Redo';

  @override
  String get submit => 'Submit';

  @override
  String get choose => 'Choose';

  @override
  String get total => 'Total';

  @override
  String get tax => 'Tax';

  @override
  String get untaxed => 'Untaxed';

  @override
  String get unitPrice => 'Unit price';

  @override
  String get lineTotal => 'Line total';

  @override
  String get noteOptional => 'Note (optional)';

  @override
  String get reference => 'Reference';

  @override
  String get referenceRequired => 'Enter the payment reference.';

  @override
  String get openSettings => 'Open settings';

  @override
  String get print => 'Print';

  @override
  String get reprint => 'Reprint';

  @override
  String get receipt => 'Receipt';

  @override
  String get receipts => 'Receipts';

  @override
  String get documentNotFound => 'Document not found';

  @override
  String get customers => 'Customers';

  @override
  String get customerName => 'Customer name';

  @override
  String get customerNotFound => 'Customer not found';

  @override
  String get searchCustomers => 'Search customers';

  @override
  String get searchProducts => 'Search name, code or barcode';

  @override
  String get searchReceipts => 'Search receipts';

  @override
  String get noCustomersFound => 'No customer found';

  @override
  String get noCustomersFoundHint => 'Try another name, code or phone number.';

  @override
  String get onTodaysRoute => 'On today\'s route';

  @override
  String get chipAll => 'All';

  @override
  String get chipLastSold => 'Last sold';

  @override
  String get dayNotStarted => 'Day not started';

  @override
  String get dayNotStartedMessage => 'Review your loads, then start the day.';

  @override
  String get dayOpen => 'Day open';

  @override
  String get dayOpenMessage =>
      'Visit your customers. Everything works offline.';

  @override
  String get dayClosed => 'Day closed';

  @override
  String get dayClosedMessage =>
      'The settlement was submitted. New sales are blocked until tomorrow.';

  @override
  String get dayClosedReadOnly =>
      'The day is closed (settlement submitted): sales, returns and collections are blocked until tomorrow.';

  @override
  String get startDay => 'Start the day';

  @override
  String get endOfDay => 'End of day';

  @override
  String get viewSettlement => 'View settlement';

  @override
  String loadsWaitingTitle(String count) {
    return 'Loads waiting: $count';
  }

  @override
  String get loadsWaitingMessage =>
      'The warehouse loaded your van. Check what you received and accept it.';

  @override
  String get reviewLoads => 'Review loads';

  @override
  String get todaysRoute => 'Today\'s route';

  @override
  String visitsOf(String done, String total) {
    return '$done of $total visits';
  }

  @override
  String strikeRateValue(String value) {
    return 'Strike rate $value';
  }

  @override
  String kpiSales(String count) {
    return 'Sales ($count)';
  }

  @override
  String get kpiCollections => 'Collected';

  @override
  String get kpiStrikeRate => 'Strike rate';

  @override
  String get kpiLinesPerCall => 'Lines per call';

  @override
  String get kpiCreditGiven => 'Credit given';

  @override
  String get kpiVanStockValue => 'Van stock value';

  @override
  String kpiReturns(String count) {
    return 'Returns ($count)';
  }

  @override
  String kpiBookings(String count) {
    return 'Bookings ($count)';
  }

  @override
  String get routeMap => 'Route map';

  @override
  String get unplannedVisit => 'Unplanned visit';

  @override
  String get startUnplannedVisit => 'Start unplanned visit';

  @override
  String get emptyRouteTitle => 'No visits planned today';

  @override
  String get emptyRouteMessage => 'Pull down to refresh the plan.';

  @override
  String get statusToVisit => 'To visit';

  @override
  String get statusVisiting => 'Visiting';

  @override
  String get statusVisited => 'Visited';

  @override
  String get statusNoSale => 'No sale';

  @override
  String get statusClosed => 'Closed';

  @override
  String get statusSkipped => 'Skipped';

  @override
  String get blockedShort => 'Blocked';

  @override
  String balanceShort(String value) {
    return 'Balance $value';
  }

  @override
  String get startVisit => 'Start visit';

  @override
  String get endVisit => 'End visit';

  @override
  String get visitEnded => 'Visit ended';

  @override
  String get newSale => 'New sale';

  @override
  String get newBooking => 'Booking';

  @override
  String get newReturn => 'Return';

  @override
  String get collectPayment => 'Collect payment';

  @override
  String get openInvoices => 'Open invoices';

  @override
  String get noOpenInvoices => 'No open invoices.';

  @override
  String get lastDocuments => 'Last documents';

  @override
  String get noDocumentsYet => 'Nothing yet.';

  @override
  String dueOn(String date) {
    return 'Due $date';
  }

  @override
  String daysOverdue(String days) {
    return '$days d overdue';
  }

  @override
  String get creditPosition => 'Credit position';

  @override
  String get creditCashOnly => 'Cash only';

  @override
  String get creditSoft => 'Soft limit';

  @override
  String get creditHard => 'Hard limit';

  @override
  String get balance => 'Balance';

  @override
  String get overdue => 'Overdue';

  @override
  String get pdcPending => 'PDC pending';

  @override
  String get creditLimit => 'Credit limit';

  @override
  String creditUsage(String used, String limit) {
    return '$used of $limit';
  }

  @override
  String overdueDaysRule(String days, String limit) {
    return 'Oldest invoice $days days overdue (credit stops after $limit)';
  }

  @override
  String get customerBlocked => 'Customer blocked';

  @override
  String get customerBlockedMessage =>
      'Credit sales are not allowed for this customer. Cash sales are still possible.';

  @override
  String get newCustomerPending => 'New customer, not sent yet';

  @override
  String get visitProductive => 'Productive visit';

  @override
  String get visitProductiveMessage => 'A sale was made on this visit.';

  @override
  String get outcomeNoSale => 'No sale';

  @override
  String get outcomeClosed => 'Shop closed';

  @override
  String get outcomeSkipped => 'Skipped';

  @override
  String get noSaleReason => 'Reason';

  @override
  String get visitAlreadyOpenTitle => 'A visit is already open';

  @override
  String visitAlreadyOpenMessage(String name) {
    return 'End the visit at $name before starting another one.';
  }

  @override
  String get openVisit => 'Open visit';

  @override
  String get checkingLocation => 'Checking your location…';

  @override
  String get startingVisit => 'Starting the visit…';

  @override
  String get geoTooFarTitle => 'You are not at the customer';

  @override
  String geoTooFarMessage(String name) {
    return 'Move closer to $name to start the visit.';
  }

  @override
  String get geoDistanceAway => 'away';

  @override
  String get geoAllowedRadius => 'allowed';

  @override
  String get geoAccuracyTitle => 'GPS signal too weak';

  @override
  String geoAccuracyMessage(String accuracy, String max) {
    return 'Accuracy is ±$accuracy m, but at most $max m is needed. Go outside or wait a moment, then retry.';
  }

  @override
  String geoAccuracyValue(String value) {
    return 'GPS accuracy ±$value m';
  }

  @override
  String get geoNoGpsTitle => 'Location not available';

  @override
  String get geoNoGpsMessage =>
      'The phone could not find your position. Check that GPS is on and retry.';

  @override
  String get geoNoPermissionMessage =>
      'Location is switched off or not allowed for this app. Allow it in the phone settings.';

  @override
  String get locationUnavailable => 'Location not available';

  @override
  String get supervisorOverride => 'Supervisor override';

  @override
  String get overrideExplain =>
      'Only if the customer is really here and the GPS is wrong. Your reason is recorded and your supervisor is told.';

  @override
  String get overrideReason => 'Reason (required)';

  @override
  String get overrideReasonHint => 'e.g. shop is inside a mall, GPS drifts';

  @override
  String get overrideReasonRequired => 'Enter the reason for the override.';

  @override
  String get startWithOverride => 'Start with override';

  @override
  String get basket => 'Basket';

  @override
  String get bookingBasket => 'Booking basket';

  @override
  String get viewBasket => 'View basket';

  @override
  String get viewReturnBasket => 'View return';

  @override
  String get addToBasket => 'Add to basket';

  @override
  String get addProducts => 'Add products';

  @override
  String productAdded(String name) {
    return '$name added';
  }

  @override
  String get noProductsFound => 'No product found';

  @override
  String get noProductsFoundHint => 'Try another search or category.';

  @override
  String inVan(String qty) {
    return '$qty in van';
  }

  @override
  String get stockZero => 'Out of stock';

  @override
  String get stockLow => 'Low';

  @override
  String get stockOk => 'In stock';

  @override
  String outOfStock(String name) {
    return '$name is out of stock in the van.';
  }

  @override
  String stockBlocked(String qty) {
    return 'Not enough stock in the van. Available: $qty.';
  }

  @override
  String get basketOverStock =>
      'Some quantities are more than the van holds. Reduce them to continue.';

  @override
  String inBasketQty(String qty) {
    return '$qty in basket';
  }

  @override
  String lastSoldQty(String qty, String uom) {
    return 'Last: $qty $uom';
  }

  @override
  String get unitOfMeasure => 'Unit of measure';

  @override
  String maxAvailable(String qty) {
    return 'Max available: $qty';
  }

  @override
  String get scanProduct => 'Scan product';

  @override
  String scanAdded(String name, String uom, String qty) {
    return '$name · $uom · qty $qty';
  }

  @override
  String scanDone(String count) {
    return 'Done ($count items)';
  }

  @override
  String unknownBarcode(String code) {
    return 'Unknown code: $code';
  }

  @override
  String get clearBasket => 'Clear basket';

  @override
  String get clearBasketConfirm => 'Remove all lines from the basket?';

  @override
  String get basketEmptyTitle => 'The basket is empty';

  @override
  String get basketEmptyMessage =>
      'Add products from the catalog or scan their barcode.';

  @override
  String get addDiscount => 'Add discount';

  @override
  String discountValue(String value) {
    return 'Discount $value%';
  }

  @override
  String get discountPercent => 'Discount (%)';

  @override
  String discountMax(String max) {
    return 'At most $max%';
  }

  @override
  String get discountTooHigh => 'The discount is above the allowed maximum.';

  @override
  String get priceEditNotAllowed => 'Editing prices is not allowed.';

  @override
  String get checkout => 'Checkout';

  @override
  String get confirmBooking => 'Confirm order';

  @override
  String get confirmSale => 'Confirm sale';

  @override
  String get totalToPay => 'Total to pay';

  @override
  String totalBreakdown(String untaxed, String tax) {
    return '$untaxed + tax $tax';
  }

  @override
  String get payFullCash => 'Full cash';

  @override
  String get payOnCredit => 'On credit';

  @override
  String get fillRemaining => 'Fill the remaining amount';

  @override
  String get paidNow => 'Paid now';

  @override
  String get pdcAmount => 'Post-dated check';

  @override
  String get onCredit => 'On credit';

  @override
  String get changeToGive => 'Change to give';

  @override
  String get balanceBefore => 'Balance before';

  @override
  String get balanceAfterSale => 'Balance after this sale';

  @override
  String get creditBlockedTitle => 'Credit not allowed';

  @override
  String get creditBlockedCashHint =>
      'The customer can still pay in cash or by another mode.';

  @override
  String get creditWarningTitle => 'Credit warning';

  @override
  String get creditWarningConfirm =>
      'The sale is recorded and your supervisor will be told. Continue?';

  @override
  String get confirmAnyway => 'Continue anyway';

  @override
  String get creditReasonDisabled =>
      'Credit sales are switched off by your company.';

  @override
  String get creditReasonCashOnly => 'This customer is cash only.';

  @override
  String get creditReasonBlocked => 'This customer is blocked.';

  @override
  String get creditReasonOverdue =>
      'The customer has invoices overdue for too long.';

  @override
  String get creditReasonLimit => 'The credit limit would be exceeded.';

  @override
  String get paymentsExceedTotal => 'The payments are more than the total.';

  @override
  String get customerSignatureRequired => 'Customer signature required';

  @override
  String get signatureRequiredForSale => 'The customer must sign this sale.';

  @override
  String get signatureSaved => 'Signature saved';

  @override
  String get pdcTitle => 'Post-dated check';

  @override
  String get pdcExplain =>
      'The check is not cash: the invoice stays open until the check clears.';

  @override
  String get pdcDetailsMissing => 'Check details missing';

  @override
  String get pdcAddDetails => 'Check details';

  @override
  String get pdcCheckNumberRequired => 'Enter the check number and date.';

  @override
  String get pdcPhotoRequired => 'Take a photo of the check.';

  @override
  String get pdcNotCashHint => 'Post-dated checks are not counted as cash.';

  @override
  String get checkNumber => 'Check no.';

  @override
  String get bankName => 'Bank';

  @override
  String get checkDate => 'Check date';

  @override
  String get checkPhoto => 'Photo of the check';

  @override
  String get returnBasket => 'Return';

  @override
  String get returnEmptyTitle => 'Nothing to return yet';

  @override
  String get returnEmptyMessage =>
      'Add the products the customer gives back. Tip: use Last sold to pick from earlier sales.';

  @override
  String get returnReason => 'Reason';

  @override
  String get returnReasonRequired => 'Choose a reason for every line.';

  @override
  String get returnPhotoRequired => 'A photo is required for this reason.';

  @override
  String get returnPhotoRequiredLabel => 'Photo (required)';

  @override
  String get returnGoesToVan => 'Goes back to the van stock';

  @override
  String get returnGoesToQuarantine =>
      'Damaged: goes to quarantine, not to the van';

  @override
  String get returnGoesToQuarantineExpired =>
      'Expired: goes to quarantine, not to the van';

  @override
  String get expiryDate => 'Expiry date';

  @override
  String get returnSettlement => 'How is the customer compensated?';

  @override
  String get creditNote => 'Credit note';

  @override
  String get cashRefund => 'Cash refund';

  @override
  String get creditNoteHint =>
      'The amount is deducted from the customer balance.';

  @override
  String get cashRefundHint =>
      'You give the money back from your cash; it is deducted from the expected cash.';

  @override
  String get returnTotal => 'Return total';

  @override
  String get confirmReturn => 'Confirm return';

  @override
  String get totalDue => 'Total due';

  @override
  String get paymentMode => 'Payment mode';

  @override
  String get amountReceived => 'Amount received';

  @override
  String get payAll => 'Pay everything';

  @override
  String get allocateTo => 'Apply to';

  @override
  String get oldestFirst => 'Oldest first';

  @override
  String get chooseInvoices => 'Choose invoices';

  @override
  String get noOpenInvoicesToCollect =>
      'This customer has no open invoice. The payment is kept as customer credit.';

  @override
  String unallocatedCredit(String amount) {
    return '$amount stays as customer credit.';
  }

  @override
  String balanceAfterPayment(String amount) {
    return 'Balance after this payment: $amount';
  }

  @override
  String get recordPayment => 'Record payment';

  @override
  String get modeCash => 'Cash';

  @override
  String get modeDigital => 'Digital';

  @override
  String get modePdc => 'Post-dated checks';

  @override
  String get loads => 'Loads';

  @override
  String get noLoadsTitle => 'No loads';

  @override
  String get noLoadsMessage =>
      'When the warehouse loads your van, the load shows up here.';

  @override
  String get loadPending => 'Waiting';

  @override
  String get loadAccepted => 'Accepted';

  @override
  String get loadDisputed => 'Disputed';

  @override
  String loadLines(String count) {
    return '$count lines';
  }

  @override
  String get loadReviewHint =>
      'Count what is really in the van. Change the received quantity where it differs.';

  @override
  String get markAllCorrect => 'All correct';

  @override
  String expectedQty(String qty) {
    return 'Expected: $qty';
  }

  @override
  String differenceQty(String qty) {
    return 'Difference $qty';
  }

  @override
  String loadDifferences(String count) {
    return '$count differences';
  }

  @override
  String get loadDifferencesHint =>
      'The load will be accepted as disputed and your supervisor will check it.';

  @override
  String get acceptLoad => 'Accept load';

  @override
  String get acceptWithDifferences => 'Accept with differences';

  @override
  String get signToAccept => 'Sign to accept the load';

  @override
  String get loadSignatureRequired =>
      'Your signature is required to accept the load.';

  @override
  String get loadAcceptedOk => 'Load accepted. The stock is updated.';

  @override
  String get loadAcceptedDisputed =>
      'Load accepted with differences. Your supervisor will check it.';

  @override
  String get vanStock => 'Van stock';

  @override
  String get filterInStock => 'In stock';

  @override
  String get filterLow => 'Low';

  @override
  String get filterZero => 'Out';

  @override
  String get stockSkus => 'Products in van';

  @override
  String get stockValue => 'Stock value';

  @override
  String get stepSummary => 'Summary';

  @override
  String get stepCount => 'Stock';

  @override
  String get stepCash => 'Cash';

  @override
  String get stepSign => 'Sign';

  @override
  String get summarySales => 'Sales of the day';

  @override
  String get summaryVisits => 'Visits finished';

  @override
  String get summaryCollected => 'Collected';

  @override
  String get creditGiven => 'Credit given';

  @override
  String get cashRefunds => 'Cash refunds';

  @override
  String get expectedCash => 'Expected cash';

  @override
  String expectedCashBreakdown(String cash, String refunds) {
    return 'Cash received $cash, refunds $refunds';
  }

  @override
  String settlementUnsynced(String count) {
    return '$count documents are not sent to the server yet. They will be sent with the settlement.';
  }

  @override
  String countProgress(String done, String total) {
    return '$done of $total counted';
  }

  @override
  String get fillExpected => 'Same as expected';

  @override
  String get counted => 'Counted';

  @override
  String countScanned(String name) {
    return '$name +1';
  }

  @override
  String get countIncomplete => 'Count every product before submitting.';

  @override
  String get countNothingTitle => 'No stock to count';

  @override
  String get countNothingMessage =>
      'The van is empty and nothing was sold today.';

  @override
  String stockVarianceShort(String value) {
    return 'Short: $value';
  }

  @override
  String stockVarianceOver(String value) {
    return 'Over: $value';
  }

  @override
  String get stockVarianceNet => 'Stock variance';

  @override
  String get stockLinesCounted => 'Lines counted';

  @override
  String get cashHandedOver => 'Cash handed over';

  @override
  String get cashVariance => 'Cash variance';

  @override
  String get cashVarianceNone => 'Cash matches';

  @override
  String get cashVarianceShort => 'Cash is short';

  @override
  String get cashVarianceOver => 'Cash is over';

  @override
  String get denominationCounter => 'Count the notes and coins';

  @override
  String get settlementReview => 'Review';

  @override
  String get enforceEmptyVanInfo =>
      'Your company empties the van at the end of the day: the unsold stock is transferred back to the warehouse by your supervisor.';

  @override
  String get signToSubmit => 'Sign to submit';

  @override
  String get settlementLockHint =>
      'After you submit, new sales are blocked until tomorrow, unless your supervisor rejects the settlement.';

  @override
  String get submitSettlement => 'Submit settlement';

  @override
  String get submitSettlementTitle => 'Submit the settlement?';

  @override
  String get submitSettlementConfirm => 'The day will be closed on this phone.';

  @override
  String get settlementSubmitted => 'Submitted';

  @override
  String get settlementSubmittedMessage =>
      'Your supervisor has your settlement and will approve it.';

  @override
  String get settlementApproved => 'Approved';

  @override
  String get settlementApprovedMessage =>
      'The supervisor approved your settlement. Well done.';

  @override
  String get settlementRejectedMessage =>
      'The supervisor rejected the settlement. The day is open again: fix it and submit again.';

  @override
  String get settlementWaitingSync => 'Waiting to be sent';

  @override
  String get settlementWaitingSyncMessage =>
      'The settlement is saved and will be sent as soon as there is a connection.';

  @override
  String get settlementNumber => 'Settlement';

  @override
  String get supervisorNote => 'Supervisor note';

  @override
  String get filterSales => 'Sales';

  @override
  String get filterReturns => 'Returns';

  @override
  String get filterCollections => 'Collections';

  @override
  String get filterUnsynced => 'Not sent';

  @override
  String get noReceiptsTitle => 'No receipts yet';

  @override
  String get noReceiptsMessage =>
      'Sales, returns and collections you make appear here.';

  @override
  String get docSale => 'Sale';

  @override
  String get docBooking => 'Booking';

  @override
  String get docReturn => 'Return';

  @override
  String get docCollection => 'Collection';

  @override
  String get statusSynced => 'Sent';

  @override
  String get statusWaitingToSync => 'Waiting to send';

  @override
  String invoiceNumberValue(String number) {
    return 'Invoice no. $number';
  }

  @override
  String get shareAsImage => 'Share as image';

  @override
  String get shareAsPdf => 'Share as PDF';

  @override
  String printing(String device) {
    return 'Printing on $device…';
  }

  @override
  String printedOk(String device) {
    return 'Printed on $device';
  }

  @override
  String get printFailed => 'Printing failed';

  @override
  String get printerSettings => 'Printer';

  @override
  String get printErrBluetoothOff =>
      'Bluetooth is switched off. Turn it on and try again.';

  @override
  String get printErrPermission =>
      'The app may not use Bluetooth. Allow Bluetooth (nearby devices) in the phone settings.';

  @override
  String get printErrNoPrinter =>
      'No printer chosen. Choose one in Settings > Printer.';

  @override
  String get printErrOutOfRange =>
      'The printer is out of range or switched off.';

  @override
  String get printErrConnect =>
      'Could not connect to the printer. Check that it is on, paired and close.';

  @override
  String get printErrWrite =>
      'The connection to the printer was lost while printing.';

  @override
  String get printErrPaper => 'The printer is out of paper.';

  @override
  String get printErrUnsupported =>
      'This device cannot print over Bluetooth. Use Share instead.';

  @override
  String get printErrUnknown =>
      'Printing failed. Try again or share the receipt.';

  @override
  String get noPrinterChosen => 'No printer chosen';

  @override
  String get printerConnected => 'Connected';

  @override
  String get printerNotConnected => 'Not connected';

  @override
  String get printerReady => 'The printer is ready.';

  @override
  String get testPrint => 'Test print';

  @override
  String get testPrintSent => 'Test page sent to the printer.';

  @override
  String get removePrinter => 'Remove printer';

  @override
  String get paperWidth => 'Paper';

  @override
  String get paper58 => '58 mm (2 inch)';

  @override
  String get paper80 => '80 mm (3 inch)';

  @override
  String get printMode => 'Print mode';

  @override
  String get printModeRaster => 'Image (Arabic and logo)';

  @override
  String get printModeText => 'Text (fastest)';

  @override
  String get printModeRasterHint =>
      'The receipt is drawn as an image: Arabic, the logo and the QR code print correctly. A little slower.';

  @override
  String get printModeTextHint =>
      'Plain printer text, Latin letters only. Fastest, no logo, no Arabic.';

  @override
  String get copies => 'Copies';

  @override
  String get autoPrintAfterSale => 'Print after each sale';

  @override
  String get autoPrintHint => 'Prints at once when a printer is set up.';

  @override
  String get openCashDrawer => 'Open the cash drawer';

  @override
  String get availablePrinters => 'Printers';

  @override
  String get scanForPrinters => 'Search';

  @override
  String get noPrintersFound =>
      'No printer found. Pair it in the phone\'s Bluetooth settings first, then search again.';

  @override
  String get printerHintAndroid =>
      'Android lists the printers paired in the phone\'s Bluetooth settings (classic Bluetooth, the type almost all portable printers use). Pair the printer there first.';

  @override
  String get printerHintIos =>
      'iPhone can only talk to Bluetooth Low Energy (BLE) printers. Most portable ESC/POS printers use classic Bluetooth and cannot be used from an iPhone: use a BLE model, or share the receipt as PDF.';

  @override
  String get fakePrinter => 'Fake printer (debug)';

  @override
  String get printingSection => 'Printing';

  @override
  String get newCustomer => 'New customer';

  @override
  String get customerCreatedLocally =>
      'Customer saved. It will be sent to the server.';

  @override
  String get shopLocationCaptured => 'Shop position captured';

  @override
  String get shopPhoto => 'Photo of the shop';

  @override
  String get newCustomerCashOnlyHint =>
      'New customers start as cash only and are approved by your supervisor.';

  @override
  String get opVisitStart => 'Visit start';

  @override
  String get opVisitEnd => 'Visit end';

  @override
  String get opVanSale => 'Van sale';

  @override
  String get opBooking => 'Order booking';

  @override
  String get opReturn => 'Return';

  @override
  String get opPayment => 'Payment';

  @override
  String get opLoadAccept => 'Load acceptance';

  @override
  String get opSettlement => 'Settlement';

  @override
  String get opCustomerCreate => 'New customer';

  @override
  String get codePeriodClosed => 'The accounting period is closed.';

  @override
  String get codeSettlementClosed => 'The day was already settled.';

  @override
  String get discardConfirm => 'Discard this item?';

  @override
  String get discardHappenedTitle => 'This already happened';

  @override
  String get discardHappenedMessage =>
      'Discarding removes its effect on stock, balance and cash on this phone, but the goods or money are already with the customer. Only discard when your supervisor told you to.';

  @override
  String get discardUnderstand => 'I understand, discard it';
}
