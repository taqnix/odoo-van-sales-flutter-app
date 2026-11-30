// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'مبيعات الفان';

  @override
  String get ok => 'حسنًا';

  @override
  String get cancel => 'إلغاء';

  @override
  String get save => 'حفظ';

  @override
  String get close => 'إغلاق';

  @override
  String get done => 'تم';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get discard => 'تجاهل';

  @override
  String get delete => 'حذف';

  @override
  String get add => 'إضافة';

  @override
  String get edit => 'تعديل';

  @override
  String get yes => 'نعم';

  @override
  String get no => 'لا';

  @override
  String get back => 'رجوع';

  @override
  String get next => 'التالي';

  @override
  String get continueLabel => 'متابعة';

  @override
  String get confirm => 'تأكيد';

  @override
  String get search => 'بحث';

  @override
  String get loading => 'جارٍ التحميل…';

  @override
  String get none => 'لا شيء';

  @override
  String get optional => 'اختياري';

  @override
  String get required => 'مطلوب';

  @override
  String get settings => 'الإعدادات';

  @override
  String get somethingWentWrong => 'حدث خطأ ما. حاول مرة أخرى.';

  @override
  String get trackingNotificationTitle => 'مبيعات الفان تشارك موقعك';

  @override
  String get trackingNotificationText =>
      'يتم مشاركة مسارك مع المشرف أثناء عملك.';

  @override
  String get sessionExpiredNotice =>
      'انتهت جلستك. سجّل الدخول مرة أخرى؛ تغييراتك المعلّقة محفوظة.';

  @override
  String get today => 'اليوم';

  @override
  String get tomorrow => 'غدًا';

  @override
  String get yesterday => 'أمس';

  @override
  String distanceMeters(String value) {
    return '$value متر';
  }

  @override
  String distanceKilometers(String value) {
    return '$value كم';
  }

  @override
  String durationMinutes(int count) {
    return '$count د';
  }

  @override
  String durationHours(int count) {
    return '$count س';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '$hours س $minutes د';
  }

  @override
  String get justNow => 'الآن';

  @override
  String minutesAgo(int count) {
    return 'منذ $count د';
  }

  @override
  String hoursAgo(int count) {
    return 'منذ $count س';
  }

  @override
  String daysAgo(int count) {
    return 'منذ $count ي';
  }

  @override
  String get online => 'متصل';

  @override
  String get offline => 'غير متصل';

  @override
  String offlinePending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر معلّق',
      many: '$count عنصرًا معلّقًا',
      few: '$count عناصر معلّقة',
      two: 'عنصران معلّقان',
      one: 'عنصر معلّق',
      zero: 'لا شيء معلّق',
    );
    return 'غير متصل · $_temp0';
  }

  @override
  String pendingChanges(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر للإرسال',
      many: '$count عنصرًا للإرسال',
      few: '$count عناصر للإرسال',
      two: 'عنصران للإرسال',
      one: 'عنصر للإرسال',
      zero: 'لا شيء للإرسال',
    );
    return '$_temp0';
  }

  @override
  String get syncing => 'جارٍ المزامنة…';

  @override
  String get syncFailed => 'فشلت المزامنة';

  @override
  String get syncDone => 'تمت المزامنة';

  @override
  String syncIssuesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مشكلة مزامنة',
      many: '$count مشكلة مزامنة',
      few: '$count مشاكل مزامنة',
      two: 'مشكلتا مزامنة',
      one: 'مشكلة مزامنة واحدة',
      zero: 'لا مشاكل مزامنة',
    );
    return '$_temp0';
  }

  @override
  String get syncStatusTitle => 'المزامنة';

  @override
  String get connection => 'الاتصال';

  @override
  String get waitingToSend => 'بانتظار الإرسال';

  @override
  String get lastSync => 'آخر مزامنة';

  @override
  String get never => 'أبدًا';

  @override
  String get lastError => 'آخر خطأ';

  @override
  String get syncNow => 'زامِن الآن';

  @override
  String get call => 'اتصال';

  @override
  String get whatsapp => 'واتساب';

  @override
  String get sms => 'رسالة';

  @override
  String get email => 'البريد';

  @override
  String get navigate => 'ابدأ الملاحة';

  @override
  String get navigateWith => 'الملاحة عبر';

  @override
  String get noCoordinates => 'هذا العميل ليس له موقع على الخريطة.';

  @override
  String get notes => 'الملاحظات';

  @override
  String get history => 'السجل';

  @override
  String get share => 'مشاركة';

  @override
  String get signature => 'التوقيع';

  @override
  String get signHere => 'وقّع هنا';

  @override
  String get signatureInstruction => 'اطلب من العميل التوقيع بإصبعه.';

  @override
  String get signerName => 'اسم الموقّع';

  @override
  String get signerNameRequired => 'أدخل اسم الموقّع.';

  @override
  String get signatureEmpty => 'يرجى التوقيع أولًا.';

  @override
  String get saveSignature => 'حفظ التوقيع';

  @override
  String get clear => 'مسح';

  @override
  String get scan => 'مسح';

  @override
  String get enterCodeManually => 'أدخل الرمز يدويًا';

  @override
  String get torch => 'المصباح';

  @override
  String get cameraUnavailable =>
      'الكاميرا غير متاحة. اكتب الرمز أدناه أو ابحث في الكتالوج.';

  @override
  String get takePhoto => 'التقاط صورة';

  @override
  String get chooseFromGallery => 'المعرض';

  @override
  String get loginSubtitle => 'سجّل الدخول بحساب المندوب';

  @override
  String get serverAddress => 'عنوان الخادم';

  @override
  String get serverAddressInvalid =>
      'أدخل عنوانًا صحيحًا، مثل https://odoo.example.com';

  @override
  String get loginField => 'البريد أو اسم الدخول';

  @override
  String get password => 'كلمة المرور';

  @override
  String get signIn => 'تسجيل الدخول';

  @override
  String get loginInvalid => 'اسم الدخول أو كلمة المرور غير صحيحة.';

  @override
  String get loginNetworkError =>
      'تعذّر الوصول إلى الخادم. تحقق من العنوان ومن اتصالك.';

  @override
  String get loginTimeout => 'لم يستجب الخادم في الوقت المناسب. حاول مرة أخرى.';

  @override
  String get loginServerNotFound => 'هذا العنوان ليس خادم مبيعات الفان.';

  @override
  String get settingsGeneral => 'عام';

  @override
  String get settingsSync => 'المزامنة';

  @override
  String get settingsData => 'البيانات';

  @override
  String get language => 'اللغة';

  @override
  String get languageSystem => 'مثل الهاتف';

  @override
  String get appearance => 'المظهر';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get neverSynced => 'لم تتم المزامنة بعد';

  @override
  String lastSyncAt(String date) {
    return 'آخر مزامنة: $date';
  }

  @override
  String get syncIssues => 'مشاكل المزامنة';

  @override
  String waitingChanges(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تغيير بانتظار الإرسال',
      many: '$count تغييرًا بانتظار الإرسال',
      few: '$count تغييرات بانتظار الإرسال',
      two: 'تغييران بانتظار الإرسال',
      one: 'تغيير واحد بانتظار الإرسال',
      zero: 'لا شيء بانتظار الإرسال',
    );
    return '$_temp0';
  }

  @override
  String get tracking => 'تتبّع الموقع';

  @override
  String get trackingDiagnostics => 'تشخيص التتبّع';

  @override
  String get trackingModeOff => 'متوقف';

  @override
  String get trackingModeOnJob => 'أثناء الزيارات فقط';

  @override
  String get trackingModeOnShift => 'خلال ساعات العمل';

  @override
  String get clearLocalData => 'مسح البيانات المحلية';

  @override
  String get clearLocalDataHint =>
      'يحذف العملاء والمنتجات والإيصالات والمخزون المحفوظ على هذا الهاتف';

  @override
  String get clearLocalDataConfirm =>
      'ستُحذف كل البيانات المخزّنة على هذا الهاتف وتُنزَّل من جديد. هل تريد المتابعة؟';

  @override
  String clearLocalDataBlocked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'هناك $count تغيير لم يُرسل إلى الخادم بعد.',
      many: 'هناك $count تغييرًا لم يُرسل إلى الخادم بعد.',
      few: 'هناك $count تغييرات لم تُرسل إلى الخادم بعد.',
      two: 'هناك تغييران لم يُرسلا إلى الخادم بعد.',
      one: 'هناك تغيير واحد لم يُرسل إلى الخادم بعد.',
    );
    return '$_temp0 المسح الآن يحذفها نهائيًا.';
  }

  @override
  String get clearAnyway => 'احذف على أي حال';

  @override
  String get localDataCleared => 'تم مسح البيانات المحلية.';

  @override
  String get debugSection => 'المطوّر';

  @override
  String get simulateOffline => 'محاكاة عدم الاتصال';

  @override
  String get simulateOfflineHint =>
      'في نسخ التطوير فقط: تفشل كل الطلبات كأن الاتصال مفقود';

  @override
  String get about => 'حول التطبيق';

  @override
  String get appVersion => 'إصدار التطبيق';

  @override
  String get server => 'الخادم';

  @override
  String get openSourceLicenses => 'تراخيص المصادر المفتوحة';

  @override
  String get signOut => 'تسجيل الخروج';

  @override
  String get signOutConfirm =>
      'هل تريد تسجيل الخروج وحذف البيانات المخزّنة على هذا الهاتف؟';

  @override
  String signOutPendingWarning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'هناك $count تغيير لم يُرسل بعد.',
      many: 'هناك $count تغييرًا لم يُرسل بعد.',
      few: 'هناك $count تغييرات لم تُرسل بعد.',
      two: 'هناك تغييران لم يُرسلا بعد.',
      one: 'هناك تغيير واحد لم يُرسل بعد.',
    );
    return '$_temp0 تسجيل الخروج يحذفها. زامِن أولًا إن أمكن.';
  }

  @override
  String get signOutAnyway => 'سجّل الخروج على أي حال';

  @override
  String get noSyncIssues => 'لا توجد مشاكل مزامنة';

  @override
  String get noSyncIssuesMessage => 'قبل الخادم كل ما فعلته على هذا الهاتف.';

  @override
  String get syncIssuesIntro =>
      'لم يقبل الخادم هذه العناصر. أعد المحاولة أو تجاهلها. تجاهل بيع أو دفعة حدثت فعلاً يزيل أثرها على المخزون والرصيد والنقد.';

  @override
  String get statusRejected => 'مرفوض';

  @override
  String get statusConflict => 'تعارض';

  @override
  String issueRecorded(String date) {
    return 'تم على الهاتف في $date';
  }

  @override
  String get codeNotAllowed => 'غير مسموح.';

  @override
  String get codeNotFound => 'غير موجود في الخادم.';

  @override
  String get codeInvalidPayload => 'تعذّر على الخادم قراءة هذا التغيير.';

  @override
  String get codeTooManyAttempts => 'فشلت المحاولة مرات كثيرة.';

  @override
  String get trackingStatus => 'التتبّع';

  @override
  String get trackingRunning => 'التتبّع يعمل';

  @override
  String get trackingStopped => 'التتبّع متوقف';

  @override
  String get trackingRecording => 'يتم حفظ النقاط وإرسالها إلى المشرف';

  @override
  String get trackingIdleOff => 'شركتك أوقفت التتبّع.';

  @override
  String get trackingIdleOutsideHours => 'خارج ساعات العمل.';

  @override
  String get trackingIdleNoPermission => 'إذن الموقع غير ممنوح.';

  @override
  String get trackingIdleServiceOff => 'خدمات الموقع متوقفة على الهاتف.';

  @override
  String get trackingIdleSignedOut => 'سجّل الدخول للبدء.';

  @override
  String get trackingMode => 'النمط';

  @override
  String get workHours => 'ساعات العمل';

  @override
  String get trackingIntervals => 'الفاصل (متحرك / ثابت)';

  @override
  String trackingIntervalsValue(int moving, int idle) {
    return '$moving ث / $idle ث';
  }

  @override
  String get locationPermission => 'إذن الموقع';

  @override
  String get accessAlways => 'دائمًا';

  @override
  String get accessWhileInUse => 'أثناء استخدام التطبيق';

  @override
  String get accessDenied => 'مرفوض';

  @override
  String get accessDeniedForever => 'مرفوض (غيّره من إعدادات الهاتف)';

  @override
  String get accessServiceDisabled => 'خدمات الموقع متوقفة';

  @override
  String get accessNotDetermined => 'لم يُطلب بعد';

  @override
  String get battery => 'البطارية';

  @override
  String get lowBatteryMode => 'وضع البطارية المنخفضة';

  @override
  String get lastFix => 'آخر موقع';

  @override
  String get lastPointStored => 'آخر نقطة محفوظة';

  @override
  String get pointsQueued => 'نقاط بانتظار الإرسال';

  @override
  String get lastSend => 'آخر رفع';

  @override
  String get sendNow => 'أرسل الآن';

  @override
  String trackingSent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أُرسلت $count نقطة',
      many: 'أُرسلت $count نقطة',
      few: 'أُرسلت $count نقاط',
      two: 'أُرسلت نقطتان',
      one: 'أُرسلت نقطة واحدة',
      zero: 'لا شيء للإرسال',
    );
    return '$_temp0';
  }

  @override
  String get enableLocation => 'السماح بالوصول إلى الموقع';

  @override
  String get privacy => 'الخصوصية';

  @override
  String get locationRationaleTitle => 'شارك موقعك أثناء عملك';

  @override
  String get locationRationaleBody =>
      'تستخدم مبيعات الفان موقعك للتحقق من وجودك عند العميل قبل الزيارة ولكي يتابع المشرف المسار.';

  @override
  String get locationAlwaysHint =>
      'للتتبّع في الخلفية اختر «دائمًا» عندما يسألك الهاتف.';

  @override
  String get allowLocation => 'السماح بالموقع';

  @override
  String get notNow => 'ليس الآن';

  @override
  String get locationDeniedMessage =>
      'لم يُسمح بالموقع. يمكنك تغيير ذلك لاحقًا من الإعدادات.';

  @override
  String get locationBlocked =>
      'الموقع محظور لهذا التطبيق. افتح إعدادات الهاتف للسماح به.';

  @override
  String get offlineRefreshHint =>
      'أنت غير متصل. التغييرات محفوظة وسيتم إرسالها عند عودة الاتصال.';

  @override
  String get locationReasonNavigate => 'الاتجاهات والمسافة إلى كل عميل';

  @override
  String get loginNoVan => 'لا توجد سيارة مخصصة لهذا الحساب. اسأل المشرف.';

  @override
  String get loginNotSalesman => 'هذا الحساب ليس لمندوب مبيعات.';

  @override
  String get trackingIdleNoVisit => 'بانتظار بدء زيارة.';

  @override
  String get locationReasonVisits =>
      'التحقق من وجودك عند العميل عند بدء الزيارة';

  @override
  String get locationReasonRoute => 'تمكين المشرف من متابعة المسار على الخريطة';

  @override
  String get noticeSyncIssue =>
      'تعذّر إرسال عنصر. راجع الإعدادات > مشاكل المزامنة.';

  @override
  String get noticeFlagged =>
      'وضع الخادم علامة على مستند لمراجعة المشرف (السعر أو المخزون أو الائتمان).';

  @override
  String get noticeLoadReady => 'هناك حمولة جديدة بانتظارك.';

  @override
  String get tabToday => 'اليوم';

  @override
  String get tabRoute => 'المسار';

  @override
  String get tabStock => 'المخزون';

  @override
  String get tabReceipts => 'الإيصالات';

  @override
  String greeting(String name) {
    return 'مرحباً، $name';
  }

  @override
  String get open => 'فتح';

  @override
  String get phone => 'الهاتف';

  @override
  String get street => 'الشارع';

  @override
  String get city => 'المدينة';

  @override
  String get photo => 'صورة';

  @override
  String get quantity => 'الكمية';

  @override
  String get sign => 'وقّع';

  @override
  String get redo => 'إعادة';

  @override
  String get submit => 'إرسال';

  @override
  String get choose => 'اختيار';

  @override
  String get total => 'الإجمالي';

  @override
  String get tax => 'الضريبة';

  @override
  String get untaxed => 'قبل الضريبة';

  @override
  String get unitPrice => 'سعر الوحدة';

  @override
  String get lineTotal => 'إجمالي السطر';

  @override
  String get noteOptional => 'ملاحظة (اختياري)';

  @override
  String get reference => 'المرجع';

  @override
  String get referenceRequired => 'أدخل مرجع الدفع.';

  @override
  String get openSettings => 'فتح الإعدادات';

  @override
  String get print => 'طباعة';

  @override
  String get reprint => 'إعادة الطباعة';

  @override
  String get receipt => 'إيصال';

  @override
  String get receipts => 'الإيصالات';

  @override
  String get documentNotFound => 'المستند غير موجود';

  @override
  String get customers => 'العملاء';

  @override
  String get customerName => 'اسم العميل';

  @override
  String get customerNotFound => 'العميل غير موجود';

  @override
  String get searchCustomers => 'ابحث عن عميل';

  @override
  String get searchProducts => 'ابحث بالاسم أو الرمز أو الباركود';

  @override
  String get searchReceipts => 'ابحث في الإيصالات';

  @override
  String get noCustomersFound => 'لا يوجد عميل';

  @override
  String get noCustomersFoundHint => 'جرّب اسماً أو رمزاً أو رقم هاتف آخر.';

  @override
  String get onTodaysRoute => 'في مسار اليوم';

  @override
  String get chipAll => 'الكل';

  @override
  String get chipLastSold => 'آخر مبيعات';

  @override
  String get dayNotStarted => 'لم يبدأ اليوم';

  @override
  String get dayNotStartedMessage => 'راجع الحمولات ثم ابدأ اليوم.';

  @override
  String get dayOpen => 'اليوم مفتوح';

  @override
  String get dayOpenMessage => 'زر عملاءك. كل شيء يعمل بدون إنترنت.';

  @override
  String get dayClosed => 'تم إغلاق اليوم';

  @override
  String get dayClosedMessage =>
      'تم إرسال التسوية. المبيعات الجديدة متوقفة حتى الغد.';

  @override
  String get dayClosedReadOnly =>
      'اليوم مغلق (تم إرسال التسوية): البيع والمرتجعات والتحصيل متوقفة حتى الغد.';

  @override
  String get startDay => 'ابدأ اليوم';

  @override
  String get endOfDay => 'نهاية اليوم';

  @override
  String get viewSettlement => 'عرض التسوية';

  @override
  String loadsWaitingTitle(String count) {
    return 'حمولات بانتظارك: $count';
  }

  @override
  String get loadsWaitingMessage =>
      'حمّل المستودع سيارتك. تحقق مما استلمته ثم اقبله.';

  @override
  String get reviewLoads => 'مراجعة الحمولات';

  @override
  String get todaysRoute => 'مسار اليوم';

  @override
  String visitsOf(String done, String total) {
    return '$done من $total زيارات';
  }

  @override
  String strikeRateValue(String value) {
    return 'نسبة النجاح $value';
  }

  @override
  String kpiSales(String count) {
    return 'المبيعات ($count)';
  }

  @override
  String get kpiCollections => 'المحصّل';

  @override
  String get kpiStrikeRate => 'نسبة النجاح';

  @override
  String get kpiLinesPerCall => 'أسطر لكل زيارة';

  @override
  String get kpiCreditGiven => 'ائتمان ممنوح';

  @override
  String get kpiVanStockValue => 'قيمة مخزون الفان';

  @override
  String kpiReturns(String count) {
    return 'المرتجعات ($count)';
  }

  @override
  String kpiBookings(String count) {
    return 'الطلبات ($count)';
  }

  @override
  String get routeMap => 'خريطة المسار';

  @override
  String get unplannedVisit => 'زيارة غير مخططة';

  @override
  String get startUnplannedVisit => 'بدء زيارة غير مخططة';

  @override
  String get emptyRouteTitle => 'لا توجد زيارات مخططة اليوم';

  @override
  String get emptyRouteMessage => 'اسحب للأسفل لتحديث الخطة.';

  @override
  String get statusToVisit => 'للزيارة';

  @override
  String get statusVisiting => 'قيد الزيارة';

  @override
  String get statusVisited => 'تمت الزيارة';

  @override
  String get statusNoSale => 'بدون بيع';

  @override
  String get statusClosed => 'مغلق';

  @override
  String get statusSkipped => 'تم التخطي';

  @override
  String get blockedShort => 'محظور';

  @override
  String balanceShort(String value) {
    return 'الرصيد $value';
  }

  @override
  String get startVisit => 'بدء الزيارة';

  @override
  String get endVisit => 'إنهاء الزيارة';

  @override
  String get visitEnded => 'انتهت الزيارة';

  @override
  String get newSale => 'بيع جديد';

  @override
  String get newBooking => 'طلب حجز';

  @override
  String get newReturn => 'مرتجع';

  @override
  String get collectPayment => 'تحصيل دفعة';

  @override
  String get openInvoices => 'الفواتير المفتوحة';

  @override
  String get noOpenInvoices => 'لا توجد فواتير مفتوحة.';

  @override
  String get lastDocuments => 'آخر المستندات';

  @override
  String get noDocumentsYet => 'لا شيء بعد.';

  @override
  String dueOn(String date) {
    return 'الاستحقاق $date';
  }

  @override
  String daysOverdue(String days) {
    return 'متأخر $days يوم';
  }

  @override
  String get creditPosition => 'الوضع الائتماني';

  @override
  String get creditCashOnly => 'نقداً فقط';

  @override
  String get creditSoft => 'حد مرن';

  @override
  String get creditHard => 'حد صارم';

  @override
  String get balance => 'الرصيد';

  @override
  String get overdue => 'متأخر';

  @override
  String get pdcPending => 'شيكات مؤجلة';

  @override
  String get creditLimit => 'الحد الائتماني';

  @override
  String creditUsage(String used, String limit) {
    return '$used من $limit';
  }

  @override
  String overdueDaysRule(String days, String limit) {
    return 'أقدم فاتورة متأخرة $days يوماً (يتوقف الائتمان بعد $limit)';
  }

  @override
  String get customerBlocked => 'العميل محظور';

  @override
  String get customerBlockedMessage =>
      'البيع بالآجل غير مسموح لهذا العميل. البيع النقدي ممكن.';

  @override
  String get newCustomerPending => 'عميل جديد، لم يُرسل بعد';

  @override
  String get visitProductive => 'زيارة منتجة';

  @override
  String get visitProductiveMessage => 'تم البيع في هذه الزيارة.';

  @override
  String get outcomeNoSale => 'بدون بيع';

  @override
  String get outcomeClosed => 'المحل مغلق';

  @override
  String get outcomeSkipped => 'تخطي';

  @override
  String get noSaleReason => 'السبب';

  @override
  String get visitAlreadyOpenTitle => 'هناك زيارة مفتوحة';

  @override
  String visitAlreadyOpenMessage(String name) {
    return 'أنهِ الزيارة عند $name قبل بدء زيارة أخرى.';
  }

  @override
  String get openVisit => 'فتح الزيارة';

  @override
  String get checkingLocation => 'جارٍ التحقق من موقعك…';

  @override
  String get startingVisit => 'جارٍ بدء الزيارة…';

  @override
  String get geoTooFarTitle => 'أنت لست عند العميل';

  @override
  String geoTooFarMessage(String name) {
    return 'اقترب من $name لبدء الزيارة.';
  }

  @override
  String get geoDistanceAway => 'المسافة';

  @override
  String get geoAllowedRadius => 'المسموح';

  @override
  String get geoAccuracyTitle => 'إشارة GPS ضعيفة';

  @override
  String geoAccuracyMessage(String accuracy, String max) {
    return 'الدقة ±$accuracy م والمطلوب $max م على الأكثر. اخرج للخارج أو انتظر قليلاً ثم أعد المحاولة.';
  }

  @override
  String geoAccuracyValue(String value) {
    return 'دقة GPS ±$value م';
  }

  @override
  String get geoNoGpsTitle => 'الموقع غير متاح';

  @override
  String get geoNoGpsMessage =>
      'لم يتمكن الهاتف من تحديد موقعك. تأكد من تشغيل GPS وأعد المحاولة.';

  @override
  String get geoNoPermissionMessage =>
      'الموقع متوقف أو غير مسموح لهذا التطبيق. اسمح به من إعدادات الهاتف.';

  @override
  String get locationUnavailable => 'الموقع غير متاح';

  @override
  String get supervisorOverride => 'استثناء المشرف';

  @override
  String get overrideExplain =>
      'فقط إذا كان العميل هنا فعلاً والـGPS خاطئ. يُسجَّل السبب ويُبلَّغ المشرف.';

  @override
  String get overrideReason => 'السبب (مطلوب)';

  @override
  String get overrideReasonHint => 'مثال: المحل داخل مجمع والـGPS غير دقيق';

  @override
  String get overrideReasonRequired => 'أدخل سبب الاستثناء.';

  @override
  String get startWithOverride => 'البدء بالاستثناء';

  @override
  String get basket => 'السلة';

  @override
  String get bookingBasket => 'سلة الطلب';

  @override
  String get viewBasket => 'عرض السلة';

  @override
  String get viewReturnBasket => 'عرض المرتجع';

  @override
  String get addToBasket => 'أضف إلى السلة';

  @override
  String get addProducts => 'إضافة منتجات';

  @override
  String productAdded(String name) {
    return 'تمت إضافة $name';
  }

  @override
  String get noProductsFound => 'لا يوجد منتج';

  @override
  String get noProductsFoundHint => 'جرّب بحثاً أو فئة أخرى.';

  @override
  String inVan(String qty) {
    return '$qty في الفان';
  }

  @override
  String get stockZero => 'نفد المخزون';

  @override
  String get stockLow => 'منخفض';

  @override
  String get stockOk => 'متوفر';

  @override
  String outOfStock(String name) {
    return '$name غير متوفر في الفان.';
  }

  @override
  String stockBlocked(String qty) {
    return 'المخزون في الفان غير كافٍ. المتاح: $qty.';
  }

  @override
  String get basketOverStock =>
      'بعض الكميات أكبر من مخزون الفان. قلّلها للمتابعة.';

  @override
  String inBasketQty(String qty) {
    return '$qty في السلة';
  }

  @override
  String lastSoldQty(String qty, String uom) {
    return 'الأخيرة: $qty $uom';
  }

  @override
  String get unitOfMeasure => 'وحدة القياس';

  @override
  String maxAvailable(String qty) {
    return 'الحد الأقصى المتاح: $qty';
  }

  @override
  String get scanProduct => 'مسح منتج';

  @override
  String scanAdded(String name, String uom, String qty) {
    return '$name · $uom · الكمية $qty';
  }

  @override
  String scanDone(String count) {
    return 'تم ($count قطعة)';
  }

  @override
  String unknownBarcode(String code) {
    return 'رمز غير معروف: $code';
  }

  @override
  String get clearBasket => 'إفراغ السلة';

  @override
  String get clearBasketConfirm => 'حذف كل الأسطر من السلة؟';

  @override
  String get basketEmptyTitle => 'السلة فارغة';

  @override
  String get basketEmptyMessage => 'أضف منتجات من الكتالوج أو امسح الباركود.';

  @override
  String get addDiscount => 'إضافة خصم';

  @override
  String discountValue(String value) {
    return 'خصم $value%';
  }

  @override
  String get discountPercent => 'الخصم (%)';

  @override
  String discountMax(String max) {
    return 'بحد أقصى $max%';
  }

  @override
  String get discountTooHigh => 'الخصم أعلى من الحد المسموح.';

  @override
  String get priceEditNotAllowed => 'تعديل الأسعار غير مسموح.';

  @override
  String get checkout => 'الدفع';

  @override
  String get confirmBooking => 'تأكيد الطلب';

  @override
  String get confirmSale => 'تأكيد البيع';

  @override
  String get totalToPay => 'الإجمالي المطلوب';

  @override
  String totalBreakdown(String untaxed, String tax) {
    return '$untaxed + ضريبة $tax';
  }

  @override
  String get payFullCash => 'نقداً بالكامل';

  @override
  String get payOnCredit => 'بالآجل';

  @override
  String get fillRemaining => 'املأ المبلغ المتبقي';

  @override
  String get paidNow => 'المدفوع الآن';

  @override
  String get pdcAmount => 'شيك مؤجل';

  @override
  String get onCredit => 'بالآجل';

  @override
  String get changeToGive => 'الباقي للعميل';

  @override
  String get balanceBefore => 'الرصيد قبل';

  @override
  String get balanceAfterSale => 'الرصيد بعد هذا البيع';

  @override
  String get creditBlockedTitle => 'الآجل غير مسموح';

  @override
  String get creditBlockedCashHint => 'يمكن للعميل الدفع نقداً أو بطريقة أخرى.';

  @override
  String get creditWarningTitle => 'تنبيه ائتماني';

  @override
  String get creditWarningConfirm =>
      'سيُسجَّل البيع ويُبلَّغ المشرف. هل تتابع؟';

  @override
  String get confirmAnyway => 'تابع رغم ذلك';

  @override
  String get creditReasonDisabled => 'البيع بالآجل متوقف من الشركة.';

  @override
  String get creditReasonCashOnly => 'هذا العميل يتعامل نقداً فقط.';

  @override
  String get creditReasonBlocked => 'هذا العميل محظور.';

  @override
  String get creditReasonOverdue => 'لدى العميل فواتير متأخرة لمدة طويلة.';

  @override
  String get creditReasonLimit => 'سيتم تجاوز الحد الائتماني.';

  @override
  String get paymentsExceedTotal => 'الدفعات أكبر من الإجمالي.';

  @override
  String get customerSignatureRequired => 'توقيع العميل مطلوب';

  @override
  String get signatureRequiredForSale => 'يجب أن يوقّع العميل على هذا البيع.';

  @override
  String get signatureSaved => 'تم حفظ التوقيع';

  @override
  String get pdcTitle => 'شيك مؤجل';

  @override
  String get pdcExplain =>
      'الشيك ليس نقداً: تبقى الفاتورة مفتوحة حتى صرف الشيك.';

  @override
  String get pdcDetailsMissing => 'بيانات الشيك ناقصة';

  @override
  String get pdcAddDetails => 'بيانات الشيك';

  @override
  String get pdcCheckNumberRequired => 'أدخل رقم الشيك وتاريخه.';

  @override
  String get pdcPhotoRequired => 'صوّر الشيك.';

  @override
  String get pdcNotCashHint => 'الشيكات المؤجلة لا تُحسب نقداً.';

  @override
  String get checkNumber => 'رقم الشيك';

  @override
  String get bankName => 'البنك';

  @override
  String get checkDate => 'تاريخ الشيك';

  @override
  String get checkPhoto => 'صورة الشيك';

  @override
  String get returnBasket => 'المرتجع';

  @override
  String get returnEmptyTitle => 'لا يوجد مرتجع بعد';

  @override
  String get returnEmptyMessage =>
      'أضف المنتجات التي يعيدها العميل. تلميح: استخدم آخر مبيعات للاختيار من المبيعات السابقة.';

  @override
  String get returnReason => 'السبب';

  @override
  String get returnReasonRequired => 'اختر سبباً لكل سطر.';

  @override
  String get returnPhotoRequired => 'الصورة مطلوبة لهذا السبب.';

  @override
  String get returnPhotoRequiredLabel => 'صورة (مطلوبة)';

  @override
  String get returnGoesToVan => 'تعود إلى مخزون الفان';

  @override
  String get returnGoesToQuarantine => 'تالف: يذهب للحجر وليس إلى الفان';

  @override
  String get returnGoesToQuarantineExpired =>
      'منتهي الصلاحية: يذهب للحجر وليس إلى الفان';

  @override
  String get expiryDate => 'تاريخ الانتهاء';

  @override
  String get returnSettlement => 'كيف يُعوَّض العميل؟';

  @override
  String get creditNote => 'إشعار دائن';

  @override
  String get cashRefund => 'استرداد نقدي';

  @override
  String get creditNoteHint => 'يُخصم المبلغ من رصيد العميل.';

  @override
  String get cashRefundHint => 'تعيد المبلغ من نقدك ويُخصم من النقد المتوقع.';

  @override
  String get returnTotal => 'إجمالي المرتجع';

  @override
  String get confirmReturn => 'تأكيد المرتجع';

  @override
  String get totalDue => 'إجمالي المستحق';

  @override
  String get paymentMode => 'طريقة الدفع';

  @override
  String get amountReceived => 'المبلغ المستلم';

  @override
  String get payAll => 'سداد الكل';

  @override
  String get allocateTo => 'تطبيق على';

  @override
  String get oldestFirst => 'الأقدم أولاً';

  @override
  String get chooseInvoices => 'اختيار فواتير';

  @override
  String get noOpenInvoicesToCollect =>
      'لا توجد فواتير مفتوحة لهذا العميل. تُحفظ الدفعة كرصيد للعميل.';

  @override
  String unallocatedCredit(String amount) {
    return '$amount تبقى كرصيد للعميل.';
  }

  @override
  String balanceAfterPayment(String amount) {
    return 'الرصيد بعد هذه الدفعة: $amount';
  }

  @override
  String get recordPayment => 'تسجيل الدفعة';

  @override
  String get modeCash => 'نقد';

  @override
  String get modeDigital => 'رقمي';

  @override
  String get modePdc => 'شيكات مؤجلة';

  @override
  String get loads => 'الحمولات';

  @override
  String get noLoadsTitle => 'لا توجد حمولات';

  @override
  String get noLoadsMessage => 'عندما يحمّل المستودع سيارتك ستظهر الحمولة هنا.';

  @override
  String get loadPending => 'بالانتظار';

  @override
  String get loadAccepted => 'مقبولة';

  @override
  String get loadDisputed => 'متنازع عليها';

  @override
  String loadLines(String count) {
    return '$count أسطر';
  }

  @override
  String get loadReviewHint =>
      'عُدّ ما هو موجود فعلاً في الفان. غيّر الكمية المستلمة عند وجود فرق.';

  @override
  String get markAllCorrect => 'الكل صحيح';

  @override
  String expectedQty(String qty) {
    return 'المتوقع: $qty';
  }

  @override
  String differenceQty(String qty) {
    return 'الفرق $qty';
  }

  @override
  String loadDifferences(String count) {
    return 'فروقات: $count';
  }

  @override
  String get loadDifferencesHint =>
      'ستُقبل الحمولة كمتنازع عليها وسيراجعها المشرف.';

  @override
  String get acceptLoad => 'قبول الحمولة';

  @override
  String get acceptWithDifferences => 'قبول مع الفروقات';

  @override
  String get signToAccept => 'وقّع لقبول الحمولة';

  @override
  String get loadSignatureRequired => 'التوقيع مطلوب لقبول الحمولة.';

  @override
  String get loadAcceptedOk => 'تم قبول الحمولة. تم تحديث المخزون.';

  @override
  String get loadAcceptedDisputed =>
      'تم قبول الحمولة مع فروقات. سيراجعها المشرف.';

  @override
  String get vanStock => 'مخزون الفان';

  @override
  String get filterInStock => 'متوفر';

  @override
  String get filterLow => 'منخفض';

  @override
  String get filterZero => 'منتهي';

  @override
  String get stockSkus => 'منتجات في الفان';

  @override
  String get stockValue => 'قيمة المخزون';

  @override
  String get stepSummary => 'الملخص';

  @override
  String get stepCount => 'المخزون';

  @override
  String get stepCash => 'النقد';

  @override
  String get stepSign => 'التوقيع';

  @override
  String get summarySales => 'مبيعات اليوم';

  @override
  String get summaryVisits => 'الزيارات المنتهية';

  @override
  String get summaryCollected => 'المحصّل';

  @override
  String get creditGiven => 'الائتمان الممنوح';

  @override
  String get cashRefunds => 'الاسترداد النقدي';

  @override
  String get expectedCash => 'النقد المتوقع';

  @override
  String expectedCashBreakdown(String cash, String refunds) {
    return 'النقد المستلم $cash، الاسترداد $refunds';
  }

  @override
  String settlementUnsynced(String count) {
    return '$count مستندات لم تُرسل إلى الخادم بعد. ستُرسل مع التسوية.';
  }

  @override
  String countProgress(String done, String total) {
    return 'تم عدّ $done من $total';
  }

  @override
  String get fillExpected => 'مطابق للمتوقع';

  @override
  String get counted => 'المعدود';

  @override
  String countScanned(String name) {
    return '$name +1';
  }

  @override
  String get countIncomplete => 'عُدّ كل المنتجات قبل الإرسال.';

  @override
  String get countNothingTitle => 'لا يوجد مخزون للعد';

  @override
  String get countNothingMessage => 'الفان فارغ ولم يُبع شيء اليوم.';

  @override
  String stockVarianceShort(String value) {
    return 'النقص: $value';
  }

  @override
  String stockVarianceOver(String value) {
    return 'الزيادة: $value';
  }

  @override
  String get stockVarianceNet => 'فرق المخزون';

  @override
  String get stockLinesCounted => 'الأسطر المعدودة';

  @override
  String get cashHandedOver => 'النقد المُسلَّم';

  @override
  String get cashVariance => 'فرق النقد';

  @override
  String get cashVarianceNone => 'النقد مطابق';

  @override
  String get cashVarianceShort => 'النقد ناقص';

  @override
  String get cashVarianceOver => 'النقد زائد';

  @override
  String get denominationCounter => 'عدّ الأوراق والعملات';

  @override
  String get settlementReview => 'المراجعة';

  @override
  String get enforceEmptyVanInfo =>
      'شركتك تُفرغ الفان في نهاية اليوم: ينقل المشرف المخزون غير المباع إلى المستودع.';

  @override
  String get signToSubmit => 'وقّع للإرسال';

  @override
  String get settlementLockHint =>
      'بعد الإرسال تتوقف المبيعات الجديدة حتى الغد، إلا إذا رفض المشرف التسوية.';

  @override
  String get submitSettlement => 'إرسال التسوية';

  @override
  String get submitSettlementTitle => 'إرسال التسوية؟';

  @override
  String get submitSettlementConfirm => 'سيُغلق اليوم على هذا الهاتف.';

  @override
  String get settlementSubmitted => 'تم الإرسال';

  @override
  String get settlementSubmittedMessage => 'وصلت التسوية إلى المشرف وسيعتمدها.';

  @override
  String get settlementApproved => 'معتمدة';

  @override
  String get settlementApprovedMessage => 'اعتمد المشرف تسويتك.';

  @override
  String get settlementRejectedMessage =>
      'رفض المشرف التسوية. اليوم مفتوح من جديد: صحّح وأعد الإرسال.';

  @override
  String get settlementWaitingSync => 'بانتظار الإرسال';

  @override
  String get settlementWaitingSyncMessage =>
      'التسوية محفوظة وستُرسل فور توفر الاتصال.';

  @override
  String get settlementNumber => 'التسوية';

  @override
  String get supervisorNote => 'ملاحظة المشرف';

  @override
  String get filterSales => 'المبيعات';

  @override
  String get filterReturns => 'المرتجعات';

  @override
  String get filterCollections => 'التحصيل';

  @override
  String get filterUnsynced => 'غير مرسل';

  @override
  String get noReceiptsTitle => 'لا توجد إيصالات بعد';

  @override
  String get noReceiptsMessage =>
      'تظهر هنا المبيعات والمرتجعات والتحصيلات التي تجريها.';

  @override
  String get docSale => 'بيع';

  @override
  String get docBooking => 'طلب';

  @override
  String get docReturn => 'مرتجع';

  @override
  String get docCollection => 'تحصيل';

  @override
  String get statusSynced => 'مُرسل';

  @override
  String get statusWaitingToSync => 'بانتظار الإرسال';

  @override
  String invoiceNumberValue(String number) {
    return 'رقم الفاتورة $number';
  }

  @override
  String get shareAsImage => 'مشاركة كصورة';

  @override
  String get shareAsPdf => 'مشاركة كـPDF';

  @override
  String printing(String device) {
    return 'جارٍ الطباعة على $device…';
  }

  @override
  String printedOk(String device) {
    return 'تمت الطباعة على $device';
  }

  @override
  String get printFailed => 'فشلت الطباعة';

  @override
  String get printerSettings => 'الطابعة';

  @override
  String get printErrBluetoothOff => 'البلوتوث متوقف. شغّله وأعد المحاولة.';

  @override
  String get printErrPermission =>
      'لا يُسمح للتطبيق باستخدام البلوتوث. اسمح به (الأجهزة القريبة) من إعدادات الهاتف.';

  @override
  String get printErrNoPrinter =>
      'لم تُختر طابعة. اخترها من الإعدادات > الطابعة.';

  @override
  String get printErrOutOfRange => 'الطابعة بعيدة أو متوقفة.';

  @override
  String get printErrConnect =>
      'تعذّر الاتصال بالطابعة. تأكد أنها تعمل ومقترنة وقريبة.';

  @override
  String get printErrWrite => 'انقطع الاتصال بالطابعة أثناء الطباعة.';

  @override
  String get printErrPaper => 'الطابعة بدون ورق.';

  @override
  String get printErrUnsupported =>
      'هذا الجهاز لا يستطيع الطباعة عبر البلوتوث. استخدم المشاركة.';

  @override
  String get printErrUnknown => 'فشلت الطباعة. أعد المحاولة أو شارك الإيصال.';

  @override
  String get noPrinterChosen => 'لم تُختر طابعة';

  @override
  String get printerConnected => 'متصلة';

  @override
  String get printerNotConnected => 'غير متصلة';

  @override
  String get printerReady => 'الطابعة جاهزة.';

  @override
  String get testPrint => 'طباعة تجريبية';

  @override
  String get testPrintSent => 'أُرسلت صفحة الاختبار إلى الطابعة.';

  @override
  String get removePrinter => 'إزالة الطابعة';

  @override
  String get paperWidth => 'الورق';

  @override
  String get paper58 => '58 مم (2 إنش)';

  @override
  String get paper80 => '80 مم (3 إنش)';

  @override
  String get printMode => 'نمط الطباعة';

  @override
  String get printModeRaster => 'صورة (عربي وشعار)';

  @override
  String get printModeText => 'نص (الأسرع)';

  @override
  String get printModeRasterHint =>
      'يُرسم الإيصال كصورة: العربية والشعار ورمز QR تُطبع بشكل صحيح. أبطأ قليلاً.';

  @override
  String get printModeTextHint =>
      'نص الطابعة العادي بالأحرف اللاتينية فقط. الأسرع بدون شعار ولا عربي.';

  @override
  String get copies => 'النسخ';

  @override
  String get autoPrintAfterSale => 'الطباعة بعد كل بيع';

  @override
  String get autoPrintHint => 'تُطبع فوراً عند وجود طابعة مهيأة.';

  @override
  String get openCashDrawer => 'فتح درج النقد';

  @override
  String get availablePrinters => 'الطابعات';

  @override
  String get scanForPrinters => 'بحث';

  @override
  String get noPrintersFound =>
      'لم يُعثر على طابعة. اقترنها أولاً من إعدادات البلوتوث ثم ابحث من جديد.';

  @override
  String get printerHintAndroid =>
      'يعرض أندرويد الطابعات المقترنة في إعدادات البلوتوث (البلوتوث الكلاسيكي الذي تستخدمه معظم الطابعات المحمولة). اقترن بالطابعة هناك أولاً.';

  @override
  String get printerHintIos =>
      'يستطيع الآيفون التواصل مع طابعات Bluetooth Low Energy فقط. معظم الطابعات المحمولة تستخدم البلوتوث الكلاسيكي ولا تعمل مع الآيفون: استخدم موديل BLE أو شارك الإيصال كـPDF.';

  @override
  String get fakePrinter => 'طابعة وهمية (تطوير)';

  @override
  String get printingSection => 'الطباعة';

  @override
  String get newCustomer => 'عميل جديد';

  @override
  String get customerCreatedLocally => 'تم حفظ العميل وسيُرسل إلى الخادم.';

  @override
  String get shopLocationCaptured => 'تم تحديد موقع المحل';

  @override
  String get shopPhoto => 'صورة المحل';

  @override
  String get newCustomerCashOnlyHint =>
      'يبدأ العملاء الجدد بالدفع النقدي فقط ويعتمدهم المشرف.';

  @override
  String get opVisitStart => 'بدء زيارة';

  @override
  String get opVisitEnd => 'إنهاء زيارة';

  @override
  String get opVanSale => 'بيع من الفان';

  @override
  String get opBooking => 'طلب حجز';

  @override
  String get opReturn => 'مرتجع';

  @override
  String get opPayment => 'دفعة';

  @override
  String get opLoadAccept => 'قبول حمولة';

  @override
  String get opSettlement => 'تسوية';

  @override
  String get opCustomerCreate => 'عميل جديد';

  @override
  String get codePeriodClosed => 'الفترة المحاسبية مغلقة.';

  @override
  String get codeSettlementClosed => 'تمت تسوية اليوم مسبقاً.';

  @override
  String get discardConfirm => 'تجاهل هذا العنصر؟';

  @override
  String get discardHappenedTitle => 'هذا حدث فعلاً';

  @override
  String get discardHappenedMessage =>
      'التجاهل يزيل أثره على المخزون والرصيد والنقد في هذا الهاتف، لكن البضاعة أو المال عند العميل فعلاً. تجاهل فقط إذا أخبرك المشرف.';

  @override
  String get discardUnderstand => 'أفهم، تجاهله';
}
