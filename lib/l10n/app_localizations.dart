import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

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
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Van Sales'**
  String get appName;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @discard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discard;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get loading;

  /// No description provided for @none.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get none;

  /// No description provided for @optional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get optional;

  /// No description provided for @required.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get required;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get somethingWentWrong;

  /// No description provided for @trackingNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Van Sales is sharing your location'**
  String get trackingNotificationTitle;

  /// No description provided for @trackingNotificationText.
  ///
  /// In en, this message translates to:
  /// **'Your route is shared with your supervisor while you work.'**
  String get trackingNotificationText;

  /// No description provided for @sessionExpiredNotice.
  ///
  /// In en, this message translates to:
  /// **'Your session expired. Sign in again; your pending changes are kept.'**
  String get sessionExpiredNotice;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @tomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get tomorrow;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @distanceMeters.
  ///
  /// In en, this message translates to:
  /// **'{value} m'**
  String distanceMeters(String value);

  /// No description provided for @distanceKilometers.
  ///
  /// In en, this message translates to:
  /// **'{value} km'**
  String distanceKilometers(String value);

  /// No description provided for @durationMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count} min'**
  String durationMinutes(int count);

  /// No description provided for @durationHours.
  ///
  /// In en, this message translates to:
  /// **'{count} h'**
  String durationHours(int count);

  /// No description provided for @durationHoursMinutes.
  ///
  /// In en, this message translates to:
  /// **'{hours} h {minutes} min'**
  String durationHoursMinutes(int hours, int minutes);

  /// No description provided for @justNow.
  ///
  /// In en, this message translates to:
  /// **'just now'**
  String get justNow;

  /// No description provided for @minutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} min ago'**
  String minutesAgo(int count);

  /// No description provided for @hoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} h ago'**
  String hoursAgo(int count);

  /// No description provided for @daysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} d ago'**
  String daysAgo(int count);

  /// No description provided for @online.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get online;

  /// No description provided for @offline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get offline;

  /// No description provided for @offlinePending.
  ///
  /// In en, this message translates to:
  /// **'Offline · {count, plural, =1{1 pending} other{{count} pending}}'**
  String offlinePending(int count);

  /// No description provided for @pendingChanges.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 to send} other{{count} to send}}'**
  String pendingChanges(int count);

  /// No description provided for @syncing.
  ///
  /// In en, this message translates to:
  /// **'Syncing…'**
  String get syncing;

  /// No description provided for @syncFailed.
  ///
  /// In en, this message translates to:
  /// **'Sync failed'**
  String get syncFailed;

  /// No description provided for @syncDone.
  ///
  /// In en, this message translates to:
  /// **'Synced'**
  String get syncDone;

  /// No description provided for @syncIssuesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 sync issue} other{{count} sync issues}}'**
  String syncIssuesCount(int count);

  /// No description provided for @syncStatusTitle.
  ///
  /// In en, this message translates to:
  /// **'Synchronisation'**
  String get syncStatusTitle;

  /// No description provided for @connection.
  ///
  /// In en, this message translates to:
  /// **'Connection'**
  String get connection;

  /// No description provided for @waitingToSend.
  ///
  /// In en, this message translates to:
  /// **'Waiting to be sent'**
  String get waitingToSend;

  /// No description provided for @lastSync.
  ///
  /// In en, this message translates to:
  /// **'Last sync'**
  String get lastSync;

  /// No description provided for @never.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get never;

  /// No description provided for @lastError.
  ///
  /// In en, this message translates to:
  /// **'Last error'**
  String get lastError;

  /// No description provided for @syncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get syncNow;

  /// No description provided for @call.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get call;

  /// No description provided for @whatsapp.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp'**
  String get whatsapp;

  /// No description provided for @sms.
  ///
  /// In en, this message translates to:
  /// **'SMS'**
  String get sms;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @navigate.
  ///
  /// In en, this message translates to:
  /// **'Navigate'**
  String get navigate;

  /// No description provided for @navigateWith.
  ///
  /// In en, this message translates to:
  /// **'Navigate with'**
  String get navigateWith;

  /// No description provided for @noCoordinates.
  ///
  /// In en, this message translates to:
  /// **'This customer has no map position.'**
  String get noCoordinates;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notes;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @signature.
  ///
  /// In en, this message translates to:
  /// **'Signature'**
  String get signature;

  /// No description provided for @signHere.
  ///
  /// In en, this message translates to:
  /// **'Sign here'**
  String get signHere;

  /// No description provided for @signatureInstruction.
  ///
  /// In en, this message translates to:
  /// **'Ask the customer to sign with a finger.'**
  String get signatureInstruction;

  /// No description provided for @signerName.
  ///
  /// In en, this message translates to:
  /// **'Name of the signer'**
  String get signerName;

  /// No description provided for @signerNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter the name of the signer.'**
  String get signerNameRequired;

  /// No description provided for @signatureEmpty.
  ///
  /// In en, this message translates to:
  /// **'Please sign first.'**
  String get signatureEmpty;

  /// No description provided for @saveSignature.
  ///
  /// In en, this message translates to:
  /// **'Save signature'**
  String get saveSignature;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @scan.
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get scan;

  /// No description provided for @enterCodeManually.
  ///
  /// In en, this message translates to:
  /// **'Enter a code manually'**
  String get enterCodeManually;

  /// No description provided for @torch.
  ///
  /// In en, this message translates to:
  /// **'Torch'**
  String get torch;

  /// No description provided for @cameraUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The camera is not available. Type the code below or search the catalog.'**
  String get cameraUnavailable;

  /// No description provided for @takePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take photo'**
  String get takePhoto;

  /// No description provided for @chooseFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get chooseFromGallery;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in with your salesman account'**
  String get loginSubtitle;

  /// No description provided for @serverAddress.
  ///
  /// In en, this message translates to:
  /// **'Server address'**
  String get serverAddress;

  /// No description provided for @serverAddressInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid address, e.g. https://odoo.example.com'**
  String get serverAddressInvalid;

  /// No description provided for @loginField.
  ///
  /// In en, this message translates to:
  /// **'Email or login'**
  String get loginField;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @loginInvalid.
  ///
  /// In en, this message translates to:
  /// **'Wrong login or password.'**
  String get loginInvalid;

  /// No description provided for @loginNetworkError.
  ///
  /// In en, this message translates to:
  /// **'Cannot reach the server. Check the address and your connection.'**
  String get loginNetworkError;

  /// No description provided for @loginTimeout.
  ///
  /// In en, this message translates to:
  /// **'The server did not answer in time. Try again.'**
  String get loginTimeout;

  /// No description provided for @loginServerNotFound.
  ///
  /// In en, this message translates to:
  /// **'This address is not a Van Sales server.'**
  String get loginServerNotFound;

  /// No description provided for @settingsGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get settingsGeneral;

  /// No description provided for @settingsSync.
  ///
  /// In en, this message translates to:
  /// **'Synchronisation'**
  String get settingsSync;

  /// No description provided for @settingsData.
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get settingsData;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'Same as phone'**
  String get languageSystem;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @neverSynced.
  ///
  /// In en, this message translates to:
  /// **'Not synced yet'**
  String get neverSynced;

  /// No description provided for @lastSyncAt.
  ///
  /// In en, this message translates to:
  /// **'Last sync: {date}'**
  String lastSyncAt(String date);

  /// No description provided for @syncIssues.
  ///
  /// In en, this message translates to:
  /// **'Sync issues'**
  String get syncIssues;

  /// No description provided for @waitingChanges.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Nothing waiting to be sent} =1{1 change waiting to be sent} other{{count} changes waiting to be sent}}'**
  String waitingChanges(int count);

  /// No description provided for @tracking.
  ///
  /// In en, this message translates to:
  /// **'Location tracking'**
  String get tracking;

  /// No description provided for @trackingDiagnostics.
  ///
  /// In en, this message translates to:
  /// **'Tracking diagnostics'**
  String get trackingDiagnostics;

  /// No description provided for @trackingModeOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get trackingModeOff;

  /// No description provided for @trackingModeOnJob.
  ///
  /// In en, this message translates to:
  /// **'Only during visits'**
  String get trackingModeOnJob;

  /// No description provided for @trackingModeOnShift.
  ///
  /// In en, this message translates to:
  /// **'During work hours'**
  String get trackingModeOnShift;

  /// No description provided for @clearLocalData.
  ///
  /// In en, this message translates to:
  /// **'Clear local data'**
  String get clearLocalData;

  /// No description provided for @clearLocalDataHint.
  ///
  /// In en, this message translates to:
  /// **'Removes customers, products, receipts and the stock stored on this phone'**
  String get clearLocalDataHint;

  /// No description provided for @clearLocalDataConfirm.
  ///
  /// In en, this message translates to:
  /// **'All data stored on this phone will be deleted and downloaded again. Continue?'**
  String get clearLocalDataConfirm;

  /// No description provided for @clearLocalDataBlocked.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 change has not been sent to the server yet.} other{{count} changes have not been sent to the server yet.}} Clearing now deletes them for good.'**
  String clearLocalDataBlocked(int count);

  /// No description provided for @clearAnyway.
  ///
  /// In en, this message translates to:
  /// **'Delete anyway'**
  String get clearAnyway;

  /// No description provided for @localDataCleared.
  ///
  /// In en, this message translates to:
  /// **'Local data cleared.'**
  String get localDataCleared;

  /// No description provided for @debugSection.
  ///
  /// In en, this message translates to:
  /// **'Developer'**
  String get debugSection;

  /// No description provided for @simulateOffline.
  ///
  /// In en, this message translates to:
  /// **'Simulate offline'**
  String get simulateOffline;

  /// No description provided for @simulateOfflineHint.
  ///
  /// In en, this message translates to:
  /// **'Debug builds only: every request fails like a lost connection'**
  String get simulateOfflineHint;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @appVersion.
  ///
  /// In en, this message translates to:
  /// **'App version'**
  String get appVersion;

  /// No description provided for @server.
  ///
  /// In en, this message translates to:
  /// **'Server'**
  String get server;

  /// No description provided for @openSourceLicenses.
  ///
  /// In en, this message translates to:
  /// **'Open source licences'**
  String get openSourceLicenses;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @signOutConfirm.
  ///
  /// In en, this message translates to:
  /// **'Sign out and remove the data stored on this phone?'**
  String get signOutConfirm;

  /// No description provided for @signOutPendingWarning.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 change has not been sent yet.} other{{count} changes have not been sent yet.}} Signing out deletes them. Sync first if you can.'**
  String signOutPendingWarning(int count);

  /// No description provided for @signOutAnyway.
  ///
  /// In en, this message translates to:
  /// **'Sign out anyway'**
  String get signOutAnyway;

  /// No description provided for @noSyncIssues.
  ///
  /// In en, this message translates to:
  /// **'No sync issues'**
  String get noSyncIssues;

  /// No description provided for @noSyncIssuesMessage.
  ///
  /// In en, this message translates to:
  /// **'Everything you did on this phone was accepted by the server.'**
  String get noSyncIssuesMessage;

  /// No description provided for @syncIssuesIntro.
  ///
  /// In en, this message translates to:
  /// **'The server did not accept these items. Retry them, or discard them. Discarding a sale or payment that already happened removes its effect on stock, balance and cash.'**
  String get syncIssuesIntro;

  /// No description provided for @statusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get statusRejected;

  /// No description provided for @statusConflict.
  ///
  /// In en, this message translates to:
  /// **'Conflict'**
  String get statusConflict;

  /// No description provided for @issueRecorded.
  ///
  /// In en, this message translates to:
  /// **'Done on the phone at {date}'**
  String issueRecorded(String date);

  /// No description provided for @codeNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'Not allowed.'**
  String get codeNotAllowed;

  /// No description provided for @codeNotFound.
  ///
  /// In en, this message translates to:
  /// **'Not found on the server.'**
  String get codeNotFound;

  /// No description provided for @codeInvalidPayload.
  ///
  /// In en, this message translates to:
  /// **'The server could not read this change.'**
  String get codeInvalidPayload;

  /// No description provided for @codeTooManyAttempts.
  ///
  /// In en, this message translates to:
  /// **'Failed too many times.'**
  String get codeTooManyAttempts;

  /// No description provided for @trackingStatus.
  ///
  /// In en, this message translates to:
  /// **'Tracking'**
  String get trackingStatus;

  /// No description provided for @trackingRunning.
  ///
  /// In en, this message translates to:
  /// **'Tracking is running'**
  String get trackingRunning;

  /// No description provided for @trackingStopped.
  ///
  /// In en, this message translates to:
  /// **'Tracking is not running'**
  String get trackingStopped;

  /// No description provided for @trackingRecording.
  ///
  /// In en, this message translates to:
  /// **'Points are stored and sent to your supervisor'**
  String get trackingRecording;

  /// No description provided for @trackingIdleOff.
  ///
  /// In en, this message translates to:
  /// **'Tracking is switched off by your company.'**
  String get trackingIdleOff;

  /// No description provided for @trackingIdleOutsideHours.
  ///
  /// In en, this message translates to:
  /// **'Outside of work hours.'**
  String get trackingIdleOutsideHours;

  /// No description provided for @trackingIdleNoPermission.
  ///
  /// In en, this message translates to:
  /// **'Location permission is missing.'**
  String get trackingIdleNoPermission;

  /// No description provided for @trackingIdleServiceOff.
  ///
  /// In en, this message translates to:
  /// **'Location services are switched off on the phone.'**
  String get trackingIdleServiceOff;

  /// No description provided for @trackingIdleSignedOut.
  ///
  /// In en, this message translates to:
  /// **'Sign in to start.'**
  String get trackingIdleSignedOut;

  /// No description provided for @trackingMode.
  ///
  /// In en, this message translates to:
  /// **'Mode'**
  String get trackingMode;

  /// No description provided for @workHours.
  ///
  /// In en, this message translates to:
  /// **'Work hours'**
  String get workHours;

  /// No description provided for @trackingIntervals.
  ///
  /// In en, this message translates to:
  /// **'Interval (moving / still)'**
  String get trackingIntervals;

  /// No description provided for @trackingIntervalsValue.
  ///
  /// In en, this message translates to:
  /// **'{moving} s / {idle} s'**
  String trackingIntervalsValue(int moving, int idle);

  /// No description provided for @locationPermission.
  ///
  /// In en, this message translates to:
  /// **'Location permission'**
  String get locationPermission;

  /// No description provided for @accessAlways.
  ///
  /// In en, this message translates to:
  /// **'Always'**
  String get accessAlways;

  /// No description provided for @accessWhileInUse.
  ///
  /// In en, this message translates to:
  /// **'While using the app'**
  String get accessWhileInUse;

  /// No description provided for @accessDenied.
  ///
  /// In en, this message translates to:
  /// **'Denied'**
  String get accessDenied;

  /// No description provided for @accessDeniedForever.
  ///
  /// In en, this message translates to:
  /// **'Denied (change in phone settings)'**
  String get accessDeniedForever;

  /// No description provided for @accessServiceDisabled.
  ///
  /// In en, this message translates to:
  /// **'Location services off'**
  String get accessServiceDisabled;

  /// No description provided for @accessNotDetermined.
  ///
  /// In en, this message translates to:
  /// **'Not asked yet'**
  String get accessNotDetermined;

  /// No description provided for @battery.
  ///
  /// In en, this message translates to:
  /// **'Battery'**
  String get battery;

  /// No description provided for @lowBatteryMode.
  ///
  /// In en, this message translates to:
  /// **'low battery mode'**
  String get lowBatteryMode;

  /// No description provided for @lastFix.
  ///
  /// In en, this message translates to:
  /// **'Last position'**
  String get lastFix;

  /// No description provided for @lastPointStored.
  ///
  /// In en, this message translates to:
  /// **'Last point stored'**
  String get lastPointStored;

  /// No description provided for @pointsQueued.
  ///
  /// In en, this message translates to:
  /// **'Points waiting to be sent'**
  String get pointsQueued;

  /// No description provided for @lastSend.
  ///
  /// In en, this message translates to:
  /// **'Last upload'**
  String get lastSend;

  /// No description provided for @sendNow.
  ///
  /// In en, this message translates to:
  /// **'Send now'**
  String get sendNow;

  /// No description provided for @trackingSent.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Nothing to send} =1{1 point sent} other{{count} points sent}}'**
  String trackingSent(int count);

  /// No description provided for @enableLocation.
  ///
  /// In en, this message translates to:
  /// **'Allow location access'**
  String get enableLocation;

  /// No description provided for @privacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get privacy;

  /// No description provided for @locationRationaleTitle.
  ///
  /// In en, this message translates to:
  /// **'Share your location while you work'**
  String get locationRationaleTitle;

  /// No description provided for @locationRationaleBody.
  ///
  /// In en, this message translates to:
  /// **'Van Sales uses your location to check that you are at the customer before a visit and so your supervisor can follow the route.'**
  String get locationRationaleBody;

  /// No description provided for @locationAlwaysHint.
  ///
  /// In en, this message translates to:
  /// **'For tracking in the background choose “Always” when the phone asks.'**
  String get locationAlwaysHint;

  /// No description provided for @allowLocation.
  ///
  /// In en, this message translates to:
  /// **'Allow location'**
  String get allowLocation;

  /// No description provided for @notNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get notNow;

  /// No description provided for @locationDeniedMessage.
  ///
  /// In en, this message translates to:
  /// **'Location was not allowed. You can change this later in Settings.'**
  String get locationDeniedMessage;

  /// No description provided for @locationBlocked.
  ///
  /// In en, this message translates to:
  /// **'Location is blocked for this app. Open the phone settings to allow it.'**
  String get locationBlocked;

  /// No description provided for @offlineRefreshHint.
  ///
  /// In en, this message translates to:
  /// **'You are offline. Changes are saved and will be sent when the connection is back.'**
  String get offlineRefreshHint;

  /// No description provided for @locationReasonNavigate.
  ///
  /// In en, this message translates to:
  /// **'Directions and distance to every customer'**
  String get locationReasonNavigate;

  /// No description provided for @loginNoVan.
  ///
  /// In en, this message translates to:
  /// **'No van is assigned to this account. Ask your supervisor.'**
  String get loginNoVan;

  /// No description provided for @loginNotSalesman.
  ///
  /// In en, this message translates to:
  /// **'This account is not a van salesman.'**
  String get loginNotSalesman;

  /// No description provided for @trackingIdleNoVisit.
  ///
  /// In en, this message translates to:
  /// **'Waiting for a visit to start.'**
  String get trackingIdleNoVisit;

  /// No description provided for @locationReasonVisits.
  ///
  /// In en, this message translates to:
  /// **'Check that you are at the customer when a visit starts'**
  String get locationReasonVisits;

  /// No description provided for @locationReasonRoute.
  ///
  /// In en, this message translates to:
  /// **'Let your supervisor follow the route on the map'**
  String get locationReasonRoute;

  /// No description provided for @noticeSyncIssue.
  ///
  /// In en, this message translates to:
  /// **'Something could not be sent. See Settings > Sync issues.'**
  String get noticeSyncIssue;

  /// No description provided for @noticeFlagged.
  ///
  /// In en, this message translates to:
  /// **'The server flagged a document for your supervisor (price, stock or credit).'**
  String get noticeFlagged;

  /// No description provided for @noticeLoadReady.
  ///
  /// In en, this message translates to:
  /// **'A new load is waiting for you.'**
  String get noticeLoadReady;

  /// No description provided for @tabToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get tabToday;

  /// No description provided for @tabRoute.
  ///
  /// In en, this message translates to:
  /// **'Route'**
  String get tabRoute;

  /// No description provided for @tabStock.
  ///
  /// In en, this message translates to:
  /// **'Stock'**
  String get tabStock;

  /// No description provided for @tabReceipts.
  ///
  /// In en, this message translates to:
  /// **'Receipts'**
  String get tabReceipts;

  /// No description provided for @greeting.
  ///
  /// In en, this message translates to:
  /// **'Hello, {name}'**
  String greeting(String name);

  /// No description provided for @open.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get open;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone;

  /// No description provided for @street.
  ///
  /// In en, this message translates to:
  /// **'Street'**
  String get street;

  /// No description provided for @city.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get city;

  /// No description provided for @photo.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get photo;

  /// No description provided for @quantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get quantity;

  /// No description provided for @sign.
  ///
  /// In en, this message translates to:
  /// **'Sign'**
  String get sign;

  /// No description provided for @redo.
  ///
  /// In en, this message translates to:
  /// **'Redo'**
  String get redo;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @choose.
  ///
  /// In en, this message translates to:
  /// **'Choose'**
  String get choose;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @tax.
  ///
  /// In en, this message translates to:
  /// **'Tax'**
  String get tax;

  /// No description provided for @untaxed.
  ///
  /// In en, this message translates to:
  /// **'Untaxed'**
  String get untaxed;

  /// No description provided for @unitPrice.
  ///
  /// In en, this message translates to:
  /// **'Unit price'**
  String get unitPrice;

  /// No description provided for @lineTotal.
  ///
  /// In en, this message translates to:
  /// **'Line total'**
  String get lineTotal;

  /// No description provided for @noteOptional.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get noteOptional;

  /// No description provided for @reference.
  ///
  /// In en, this message translates to:
  /// **'Reference'**
  String get reference;

  /// No description provided for @referenceRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter the payment reference.'**
  String get referenceRequired;

  /// No description provided for @openSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get openSettings;

  /// No description provided for @print.
  ///
  /// In en, this message translates to:
  /// **'Print'**
  String get print;

  /// No description provided for @reprint.
  ///
  /// In en, this message translates to:
  /// **'Reprint'**
  String get reprint;

  /// No description provided for @receipt.
  ///
  /// In en, this message translates to:
  /// **'Receipt'**
  String get receipt;

  /// No description provided for @receipts.
  ///
  /// In en, this message translates to:
  /// **'Receipts'**
  String get receipts;

  /// No description provided for @documentNotFound.
  ///
  /// In en, this message translates to:
  /// **'Document not found'**
  String get documentNotFound;

  /// No description provided for @customers.
  ///
  /// In en, this message translates to:
  /// **'Customers'**
  String get customers;

  /// No description provided for @customerName.
  ///
  /// In en, this message translates to:
  /// **'Customer name'**
  String get customerName;

  /// No description provided for @customerNotFound.
  ///
  /// In en, this message translates to:
  /// **'Customer not found'**
  String get customerNotFound;

  /// No description provided for @searchCustomers.
  ///
  /// In en, this message translates to:
  /// **'Search customers'**
  String get searchCustomers;

  /// No description provided for @searchProducts.
  ///
  /// In en, this message translates to:
  /// **'Search name, code or barcode'**
  String get searchProducts;

  /// No description provided for @searchReceipts.
  ///
  /// In en, this message translates to:
  /// **'Search receipts'**
  String get searchReceipts;

  /// No description provided for @noCustomersFound.
  ///
  /// In en, this message translates to:
  /// **'No customer found'**
  String get noCustomersFound;

  /// No description provided for @noCustomersFoundHint.
  ///
  /// In en, this message translates to:
  /// **'Try another name, code or phone number.'**
  String get noCustomersFoundHint;

  /// No description provided for @onTodaysRoute.
  ///
  /// In en, this message translates to:
  /// **'On today\'s route'**
  String get onTodaysRoute;

  /// No description provided for @chipAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get chipAll;

  /// No description provided for @chipLastSold.
  ///
  /// In en, this message translates to:
  /// **'Last sold'**
  String get chipLastSold;

  /// No description provided for @dayNotStarted.
  ///
  /// In en, this message translates to:
  /// **'Day not started'**
  String get dayNotStarted;

  /// No description provided for @dayNotStartedMessage.
  ///
  /// In en, this message translates to:
  /// **'Review your loads, then start the day.'**
  String get dayNotStartedMessage;

  /// No description provided for @dayOpen.
  ///
  /// In en, this message translates to:
  /// **'Day open'**
  String get dayOpen;

  /// No description provided for @dayOpenMessage.
  ///
  /// In en, this message translates to:
  /// **'Visit your customers. Everything works offline.'**
  String get dayOpenMessage;

  /// No description provided for @dayClosed.
  ///
  /// In en, this message translates to:
  /// **'Day closed'**
  String get dayClosed;

  /// No description provided for @dayClosedMessage.
  ///
  /// In en, this message translates to:
  /// **'The settlement was submitted. New sales are blocked until tomorrow.'**
  String get dayClosedMessage;

  /// No description provided for @dayClosedReadOnly.
  ///
  /// In en, this message translates to:
  /// **'The day is closed (settlement submitted): sales, returns and collections are blocked until tomorrow.'**
  String get dayClosedReadOnly;

  /// No description provided for @startDay.
  ///
  /// In en, this message translates to:
  /// **'Start the day'**
  String get startDay;

  /// No description provided for @endOfDay.
  ///
  /// In en, this message translates to:
  /// **'End of day'**
  String get endOfDay;

  /// No description provided for @viewSettlement.
  ///
  /// In en, this message translates to:
  /// **'View settlement'**
  String get viewSettlement;

  /// No description provided for @loadsWaitingTitle.
  ///
  /// In en, this message translates to:
  /// **'Loads waiting: {count}'**
  String loadsWaitingTitle(String count);

  /// No description provided for @loadsWaitingMessage.
  ///
  /// In en, this message translates to:
  /// **'The warehouse loaded your van. Check what you received and accept it.'**
  String get loadsWaitingMessage;

  /// No description provided for @reviewLoads.
  ///
  /// In en, this message translates to:
  /// **'Review loads'**
  String get reviewLoads;

  /// No description provided for @todaysRoute.
  ///
  /// In en, this message translates to:
  /// **'Today\'s route'**
  String get todaysRoute;

  /// No description provided for @visitsOf.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} visits'**
  String visitsOf(String done, String total);

  /// No description provided for @strikeRateValue.
  ///
  /// In en, this message translates to:
  /// **'Strike rate {value}'**
  String strikeRateValue(String value);

  /// No description provided for @kpiSales.
  ///
  /// In en, this message translates to:
  /// **'Sales ({count})'**
  String kpiSales(String count);

  /// No description provided for @kpiCollections.
  ///
  /// In en, this message translates to:
  /// **'Collected'**
  String get kpiCollections;

  /// No description provided for @kpiStrikeRate.
  ///
  /// In en, this message translates to:
  /// **'Strike rate'**
  String get kpiStrikeRate;

  /// No description provided for @kpiLinesPerCall.
  ///
  /// In en, this message translates to:
  /// **'Lines per call'**
  String get kpiLinesPerCall;

  /// No description provided for @kpiCreditGiven.
  ///
  /// In en, this message translates to:
  /// **'Credit given'**
  String get kpiCreditGiven;

  /// No description provided for @kpiVanStockValue.
  ///
  /// In en, this message translates to:
  /// **'Van stock value'**
  String get kpiVanStockValue;

  /// No description provided for @kpiReturns.
  ///
  /// In en, this message translates to:
  /// **'Returns ({count})'**
  String kpiReturns(String count);

  /// No description provided for @kpiBookings.
  ///
  /// In en, this message translates to:
  /// **'Bookings ({count})'**
  String kpiBookings(String count);

  /// No description provided for @routeMap.
  ///
  /// In en, this message translates to:
  /// **'Route map'**
  String get routeMap;

  /// No description provided for @unplannedVisit.
  ///
  /// In en, this message translates to:
  /// **'Unplanned visit'**
  String get unplannedVisit;

  /// No description provided for @startUnplannedVisit.
  ///
  /// In en, this message translates to:
  /// **'Start unplanned visit'**
  String get startUnplannedVisit;

  /// No description provided for @emptyRouteTitle.
  ///
  /// In en, this message translates to:
  /// **'No visits planned today'**
  String get emptyRouteTitle;

  /// No description provided for @emptyRouteMessage.
  ///
  /// In en, this message translates to:
  /// **'Pull down to refresh the plan.'**
  String get emptyRouteMessage;

  /// No description provided for @statusToVisit.
  ///
  /// In en, this message translates to:
  /// **'To visit'**
  String get statusToVisit;

  /// No description provided for @statusVisiting.
  ///
  /// In en, this message translates to:
  /// **'Visiting'**
  String get statusVisiting;

  /// No description provided for @statusVisited.
  ///
  /// In en, this message translates to:
  /// **'Visited'**
  String get statusVisited;

  /// No description provided for @statusNoSale.
  ///
  /// In en, this message translates to:
  /// **'No sale'**
  String get statusNoSale;

  /// No description provided for @statusClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get statusClosed;

  /// No description provided for @statusSkipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get statusSkipped;

  /// No description provided for @blockedShort.
  ///
  /// In en, this message translates to:
  /// **'Blocked'**
  String get blockedShort;

  /// No description provided for @balanceShort.
  ///
  /// In en, this message translates to:
  /// **'Balance {value}'**
  String balanceShort(String value);

  /// No description provided for @startVisit.
  ///
  /// In en, this message translates to:
  /// **'Start visit'**
  String get startVisit;

  /// No description provided for @endVisit.
  ///
  /// In en, this message translates to:
  /// **'End visit'**
  String get endVisit;

  /// No description provided for @visitEnded.
  ///
  /// In en, this message translates to:
  /// **'Visit ended'**
  String get visitEnded;

  /// No description provided for @newSale.
  ///
  /// In en, this message translates to:
  /// **'New sale'**
  String get newSale;

  /// No description provided for @newBooking.
  ///
  /// In en, this message translates to:
  /// **'Booking'**
  String get newBooking;

  /// No description provided for @newReturn.
  ///
  /// In en, this message translates to:
  /// **'Return'**
  String get newReturn;

  /// No description provided for @collectPayment.
  ///
  /// In en, this message translates to:
  /// **'Collect payment'**
  String get collectPayment;

  /// No description provided for @openInvoices.
  ///
  /// In en, this message translates to:
  /// **'Open invoices'**
  String get openInvoices;

  /// No description provided for @noOpenInvoices.
  ///
  /// In en, this message translates to:
  /// **'No open invoices.'**
  String get noOpenInvoices;

  /// No description provided for @lastDocuments.
  ///
  /// In en, this message translates to:
  /// **'Last documents'**
  String get lastDocuments;

  /// No description provided for @noDocumentsYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing yet.'**
  String get noDocumentsYet;

  /// No description provided for @dueOn.
  ///
  /// In en, this message translates to:
  /// **'Due {date}'**
  String dueOn(String date);

  /// No description provided for @daysOverdue.
  ///
  /// In en, this message translates to:
  /// **'{days} d overdue'**
  String daysOverdue(String days);

  /// No description provided for @creditPosition.
  ///
  /// In en, this message translates to:
  /// **'Credit position'**
  String get creditPosition;

  /// No description provided for @creditCashOnly.
  ///
  /// In en, this message translates to:
  /// **'Cash only'**
  String get creditCashOnly;

  /// No description provided for @creditSoft.
  ///
  /// In en, this message translates to:
  /// **'Soft limit'**
  String get creditSoft;

  /// No description provided for @creditHard.
  ///
  /// In en, this message translates to:
  /// **'Hard limit'**
  String get creditHard;

  /// No description provided for @balance.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get balance;

  /// No description provided for @overdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get overdue;

  /// No description provided for @pdcPending.
  ///
  /// In en, this message translates to:
  /// **'PDC pending'**
  String get pdcPending;

  /// No description provided for @creditLimit.
  ///
  /// In en, this message translates to:
  /// **'Credit limit'**
  String get creditLimit;

  /// No description provided for @creditUsage.
  ///
  /// In en, this message translates to:
  /// **'{used} of {limit}'**
  String creditUsage(String used, String limit);

  /// No description provided for @overdueDaysRule.
  ///
  /// In en, this message translates to:
  /// **'Oldest invoice {days} days overdue (credit stops after {limit})'**
  String overdueDaysRule(String days, String limit);

  /// No description provided for @customerBlocked.
  ///
  /// In en, this message translates to:
  /// **'Customer blocked'**
  String get customerBlocked;

  /// No description provided for @customerBlockedMessage.
  ///
  /// In en, this message translates to:
  /// **'Credit sales are not allowed for this customer. Cash sales are still possible.'**
  String get customerBlockedMessage;

  /// No description provided for @newCustomerPending.
  ///
  /// In en, this message translates to:
  /// **'New customer, not sent yet'**
  String get newCustomerPending;

  /// No description provided for @visitProductive.
  ///
  /// In en, this message translates to:
  /// **'Productive visit'**
  String get visitProductive;

  /// No description provided for @visitProductiveMessage.
  ///
  /// In en, this message translates to:
  /// **'A sale was made on this visit.'**
  String get visitProductiveMessage;

  /// No description provided for @outcomeNoSale.
  ///
  /// In en, this message translates to:
  /// **'No sale'**
  String get outcomeNoSale;

  /// No description provided for @outcomeClosed.
  ///
  /// In en, this message translates to:
  /// **'Shop closed'**
  String get outcomeClosed;

  /// No description provided for @outcomeSkipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get outcomeSkipped;

  /// No description provided for @noSaleReason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get noSaleReason;

  /// No description provided for @visitAlreadyOpenTitle.
  ///
  /// In en, this message translates to:
  /// **'A visit is already open'**
  String get visitAlreadyOpenTitle;

  /// No description provided for @visitAlreadyOpenMessage.
  ///
  /// In en, this message translates to:
  /// **'End the visit at {name} before starting another one.'**
  String visitAlreadyOpenMessage(String name);

  /// No description provided for @openVisit.
  ///
  /// In en, this message translates to:
  /// **'Open visit'**
  String get openVisit;

  /// No description provided for @checkingLocation.
  ///
  /// In en, this message translates to:
  /// **'Checking your location…'**
  String get checkingLocation;

  /// No description provided for @startingVisit.
  ///
  /// In en, this message translates to:
  /// **'Starting the visit…'**
  String get startingVisit;

  /// No description provided for @geoTooFarTitle.
  ///
  /// In en, this message translates to:
  /// **'You are not at the customer'**
  String get geoTooFarTitle;

  /// No description provided for @geoTooFarMessage.
  ///
  /// In en, this message translates to:
  /// **'Move closer to {name} to start the visit.'**
  String geoTooFarMessage(String name);

  /// No description provided for @geoDistanceAway.
  ///
  /// In en, this message translates to:
  /// **'away'**
  String get geoDistanceAway;

  /// No description provided for @geoAllowedRadius.
  ///
  /// In en, this message translates to:
  /// **'allowed'**
  String get geoAllowedRadius;

  /// No description provided for @geoAccuracyTitle.
  ///
  /// In en, this message translates to:
  /// **'GPS signal too weak'**
  String get geoAccuracyTitle;

  /// No description provided for @geoAccuracyMessage.
  ///
  /// In en, this message translates to:
  /// **'Accuracy is ±{accuracy} m, but at most {max} m is needed. Go outside or wait a moment, then retry.'**
  String geoAccuracyMessage(String accuracy, String max);

  /// No description provided for @geoAccuracyValue.
  ///
  /// In en, this message translates to:
  /// **'GPS accuracy ±{value} m'**
  String geoAccuracyValue(String value);

  /// No description provided for @geoNoGpsTitle.
  ///
  /// In en, this message translates to:
  /// **'Location not available'**
  String get geoNoGpsTitle;

  /// No description provided for @geoNoGpsMessage.
  ///
  /// In en, this message translates to:
  /// **'The phone could not find your position. Check that GPS is on and retry.'**
  String get geoNoGpsMessage;

  /// No description provided for @geoNoPermissionMessage.
  ///
  /// In en, this message translates to:
  /// **'Location is switched off or not allowed for this app. Allow it in the phone settings.'**
  String get geoNoPermissionMessage;

  /// No description provided for @locationUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Location not available'**
  String get locationUnavailable;

  /// No description provided for @supervisorOverride.
  ///
  /// In en, this message translates to:
  /// **'Supervisor override'**
  String get supervisorOverride;

  /// No description provided for @overrideExplain.
  ///
  /// In en, this message translates to:
  /// **'Only if the customer is really here and the GPS is wrong. Your reason is recorded and your supervisor is told.'**
  String get overrideExplain;

  /// No description provided for @overrideReason.
  ///
  /// In en, this message translates to:
  /// **'Reason (required)'**
  String get overrideReason;

  /// No description provided for @overrideReasonHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. shop is inside a mall, GPS drifts'**
  String get overrideReasonHint;

  /// No description provided for @overrideReasonRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter the reason for the override.'**
  String get overrideReasonRequired;

  /// No description provided for @startWithOverride.
  ///
  /// In en, this message translates to:
  /// **'Start with override'**
  String get startWithOverride;

  /// No description provided for @basket.
  ///
  /// In en, this message translates to:
  /// **'Basket'**
  String get basket;

  /// No description provided for @bookingBasket.
  ///
  /// In en, this message translates to:
  /// **'Booking basket'**
  String get bookingBasket;

  /// No description provided for @viewBasket.
  ///
  /// In en, this message translates to:
  /// **'View basket'**
  String get viewBasket;

  /// No description provided for @viewReturnBasket.
  ///
  /// In en, this message translates to:
  /// **'View return'**
  String get viewReturnBasket;

  /// No description provided for @addToBasket.
  ///
  /// In en, this message translates to:
  /// **'Add to basket'**
  String get addToBasket;

  /// No description provided for @addProducts.
  ///
  /// In en, this message translates to:
  /// **'Add products'**
  String get addProducts;

  /// No description provided for @productAdded.
  ///
  /// In en, this message translates to:
  /// **'{name} added'**
  String productAdded(String name);

  /// No description provided for @noProductsFound.
  ///
  /// In en, this message translates to:
  /// **'No product found'**
  String get noProductsFound;

  /// No description provided for @noProductsFoundHint.
  ///
  /// In en, this message translates to:
  /// **'Try another search or category.'**
  String get noProductsFoundHint;

  /// No description provided for @inVan.
  ///
  /// In en, this message translates to:
  /// **'{qty} in van'**
  String inVan(String qty);

  /// No description provided for @stockZero.
  ///
  /// In en, this message translates to:
  /// **'Out of stock'**
  String get stockZero;

  /// No description provided for @stockLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get stockLow;

  /// No description provided for @stockOk.
  ///
  /// In en, this message translates to:
  /// **'In stock'**
  String get stockOk;

  /// No description provided for @outOfStock.
  ///
  /// In en, this message translates to:
  /// **'{name} is out of stock in the van.'**
  String outOfStock(String name);

  /// No description provided for @stockBlocked.
  ///
  /// In en, this message translates to:
  /// **'Not enough stock in the van. Available: {qty}.'**
  String stockBlocked(String qty);

  /// No description provided for @basketOverStock.
  ///
  /// In en, this message translates to:
  /// **'Some quantities are more than the van holds. Reduce them to continue.'**
  String get basketOverStock;

  /// No description provided for @inBasketQty.
  ///
  /// In en, this message translates to:
  /// **'{qty} in basket'**
  String inBasketQty(String qty);

  /// No description provided for @lastSoldQty.
  ///
  /// In en, this message translates to:
  /// **'Last: {qty} {uom}'**
  String lastSoldQty(String qty, String uom);

  /// No description provided for @unitOfMeasure.
  ///
  /// In en, this message translates to:
  /// **'Unit of measure'**
  String get unitOfMeasure;

  /// No description provided for @maxAvailable.
  ///
  /// In en, this message translates to:
  /// **'Max available: {qty}'**
  String maxAvailable(String qty);

  /// No description provided for @scanProduct.
  ///
  /// In en, this message translates to:
  /// **'Scan product'**
  String get scanProduct;

  /// No description provided for @scanAdded.
  ///
  /// In en, this message translates to:
  /// **'{name} · {uom} · qty {qty}'**
  String scanAdded(String name, String uom, String qty);

  /// No description provided for @scanDone.
  ///
  /// In en, this message translates to:
  /// **'Done ({count} items)'**
  String scanDone(String count);

  /// No description provided for @unknownBarcode.
  ///
  /// In en, this message translates to:
  /// **'Unknown code: {code}'**
  String unknownBarcode(String code);

  /// No description provided for @clearBasket.
  ///
  /// In en, this message translates to:
  /// **'Clear basket'**
  String get clearBasket;

  /// No description provided for @clearBasketConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove all lines from the basket?'**
  String get clearBasketConfirm;

  /// No description provided for @basketEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'The basket is empty'**
  String get basketEmptyTitle;

  /// No description provided for @basketEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Add products from the catalog or scan their barcode.'**
  String get basketEmptyMessage;

  /// No description provided for @addDiscount.
  ///
  /// In en, this message translates to:
  /// **'Add discount'**
  String get addDiscount;

  /// No description provided for @discountValue.
  ///
  /// In en, this message translates to:
  /// **'Discount {value}%'**
  String discountValue(String value);

  /// No description provided for @discountPercent.
  ///
  /// In en, this message translates to:
  /// **'Discount (%)'**
  String get discountPercent;

  /// No description provided for @discountMax.
  ///
  /// In en, this message translates to:
  /// **'At most {max}%'**
  String discountMax(String max);

  /// No description provided for @discountTooHigh.
  ///
  /// In en, this message translates to:
  /// **'The discount is above the allowed maximum.'**
  String get discountTooHigh;

  /// No description provided for @priceEditNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'Editing prices is not allowed.'**
  String get priceEditNotAllowed;

  /// No description provided for @checkout.
  ///
  /// In en, this message translates to:
  /// **'Checkout'**
  String get checkout;

  /// No description provided for @confirmBooking.
  ///
  /// In en, this message translates to:
  /// **'Confirm order'**
  String get confirmBooking;

  /// No description provided for @confirmSale.
  ///
  /// In en, this message translates to:
  /// **'Confirm sale'**
  String get confirmSale;

  /// No description provided for @totalToPay.
  ///
  /// In en, this message translates to:
  /// **'Total to pay'**
  String get totalToPay;

  /// No description provided for @totalBreakdown.
  ///
  /// In en, this message translates to:
  /// **'{untaxed} + tax {tax}'**
  String totalBreakdown(String untaxed, String tax);

  /// No description provided for @payFullCash.
  ///
  /// In en, this message translates to:
  /// **'Full cash'**
  String get payFullCash;

  /// No description provided for @payOnCredit.
  ///
  /// In en, this message translates to:
  /// **'On credit'**
  String get payOnCredit;

  /// No description provided for @fillRemaining.
  ///
  /// In en, this message translates to:
  /// **'Fill the remaining amount'**
  String get fillRemaining;

  /// No description provided for @paidNow.
  ///
  /// In en, this message translates to:
  /// **'Paid now'**
  String get paidNow;

  /// No description provided for @pdcAmount.
  ///
  /// In en, this message translates to:
  /// **'Post-dated check'**
  String get pdcAmount;

  /// No description provided for @onCredit.
  ///
  /// In en, this message translates to:
  /// **'On credit'**
  String get onCredit;

  /// No description provided for @changeToGive.
  ///
  /// In en, this message translates to:
  /// **'Change to give'**
  String get changeToGive;

  /// No description provided for @balanceBefore.
  ///
  /// In en, this message translates to:
  /// **'Balance before'**
  String get balanceBefore;

  /// No description provided for @balanceAfterSale.
  ///
  /// In en, this message translates to:
  /// **'Balance after this sale'**
  String get balanceAfterSale;

  /// No description provided for @creditBlockedTitle.
  ///
  /// In en, this message translates to:
  /// **'Credit not allowed'**
  String get creditBlockedTitle;

  /// No description provided for @creditBlockedCashHint.
  ///
  /// In en, this message translates to:
  /// **'The customer can still pay in cash or by another mode.'**
  String get creditBlockedCashHint;

  /// No description provided for @creditWarningTitle.
  ///
  /// In en, this message translates to:
  /// **'Credit warning'**
  String get creditWarningTitle;

  /// No description provided for @creditWarningConfirm.
  ///
  /// In en, this message translates to:
  /// **'The sale is recorded and your supervisor will be told. Continue?'**
  String get creditWarningConfirm;

  /// No description provided for @confirmAnyway.
  ///
  /// In en, this message translates to:
  /// **'Continue anyway'**
  String get confirmAnyway;

  /// No description provided for @creditReasonDisabled.
  ///
  /// In en, this message translates to:
  /// **'Credit sales are switched off by your company.'**
  String get creditReasonDisabled;

  /// No description provided for @creditReasonCashOnly.
  ///
  /// In en, this message translates to:
  /// **'This customer is cash only.'**
  String get creditReasonCashOnly;

  /// No description provided for @creditReasonBlocked.
  ///
  /// In en, this message translates to:
  /// **'This customer is blocked.'**
  String get creditReasonBlocked;

  /// No description provided for @creditReasonOverdue.
  ///
  /// In en, this message translates to:
  /// **'The customer has invoices overdue for too long.'**
  String get creditReasonOverdue;

  /// No description provided for @creditReasonLimit.
  ///
  /// In en, this message translates to:
  /// **'The credit limit would be exceeded.'**
  String get creditReasonLimit;

  /// No description provided for @paymentsExceedTotal.
  ///
  /// In en, this message translates to:
  /// **'The payments are more than the total.'**
  String get paymentsExceedTotal;

  /// No description provided for @customerSignatureRequired.
  ///
  /// In en, this message translates to:
  /// **'Customer signature required'**
  String get customerSignatureRequired;

  /// No description provided for @signatureRequiredForSale.
  ///
  /// In en, this message translates to:
  /// **'The customer must sign this sale.'**
  String get signatureRequiredForSale;

  /// No description provided for @signatureSaved.
  ///
  /// In en, this message translates to:
  /// **'Signature saved'**
  String get signatureSaved;

  /// No description provided for @pdcTitle.
  ///
  /// In en, this message translates to:
  /// **'Post-dated check'**
  String get pdcTitle;

  /// No description provided for @pdcExplain.
  ///
  /// In en, this message translates to:
  /// **'The check is not cash: the invoice stays open until the check clears.'**
  String get pdcExplain;

  /// No description provided for @pdcDetailsMissing.
  ///
  /// In en, this message translates to:
  /// **'Check details missing'**
  String get pdcDetailsMissing;

  /// No description provided for @pdcAddDetails.
  ///
  /// In en, this message translates to:
  /// **'Check details'**
  String get pdcAddDetails;

  /// No description provided for @pdcCheckNumberRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter the check number and date.'**
  String get pdcCheckNumberRequired;

  /// No description provided for @pdcPhotoRequired.
  ///
  /// In en, this message translates to:
  /// **'Take a photo of the check.'**
  String get pdcPhotoRequired;

  /// No description provided for @pdcNotCashHint.
  ///
  /// In en, this message translates to:
  /// **'Post-dated checks are not counted as cash.'**
  String get pdcNotCashHint;

  /// No description provided for @checkNumber.
  ///
  /// In en, this message translates to:
  /// **'Check no.'**
  String get checkNumber;

  /// No description provided for @bankName.
  ///
  /// In en, this message translates to:
  /// **'Bank'**
  String get bankName;

  /// No description provided for @checkDate.
  ///
  /// In en, this message translates to:
  /// **'Check date'**
  String get checkDate;

  /// No description provided for @checkPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photo of the check'**
  String get checkPhoto;

  /// No description provided for @returnBasket.
  ///
  /// In en, this message translates to:
  /// **'Return'**
  String get returnBasket;

  /// No description provided for @returnEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing to return yet'**
  String get returnEmptyTitle;

  /// No description provided for @returnEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Add the products the customer gives back. Tip: use Last sold to pick from earlier sales.'**
  String get returnEmptyMessage;

  /// No description provided for @returnReason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get returnReason;

  /// No description provided for @returnReasonRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose a reason for every line.'**
  String get returnReasonRequired;

  /// No description provided for @returnPhotoRequired.
  ///
  /// In en, this message translates to:
  /// **'A photo is required for this reason.'**
  String get returnPhotoRequired;

  /// No description provided for @returnPhotoRequiredLabel.
  ///
  /// In en, this message translates to:
  /// **'Photo (required)'**
  String get returnPhotoRequiredLabel;

  /// No description provided for @returnGoesToVan.
  ///
  /// In en, this message translates to:
  /// **'Goes back to the van stock'**
  String get returnGoesToVan;

  /// No description provided for @returnGoesToQuarantine.
  ///
  /// In en, this message translates to:
  /// **'Damaged: goes to quarantine, not to the van'**
  String get returnGoesToQuarantine;

  /// No description provided for @returnGoesToQuarantineExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired: goes to quarantine, not to the van'**
  String get returnGoesToQuarantineExpired;

  /// No description provided for @expiryDate.
  ///
  /// In en, this message translates to:
  /// **'Expiry date'**
  String get expiryDate;

  /// No description provided for @returnSettlement.
  ///
  /// In en, this message translates to:
  /// **'How is the customer compensated?'**
  String get returnSettlement;

  /// No description provided for @creditNote.
  ///
  /// In en, this message translates to:
  /// **'Credit note'**
  String get creditNote;

  /// No description provided for @cashRefund.
  ///
  /// In en, this message translates to:
  /// **'Cash refund'**
  String get cashRefund;

  /// No description provided for @creditNoteHint.
  ///
  /// In en, this message translates to:
  /// **'The amount is deducted from the customer balance.'**
  String get creditNoteHint;

  /// No description provided for @cashRefundHint.
  ///
  /// In en, this message translates to:
  /// **'You give the money back from your cash; it is deducted from the expected cash.'**
  String get cashRefundHint;

  /// No description provided for @returnTotal.
  ///
  /// In en, this message translates to:
  /// **'Return total'**
  String get returnTotal;

  /// No description provided for @confirmReturn.
  ///
  /// In en, this message translates to:
  /// **'Confirm return'**
  String get confirmReturn;

  /// No description provided for @totalDue.
  ///
  /// In en, this message translates to:
  /// **'Total due'**
  String get totalDue;

  /// No description provided for @paymentMode.
  ///
  /// In en, this message translates to:
  /// **'Payment mode'**
  String get paymentMode;

  /// No description provided for @amountReceived.
  ///
  /// In en, this message translates to:
  /// **'Amount received'**
  String get amountReceived;

  /// No description provided for @payAll.
  ///
  /// In en, this message translates to:
  /// **'Pay everything'**
  String get payAll;

  /// No description provided for @allocateTo.
  ///
  /// In en, this message translates to:
  /// **'Apply to'**
  String get allocateTo;

  /// No description provided for @oldestFirst.
  ///
  /// In en, this message translates to:
  /// **'Oldest first'**
  String get oldestFirst;

  /// No description provided for @chooseInvoices.
  ///
  /// In en, this message translates to:
  /// **'Choose invoices'**
  String get chooseInvoices;

  /// No description provided for @noOpenInvoicesToCollect.
  ///
  /// In en, this message translates to:
  /// **'This customer has no open invoice. The payment is kept as customer credit.'**
  String get noOpenInvoicesToCollect;

  /// No description provided for @unallocatedCredit.
  ///
  /// In en, this message translates to:
  /// **'{amount} stays as customer credit.'**
  String unallocatedCredit(String amount);

  /// No description provided for @balanceAfterPayment.
  ///
  /// In en, this message translates to:
  /// **'Balance after this payment: {amount}'**
  String balanceAfterPayment(String amount);

  /// No description provided for @recordPayment.
  ///
  /// In en, this message translates to:
  /// **'Record payment'**
  String get recordPayment;

  /// No description provided for @modeCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get modeCash;

  /// No description provided for @modeDigital.
  ///
  /// In en, this message translates to:
  /// **'Digital'**
  String get modeDigital;

  /// No description provided for @modePdc.
  ///
  /// In en, this message translates to:
  /// **'Post-dated checks'**
  String get modePdc;

  /// No description provided for @loads.
  ///
  /// In en, this message translates to:
  /// **'Loads'**
  String get loads;

  /// No description provided for @noLoadsTitle.
  ///
  /// In en, this message translates to:
  /// **'No loads'**
  String get noLoadsTitle;

  /// No description provided for @noLoadsMessage.
  ///
  /// In en, this message translates to:
  /// **'When the warehouse loads your van, the load shows up here.'**
  String get noLoadsMessage;

  /// No description provided for @loadPending.
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get loadPending;

  /// No description provided for @loadAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get loadAccepted;

  /// No description provided for @loadDisputed.
  ///
  /// In en, this message translates to:
  /// **'Disputed'**
  String get loadDisputed;

  /// No description provided for @loadLines.
  ///
  /// In en, this message translates to:
  /// **'{count} lines'**
  String loadLines(String count);

  /// No description provided for @loadReviewHint.
  ///
  /// In en, this message translates to:
  /// **'Count what is really in the van. Change the received quantity where it differs.'**
  String get loadReviewHint;

  /// No description provided for @markAllCorrect.
  ///
  /// In en, this message translates to:
  /// **'All correct'**
  String get markAllCorrect;

  /// No description provided for @expectedQty.
  ///
  /// In en, this message translates to:
  /// **'Expected: {qty}'**
  String expectedQty(String qty);

  /// No description provided for @differenceQty.
  ///
  /// In en, this message translates to:
  /// **'Difference {qty}'**
  String differenceQty(String qty);

  /// No description provided for @loadDifferences.
  ///
  /// In en, this message translates to:
  /// **'{count} differences'**
  String loadDifferences(String count);

  /// No description provided for @loadDifferencesHint.
  ///
  /// In en, this message translates to:
  /// **'The load will be accepted as disputed and your supervisor will check it.'**
  String get loadDifferencesHint;

  /// No description provided for @acceptLoad.
  ///
  /// In en, this message translates to:
  /// **'Accept load'**
  String get acceptLoad;

  /// No description provided for @acceptWithDifferences.
  ///
  /// In en, this message translates to:
  /// **'Accept with differences'**
  String get acceptWithDifferences;

  /// No description provided for @signToAccept.
  ///
  /// In en, this message translates to:
  /// **'Sign to accept the load'**
  String get signToAccept;

  /// No description provided for @loadSignatureRequired.
  ///
  /// In en, this message translates to:
  /// **'Your signature is required to accept the load.'**
  String get loadSignatureRequired;

  /// No description provided for @loadAcceptedOk.
  ///
  /// In en, this message translates to:
  /// **'Load accepted. The stock is updated.'**
  String get loadAcceptedOk;

  /// No description provided for @loadAcceptedDisputed.
  ///
  /// In en, this message translates to:
  /// **'Load accepted with differences. Your supervisor will check it.'**
  String get loadAcceptedDisputed;

  /// No description provided for @vanStock.
  ///
  /// In en, this message translates to:
  /// **'Van stock'**
  String get vanStock;

  /// No description provided for @filterInStock.
  ///
  /// In en, this message translates to:
  /// **'In stock'**
  String get filterInStock;

  /// No description provided for @filterLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get filterLow;

  /// No description provided for @filterZero.
  ///
  /// In en, this message translates to:
  /// **'Out'**
  String get filterZero;

  /// No description provided for @stockSkus.
  ///
  /// In en, this message translates to:
  /// **'Products in van'**
  String get stockSkus;

  /// No description provided for @stockValue.
  ///
  /// In en, this message translates to:
  /// **'Stock value'**
  String get stockValue;

  /// No description provided for @stepSummary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get stepSummary;

  /// No description provided for @stepCount.
  ///
  /// In en, this message translates to:
  /// **'Stock'**
  String get stepCount;

  /// No description provided for @stepCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get stepCash;

  /// No description provided for @stepSign.
  ///
  /// In en, this message translates to:
  /// **'Sign'**
  String get stepSign;

  /// No description provided for @summarySales.
  ///
  /// In en, this message translates to:
  /// **'Sales of the day'**
  String get summarySales;

  /// No description provided for @summaryVisits.
  ///
  /// In en, this message translates to:
  /// **'Visits finished'**
  String get summaryVisits;

  /// No description provided for @summaryCollected.
  ///
  /// In en, this message translates to:
  /// **'Collected'**
  String get summaryCollected;

  /// No description provided for @creditGiven.
  ///
  /// In en, this message translates to:
  /// **'Credit given'**
  String get creditGiven;

  /// No description provided for @cashRefunds.
  ///
  /// In en, this message translates to:
  /// **'Cash refunds'**
  String get cashRefunds;

  /// No description provided for @expectedCash.
  ///
  /// In en, this message translates to:
  /// **'Expected cash'**
  String get expectedCash;

  /// No description provided for @expectedCashBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Cash received {cash}, refunds {refunds}'**
  String expectedCashBreakdown(String cash, String refunds);

  /// No description provided for @settlementUnsynced.
  ///
  /// In en, this message translates to:
  /// **'{count} documents are not sent to the server yet. They will be sent with the settlement.'**
  String settlementUnsynced(String count);

  /// No description provided for @countProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} counted'**
  String countProgress(String done, String total);

  /// No description provided for @fillExpected.
  ///
  /// In en, this message translates to:
  /// **'Same as expected'**
  String get fillExpected;

  /// No description provided for @counted.
  ///
  /// In en, this message translates to:
  /// **'Counted'**
  String get counted;

  /// No description provided for @countScanned.
  ///
  /// In en, this message translates to:
  /// **'{name} +1'**
  String countScanned(String name);

  /// No description provided for @countIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Count every product before submitting.'**
  String get countIncomplete;

  /// No description provided for @countNothingTitle.
  ///
  /// In en, this message translates to:
  /// **'No stock to count'**
  String get countNothingTitle;

  /// No description provided for @countNothingMessage.
  ///
  /// In en, this message translates to:
  /// **'The van is empty and nothing was sold today.'**
  String get countNothingMessage;

  /// No description provided for @stockVarianceShort.
  ///
  /// In en, this message translates to:
  /// **'Short: {value}'**
  String stockVarianceShort(String value);

  /// No description provided for @stockVarianceOver.
  ///
  /// In en, this message translates to:
  /// **'Over: {value}'**
  String stockVarianceOver(String value);

  /// No description provided for @stockVarianceNet.
  ///
  /// In en, this message translates to:
  /// **'Stock variance'**
  String get stockVarianceNet;

  /// No description provided for @stockLinesCounted.
  ///
  /// In en, this message translates to:
  /// **'Lines counted'**
  String get stockLinesCounted;

  /// No description provided for @cashHandedOver.
  ///
  /// In en, this message translates to:
  /// **'Cash handed over'**
  String get cashHandedOver;

  /// No description provided for @cashVariance.
  ///
  /// In en, this message translates to:
  /// **'Cash variance'**
  String get cashVariance;

  /// No description provided for @cashVarianceNone.
  ///
  /// In en, this message translates to:
  /// **'Cash matches'**
  String get cashVarianceNone;

  /// No description provided for @cashVarianceShort.
  ///
  /// In en, this message translates to:
  /// **'Cash is short'**
  String get cashVarianceShort;

  /// No description provided for @cashVarianceOver.
  ///
  /// In en, this message translates to:
  /// **'Cash is over'**
  String get cashVarianceOver;

  /// No description provided for @denominationCounter.
  ///
  /// In en, this message translates to:
  /// **'Count the notes and coins'**
  String get denominationCounter;

  /// No description provided for @settlementReview.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get settlementReview;

  /// No description provided for @enforceEmptyVanInfo.
  ///
  /// In en, this message translates to:
  /// **'Your company empties the van at the end of the day: the unsold stock is transferred back to the warehouse by your supervisor.'**
  String get enforceEmptyVanInfo;

  /// No description provided for @signToSubmit.
  ///
  /// In en, this message translates to:
  /// **'Sign to submit'**
  String get signToSubmit;

  /// No description provided for @settlementLockHint.
  ///
  /// In en, this message translates to:
  /// **'After you submit, new sales are blocked until tomorrow, unless your supervisor rejects the settlement.'**
  String get settlementLockHint;

  /// No description provided for @submitSettlement.
  ///
  /// In en, this message translates to:
  /// **'Submit settlement'**
  String get submitSettlement;

  /// No description provided for @submitSettlementTitle.
  ///
  /// In en, this message translates to:
  /// **'Submit the settlement?'**
  String get submitSettlementTitle;

  /// No description provided for @submitSettlementConfirm.
  ///
  /// In en, this message translates to:
  /// **'The day will be closed on this phone.'**
  String get submitSettlementConfirm;

  /// No description provided for @settlementSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Submitted'**
  String get settlementSubmitted;

  /// No description provided for @settlementSubmittedMessage.
  ///
  /// In en, this message translates to:
  /// **'Your supervisor has your settlement and will approve it.'**
  String get settlementSubmittedMessage;

  /// No description provided for @settlementApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get settlementApproved;

  /// No description provided for @settlementApprovedMessage.
  ///
  /// In en, this message translates to:
  /// **'The supervisor approved your settlement. Well done.'**
  String get settlementApprovedMessage;

  /// No description provided for @settlementRejectedMessage.
  ///
  /// In en, this message translates to:
  /// **'The supervisor rejected the settlement. The day is open again: fix it and submit again.'**
  String get settlementRejectedMessage;

  /// No description provided for @settlementWaitingSync.
  ///
  /// In en, this message translates to:
  /// **'Waiting to be sent'**
  String get settlementWaitingSync;

  /// No description provided for @settlementWaitingSyncMessage.
  ///
  /// In en, this message translates to:
  /// **'The settlement is saved and will be sent as soon as there is a connection.'**
  String get settlementWaitingSyncMessage;

  /// No description provided for @settlementNumber.
  ///
  /// In en, this message translates to:
  /// **'Settlement'**
  String get settlementNumber;

  /// No description provided for @supervisorNote.
  ///
  /// In en, this message translates to:
  /// **'Supervisor note'**
  String get supervisorNote;

  /// No description provided for @filterSales.
  ///
  /// In en, this message translates to:
  /// **'Sales'**
  String get filterSales;

  /// No description provided for @filterReturns.
  ///
  /// In en, this message translates to:
  /// **'Returns'**
  String get filterReturns;

  /// No description provided for @filterCollections.
  ///
  /// In en, this message translates to:
  /// **'Collections'**
  String get filterCollections;

  /// No description provided for @filterUnsynced.
  ///
  /// In en, this message translates to:
  /// **'Not sent'**
  String get filterUnsynced;

  /// No description provided for @noReceiptsTitle.
  ///
  /// In en, this message translates to:
  /// **'No receipts yet'**
  String get noReceiptsTitle;

  /// No description provided for @noReceiptsMessage.
  ///
  /// In en, this message translates to:
  /// **'Sales, returns and collections you make appear here.'**
  String get noReceiptsMessage;

  /// No description provided for @docSale.
  ///
  /// In en, this message translates to:
  /// **'Sale'**
  String get docSale;

  /// No description provided for @docBooking.
  ///
  /// In en, this message translates to:
  /// **'Booking'**
  String get docBooking;

  /// No description provided for @docReturn.
  ///
  /// In en, this message translates to:
  /// **'Return'**
  String get docReturn;

  /// No description provided for @docCollection.
  ///
  /// In en, this message translates to:
  /// **'Collection'**
  String get docCollection;

  /// No description provided for @statusSynced.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get statusSynced;

  /// No description provided for @statusWaitingToSync.
  ///
  /// In en, this message translates to:
  /// **'Waiting to send'**
  String get statusWaitingToSync;

  /// No description provided for @invoiceNumberValue.
  ///
  /// In en, this message translates to:
  /// **'Invoice no. {number}'**
  String invoiceNumberValue(String number);

  /// No description provided for @shareAsImage.
  ///
  /// In en, this message translates to:
  /// **'Share as image'**
  String get shareAsImage;

  /// No description provided for @shareAsPdf.
  ///
  /// In en, this message translates to:
  /// **'Share as PDF'**
  String get shareAsPdf;

  /// No description provided for @printing.
  ///
  /// In en, this message translates to:
  /// **'Printing on {device}…'**
  String printing(String device);

  /// No description provided for @printedOk.
  ///
  /// In en, this message translates to:
  /// **'Printed on {device}'**
  String printedOk(String device);

  /// No description provided for @printFailed.
  ///
  /// In en, this message translates to:
  /// **'Printing failed'**
  String get printFailed;

  /// No description provided for @printerSettings.
  ///
  /// In en, this message translates to:
  /// **'Printer'**
  String get printerSettings;

  /// No description provided for @printErrBluetoothOff.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth is switched off. Turn it on and try again.'**
  String get printErrBluetoothOff;

  /// No description provided for @printErrPermission.
  ///
  /// In en, this message translates to:
  /// **'The app may not use Bluetooth. Allow Bluetooth (nearby devices) in the phone settings.'**
  String get printErrPermission;

  /// No description provided for @printErrNoPrinter.
  ///
  /// In en, this message translates to:
  /// **'No printer chosen. Choose one in Settings > Printer.'**
  String get printErrNoPrinter;

  /// No description provided for @printErrOutOfRange.
  ///
  /// In en, this message translates to:
  /// **'The printer is out of range or switched off.'**
  String get printErrOutOfRange;

  /// No description provided for @printErrConnect.
  ///
  /// In en, this message translates to:
  /// **'Could not connect to the printer. Check that it is on, paired and close.'**
  String get printErrConnect;

  /// No description provided for @printErrWrite.
  ///
  /// In en, this message translates to:
  /// **'The connection to the printer was lost while printing.'**
  String get printErrWrite;

  /// No description provided for @printErrPaper.
  ///
  /// In en, this message translates to:
  /// **'The printer is out of paper.'**
  String get printErrPaper;

  /// No description provided for @printErrUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This device cannot print over Bluetooth. Use Share instead.'**
  String get printErrUnsupported;

  /// No description provided for @printErrUnknown.
  ///
  /// In en, this message translates to:
  /// **'Printing failed. Try again or share the receipt.'**
  String get printErrUnknown;

  /// No description provided for @noPrinterChosen.
  ///
  /// In en, this message translates to:
  /// **'No printer chosen'**
  String get noPrinterChosen;

  /// No description provided for @printerConnected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get printerConnected;

  /// No description provided for @printerNotConnected.
  ///
  /// In en, this message translates to:
  /// **'Not connected'**
  String get printerNotConnected;

  /// No description provided for @printerReady.
  ///
  /// In en, this message translates to:
  /// **'The printer is ready.'**
  String get printerReady;

  /// No description provided for @testPrint.
  ///
  /// In en, this message translates to:
  /// **'Test print'**
  String get testPrint;

  /// No description provided for @testPrintSent.
  ///
  /// In en, this message translates to:
  /// **'Test page sent to the printer.'**
  String get testPrintSent;

  /// No description provided for @removePrinter.
  ///
  /// In en, this message translates to:
  /// **'Remove printer'**
  String get removePrinter;

  /// No description provided for @paperWidth.
  ///
  /// In en, this message translates to:
  /// **'Paper'**
  String get paperWidth;

  /// No description provided for @paper58.
  ///
  /// In en, this message translates to:
  /// **'58 mm (2 inch)'**
  String get paper58;

  /// No description provided for @paper80.
  ///
  /// In en, this message translates to:
  /// **'80 mm (3 inch)'**
  String get paper80;

  /// No description provided for @printMode.
  ///
  /// In en, this message translates to:
  /// **'Print mode'**
  String get printMode;

  /// No description provided for @printModeRaster.
  ///
  /// In en, this message translates to:
  /// **'Image (Arabic and logo)'**
  String get printModeRaster;

  /// No description provided for @printModeText.
  ///
  /// In en, this message translates to:
  /// **'Text (fastest)'**
  String get printModeText;

  /// No description provided for @printModeRasterHint.
  ///
  /// In en, this message translates to:
  /// **'The receipt is drawn as an image: Arabic, the logo and the QR code print correctly. A little slower.'**
  String get printModeRasterHint;

  /// No description provided for @printModeTextHint.
  ///
  /// In en, this message translates to:
  /// **'Plain printer text, Latin letters only. Fastest, no logo, no Arabic.'**
  String get printModeTextHint;

  /// No description provided for @copies.
  ///
  /// In en, this message translates to:
  /// **'Copies'**
  String get copies;

  /// No description provided for @autoPrintAfterSale.
  ///
  /// In en, this message translates to:
  /// **'Print after each sale'**
  String get autoPrintAfterSale;

  /// No description provided for @autoPrintHint.
  ///
  /// In en, this message translates to:
  /// **'Prints at once when a printer is set up.'**
  String get autoPrintHint;

  /// No description provided for @openCashDrawer.
  ///
  /// In en, this message translates to:
  /// **'Open the cash drawer'**
  String get openCashDrawer;

  /// No description provided for @availablePrinters.
  ///
  /// In en, this message translates to:
  /// **'Printers'**
  String get availablePrinters;

  /// No description provided for @scanForPrinters.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get scanForPrinters;

  /// No description provided for @noPrintersFound.
  ///
  /// In en, this message translates to:
  /// **'No printer found. Pair it in the phone\'s Bluetooth settings first, then search again.'**
  String get noPrintersFound;

  /// No description provided for @printerHintAndroid.
  ///
  /// In en, this message translates to:
  /// **'Android lists the printers paired in the phone\'s Bluetooth settings (classic Bluetooth, the type almost all portable printers use). Pair the printer there first.'**
  String get printerHintAndroid;

  /// No description provided for @printerHintIos.
  ///
  /// In en, this message translates to:
  /// **'iPhone can only talk to Bluetooth Low Energy (BLE) printers. Most portable ESC/POS printers use classic Bluetooth and cannot be used from an iPhone: use a BLE model, or share the receipt as PDF.'**
  String get printerHintIos;

  /// No description provided for @fakePrinter.
  ///
  /// In en, this message translates to:
  /// **'Fake printer (debug)'**
  String get fakePrinter;

  /// No description provided for @printingSection.
  ///
  /// In en, this message translates to:
  /// **'Printing'**
  String get printingSection;

  /// No description provided for @newCustomer.
  ///
  /// In en, this message translates to:
  /// **'New customer'**
  String get newCustomer;

  /// No description provided for @customerCreatedLocally.
  ///
  /// In en, this message translates to:
  /// **'Customer saved. It will be sent to the server.'**
  String get customerCreatedLocally;

  /// No description provided for @shopLocationCaptured.
  ///
  /// In en, this message translates to:
  /// **'Shop position captured'**
  String get shopLocationCaptured;

  /// No description provided for @shopPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photo of the shop'**
  String get shopPhoto;

  /// No description provided for @newCustomerCashOnlyHint.
  ///
  /// In en, this message translates to:
  /// **'New customers start as cash only and are approved by your supervisor.'**
  String get newCustomerCashOnlyHint;

  /// No description provided for @opVisitStart.
  ///
  /// In en, this message translates to:
  /// **'Visit start'**
  String get opVisitStart;

  /// No description provided for @opVisitEnd.
  ///
  /// In en, this message translates to:
  /// **'Visit end'**
  String get opVisitEnd;

  /// No description provided for @opVanSale.
  ///
  /// In en, this message translates to:
  /// **'Van sale'**
  String get opVanSale;

  /// No description provided for @opBooking.
  ///
  /// In en, this message translates to:
  /// **'Order booking'**
  String get opBooking;

  /// No description provided for @opReturn.
  ///
  /// In en, this message translates to:
  /// **'Return'**
  String get opReturn;

  /// No description provided for @opPayment.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get opPayment;

  /// No description provided for @opLoadAccept.
  ///
  /// In en, this message translates to:
  /// **'Load acceptance'**
  String get opLoadAccept;

  /// No description provided for @opSettlement.
  ///
  /// In en, this message translates to:
  /// **'Settlement'**
  String get opSettlement;

  /// No description provided for @opCustomerCreate.
  ///
  /// In en, this message translates to:
  /// **'New customer'**
  String get opCustomerCreate;

  /// No description provided for @codePeriodClosed.
  ///
  /// In en, this message translates to:
  /// **'The accounting period is closed.'**
  String get codePeriodClosed;

  /// No description provided for @codeSettlementClosed.
  ///
  /// In en, this message translates to:
  /// **'The day was already settled.'**
  String get codeSettlementClosed;

  /// No description provided for @discardConfirm.
  ///
  /// In en, this message translates to:
  /// **'Discard this item?'**
  String get discardConfirm;

  /// No description provided for @discardHappenedTitle.
  ///
  /// In en, this message translates to:
  /// **'This already happened'**
  String get discardHappenedTitle;

  /// No description provided for @discardHappenedMessage.
  ///
  /// In en, this message translates to:
  /// **'Discarding removes its effect on stock, balance and cash on this phone, but the goods or money are already with the customer. Only discard when your supervisor told you to.'**
  String get discardHappenedMessage;

  /// No description provided for @discardUnderstand.
  ///
  /// In en, this message translates to:
  /// **'I understand, discard it'**
  String get discardUnderstand;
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
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
