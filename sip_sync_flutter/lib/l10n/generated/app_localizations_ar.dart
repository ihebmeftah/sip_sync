// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'S&S';

  @override
  String get tagline => 'طاولات ونكهات ومقعد يعرف اسمك.';

  @override
  String get atmosphereTitle => 'مقعد يعرف اسمك';

  @override
  String get atmosphereBody => 'ادخل واطلب واستلم — المكان يعرف طاولتك مسبقاً.';

  @override
  String get authLead => 'مرحباً بعودتك';

  @override
  String get registerLead => 'أنشئ مقعدك';

  @override
  String get showPassword => 'إظهار كلمة المرور';

  @override
  String get hidePassword => 'إخفاء كلمة المرور';

  @override
  String get signIn => 'تسجيل الدخول';

  @override
  String get register => 'إنشاء حساب';

  @override
  String get signOut => 'تسجيل الخروج';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get password => 'كلمة المرور';

  @override
  String get username => 'اسم المستخدم';

  @override
  String get phone => 'رقم الهاتف';

  @override
  String get firstName => 'الاسم';

  @override
  String get lastName => 'اللقب';

  @override
  String get noAccount => 'جديد هنا؟ سجّل';

  @override
  String get hasAccount => 'لديك حساب؟ ادخل';

  @override
  String welcome(String name) {
    return 'مرحباً، $name';
  }

  @override
  String get rolesLabel => 'أدوارك';

  @override
  String get homeHint => 'نفس البريد يعمل إن أصبحت مالكاً أو موظفاً لاحقاً.';

  @override
  String get loading => 'جارٍ التحميل';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get noticeSaved => 'تم الحفظ.';

  @override
  String get noticeRemoved => 'تم الحذف.';

  @override
  String get empty => 'لا شيء بعد';

  @override
  String get language => 'اللغة';

  @override
  String get errorGeneric => 'حدث خطأ. حاول مجدداً.';

  @override
  String get errorInvalidInput => 'تحقق من النموذج وحاول مجدداً.';

  @override
  String get errorEmailTaken =>
      'هذا البريد لديه حساب بالفعل. سجّل الدخول أو استخدم بريدًا آخر.';

  @override
  String get errorUsernameTaken => 'اسم المستخدم محجوز.';

  @override
  String get errorPhoneTaken => 'رقم الهاتف محجوز.';

  @override
  String get errorInvalidCredentials => 'البريد أو كلمة المرور غير صحيحة.';

  @override
  String get errorAppAccessDenied =>
      'هذا الحساب لا يمكنه استخدام هذا التطبيق بعد.';

  @override
  String get errorNotAuthorized => 'ليست لديك صلاحية.';

  @override
  String get errorNotFound => 'غير موجود.';

  @override
  String get errorCannotDeleteDefaultAdmin =>
      'لا يمكن حذف حساب المسؤول الافتراضي.';

  @override
  String get errorPasswordTooWeak =>
      'ثماني أحرف على الأقل دون مسافات في الأطراف.';

  @override
  String get errorProfileIncomplete => 'أكمل التسجيل باسم المستخدم والهاتف.';

  @override
  String get onboardingSkip => 'تخطّي';

  @override
  String get onboardingNext => 'التالي';

  @override
  String get onboardingStart => 'ابدأ';

  @override
  String get onboardingFindTitle => 'اعثر على مكان قريب';

  @override
  String get onboardingFindBody =>
      'مقاهٍ ومطاعم وصالات حولك، مع المسافة إلى كل واحد.';

  @override
  String get onboardingPlaceTitle => 'حدّد مكانك';

  @override
  String get onboardingPlaceBody =>
      'اكتب عنواناً أو استخدم موقعك الحالي. نستخدمه فقط لترتيب الأماكن.';

  @override
  String get onboardingWalkTitle => 'شاهد المسافة سيراً';

  @override
  String get onboardingWalkBody =>
      'المسافة بالكيلومتر ووقت سير تقريبي، أو افتح الخريطة.';

  @override
  String get discoverLead => 'أماكن بالقرب منك';

  @override
  String get placeHint => 'العنوان أو الحي';

  @override
  String get useMyLocation => 'استخدم موقعي';

  @override
  String get currentPosition => 'موقعي الحالي';

  @override
  String get listMode => 'قائمة';

  @override
  String get mapMode => 'خريطة';

  @override
  String get nearbyFilter => 'بالقرب · 15 كم';

  @override
  String get allVenues => 'كل الأماكن';

  @override
  String get nearbyEmpty => 'لا شيء ضمن 15 كم. اعرض كل الأماكن.';

  @override
  String get showAllVenues => 'عرض الكل';

  @override
  String get setPlacePrompt => 'أضف عنوانك أو موقعك لترى المسافة ووقت السير.';

  @override
  String walkAway(int minutes) {
    return 'حوالي $minutes د سيراً';
  }

  @override
  String distanceKm(String distance) {
    return '$distance كم';
  }

  @override
  String hoursRange(String open, String close) {
    return '$open–$close';
  }

  @override
  String get errorPlaceLookup => 'تعذّر العثور على هذا العنوان.';

  @override
  String get errorLocationDenied =>
      'إذن الموقع مغلق. اكتب عنواناً بدلاً من ذلك.';

  @override
  String get errorLocationDisabled =>
      'خدمات الموقع متوقفة. فعّلها أو اكتب عنوانًا.';

  @override
  String get errorLocationFailed =>
      'تعذّرت قراءة موقعك. أعد المحاولة أو اكتب عنوانًا.';

  @override
  String get osmAttribution => '© مساهمو OpenStreetMap';

  @override
  String get noVenues => 'لا أماكن بعد.';

  @override
  String get validationRequired => 'هذا الحقل مطلوب.';

  @override
  String get validationEmail => 'أدخل بريداً صالحاً.';

  @override
  String get validationPassword =>
      'استخدم 8 أحرف على الأقل دون مسافات في البداية أو النهاية.';

  @override
  String get validationPhone => 'أدخل رقم هاتف مع رمز الدولة، مثل +216…';

  @override
  String get validationPhoneCountry =>
      'رمز الدولة غير مدعوم. اختر رمزاً مدعوماً.';

  @override
  String get phoneCountryCode => 'الرمز';

  @override
  String phoneCountryHint(String code) {
    return 'الدولة: $code';
  }

  @override
  String get close => 'إغلاق';

  @override
  String get back => 'رجوع';

  @override
  String get menu => 'القائمة';

  @override
  String availableTables(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count طاولة متاحة',
      many: '$count طاولة متاحة',
      few: '$count طاولات متاحة',
      two: 'طاولتان متاحتان',
      one: 'طاولة واحدة متاحة',
      zero: 'لا توجد طاولات متاحة',
    );
    return '$_temp0';
  }

  @override
  String get previewCategories => 'أبرز الفئات';

  @override
  String get previewArticles => 'أبرز الأطباق';

  @override
  String articleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count طبق',
      many: '$count طبقاً',
      few: '$count أطباق',
      two: 'طبقان',
      one: 'طبق واحد',
      zero: 'لا أطباق',
    );
    return '$_temp0';
  }

  @override
  String get emptyMenuPreview => 'لا شيء في القائمة بعد.';

  @override
  String get emptyMenu => 'لم تنشر هذه الدار قائمة بعد.';

  @override
  String get emptyMenuSection => 'لا شيء في هذا القسم بعد.';

  @override
  String get seeAll => 'عرض الكل';

  @override
  String tableNumber(int number) {
    return 'طاولة $number';
  }

  @override
  String get discoveryTab => 'استكشاف';

  @override
  String get ordersTab => 'الطلبات';

  @override
  String get filterToday => 'اليوم';

  @override
  String get filterLastWeek => 'الأسبوع الماضي';

  @override
  String get filterLastMonth => 'الشهر الماضي';

  @override
  String get emptyOrders => 'لا طلبات في هذه الفترة.';

  @override
  String orderItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count طبق',
      many: '$count طبقاً',
      few: '$count أطباق',
      two: 'طبقان',
      one: 'طبق واحد',
      zero: 'لا أطباق',
    );
    return '$_temp0';
  }

  @override
  String get orderStatusProgress => 'قيد التنفيذ';

  @override
  String get orderStatusPayed => 'مدفوع';

  @override
  String get orderStatusCancelled => 'ملغى';

  @override
  String get cancelReasonOutOfStock => 'نفد مكوّن';

  @override
  String get cancelReasonClosingSoon => 'وقت الإغلاق يقترب';

  @override
  String get cancelReasonWorkBreakdown => 'عطل في العمل، حاول لاحقاً';

  @override
  String get cancelReasonCustomerRequest => 'أُلغي بناءً على طلب الزبون';

  @override
  String get openOrderNote => 'المطبخ يحضّر طلبك';

  @override
  String get openOrderLead => 'تابع كل طبق حتى لحظة الدفع.';

  @override
  String get openOrderDetails => 'التفاصيل';

  @override
  String get itemStatusPicked => 'في المطبخ';

  @override
  String get itemStatusReady => 'جاهز';

  @override
  String get itemStatusServed => 'تم التقديم';

  @override
  String get scanTable => 'مسح الطاولة';

  @override
  String get changeTable => 'تغيير الطاولة';

  @override
  String get scanTableHint => 'وجّه الكاميرا إلى رمز QR على طاولتك.';

  @override
  String get tableScanInvalid => 'هذا الرمز ليس رمز طاولة في Sip Sync.';

  @override
  String get tableScanUnknown => 'هذا الرمز لا يطابق طاولة نشطة.';

  @override
  String get tableScanCamera =>
      'الكاميرا غير متاحة. اسمح بالوصول إليها من الإعدادات ثم أعد المحاولة.';

  @override
  String get yourTable => 'طاولتك';

  @override
  String seatedAt(int number) {
    return 'أنت على الطاولة $number';
  }

  @override
  String tableChanged(int number) {
    return 'تم تغيير الطاولة. أنت الآن على الطاولة $number.';
  }

  @override
  String get addArticle => 'إضافة';

  @override
  String articleOutOfStock(String names) {
    return 'نفد المخزون: $names';
  }

  @override
  String get removeArticle => 'إزالة';

  @override
  String get passOrder => 'إرسال الطلب';

  @override
  String get yourOrder => 'طلبك';

  @override
  String get orderEmpty => 'أضف طبقاً قبل إرسال الطلب.';

  @override
  String get scanTableToOrder => 'امسح رمز QR على طاولتك لإرسال الطلب.';

  @override
  String cartSummary(int count, String total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count طبق',
      many: '$count طبقاً',
      few: '$count أطباق',
      two: 'طبقان',
      one: 'طبق واحد',
    );
    return '$_temp0 · $total';
  }

  @override
  String get total => 'المجموع';

  @override
  String get orderSent => 'أُرسل إلى المطبخ';

  @override
  String get orderCancelWindowNote =>
      'لا يمكن إلغاء صنف بعد تقديمه أو دفعه. إذا قُدِّم أي صنف أو دُفع، لا يمكن إلغاء الطلب كاملاً.';

  @override
  String orderRef(int ref) {
    return 'طلب #$ref';
  }

  @override
  String lineQuantity(int count, String name) {
    return '$count × $name';
  }

  @override
  String get errorTableOccupied => 'هذه الطاولة لديها طلب مفتوح.';

  @override
  String get errorInsufficientStock => 'أحد أصناف هذا الطلب لم يعد متاحاً.';

  @override
  String get errorAppendNotAllowed =>
      'هذا المكان لا يسمح بإضافة أطباق إلى طلب مفتوح.';

  @override
  String get currentOrder => 'الطلب الحالي';

  @override
  String get orderHistory => 'سجل الطلبات';

  @override
  String get addToOrder => 'إضافة إلى الطلب';

  @override
  String get scanDisabled => 'المسح غير متاح أثناء وجود طلب قيد التنفيذ.';

  @override
  String get orderKeepsYouHere => 'ادفع هذا الطلب قبل العودة إلى الخريطة.';

  @override
  String seatCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مقعد',
      many: '$count مقعداً',
      few: '$count مقاعد',
      two: 'مقعدان',
      one: 'مقعد واحد',
      zero: 'لا مقاعد',
    );
    return '$_temp0';
  }

  @override
  String get venueTypeCafe => 'مقهى';

  @override
  String get venueTypeRestaurant => 'مطعم';

  @override
  String get venueTypeLounge => 'لاونج';

  @override
  String get venueTypeBar => 'بار';

  @override
  String get errorPackLimit => 'بلغت هذه الباقة حدها.';

  @override
  String get errorPackFeature => 'هذه الباقة لا تشمل ذلك.';

  @override
  String get errorPackLimitEmployees => 'بلغت هذه الباقة حد الموظفين.';

  @override
  String get errorPackLimitTables => 'بلغت هذه الباقة حد الطاولات.';

  @override
  String get errorPackLimitCategories => 'بلغت هذه الباقة حد الفئات.';

  @override
  String get errorPackLimitArticles => 'بلغت هذه الباقة حد الأصناف.';

  @override
  String get errorPackLimitIngredients => 'بلغت هذه الباقة حد المكونات.';

  @override
  String get errorPackFeatureOrdering => 'هذه الباقة لا تشمل طلبات الزبائن.';

  @override
  String get errorPackFeatureInventory => 'هذه الباقة لا تشمل المخزون.';

  @override
  String get errorPackFeatureAppend =>
      'هذه الباقة لا تشمل إضافة أصناف إلى طلب مفتوح.';

  @override
  String get errorPackFeatureMultiOrder =>
      'هذه الباقة لا تشمل أكثر من طلب على الطاولة.';

  @override
  String get errorPackFeatureStrict =>
      'هذه الباقة لا تشمل خطوات الطلب الصارمة.';

  @override
  String get errorPackFeatureAccess =>
      'هذه الباقة لا تشمل ملفات صلاحيات مخصصة.';

  @override
  String get errorPackFeatureQr => 'هذه الباقة لا تشمل رموز QR للطاولات.';

  @override
  String get reserveTable => 'اطلب حجزاً';

  @override
  String get signInToReserve => 'سجّل الدخول لطلب حجز';

  @override
  String get reservationBook => 'اطلب';

  @override
  String get reservationMine => 'حجوزاتي';

  @override
  String get reservationEmpty => 'ليس لديك حجوزات قادمة.';

  @override
  String get reservationDate => 'التاريخ';

  @override
  String get reservationStart => 'البداية';

  @override
  String get reservationEnd => 'النهاية';

  @override
  String get reservationCancel => 'إلغاء الحجز';

  @override
  String get reservationStatusRequested => 'طلب';

  @override
  String get reservationStatusConfirmed => 'مؤكد';

  @override
  String get reservationStatusArrived => 'وصل';

  @override
  String get reservationStatusCancelled => 'ملغى';

  @override
  String get reservationStatusNoShow => 'لم يحضر';

  @override
  String get reservationAwaitingConfirmation => 'بانتظار تأكيد المكان';

  @override
  String get reservationAwaitingTable => 'مؤكد. سيعيّن المكان طاولة.';

  @override
  String get reservationSoon => 'يبدأ قريباً';

  @override
  String get reservationHolding => 'بانتظار تأكيد المكان للوصول';

  @override
  String get reservationHeldOrder =>
      'هذه الطاولة محجوزة إلى أن يؤكد المكان وصول الضيوف.';

  @override
  String get reservationWindow => 'اختر وقت بداية لاحقاً.';

  @override
  String get errorPackFeatureReservations => 'هذه الباقة لا تشمل الحجوزات.';

  @override
  String get errorPackLimitReservations =>
      'بلغت هذه الباقة حد الحجوزات لهذا اليوم.';

  @override
  String get errorOrderReservationHeld =>
      'هذه الطاولة محجوزة إلى أن يؤكد المكان الوصول.';

  @override
  String get errorCustomerOrderingDisabled => 'هذا المكان أوقف الطلبات.';

  @override
  String get errorOrderRegisterRequired => 'صندوق هذا المكان مغلق.';

  @override
  String get errorPackFeatureCashRegister => 'هذه الباقة لا تشمل الصندوق.';

  @override
  String get errorReservationsDisabled => 'هذا المكان أوقف الحجوزات.';

  @override
  String get errorReservationOverlap => 'طاولة محجوزة بالفعل في هذا الوقت.';

  @override
  String get errorReservationNotFound => 'لا يوجد حجز مطابق.';

  @override
  String get errorPackPaidActive => 'هذا المكان على باقة مدفوعة.';

  @override
  String get orderingUnavailable =>
      'باقة هذا المكان لا تشمل الطلب من التطبيق. يمكنك تصفح القائمة.';

  @override
  String get previousPage => 'السابق';

  @override
  String get nextPage => 'التالي';

  @override
  String pageOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get loadingMore => 'جارٍ تحميل المزيد…';

  @override
  String get venueOverview => 'نظرة عامة';

  @override
  String get venueScan => 'مسح';

  @override
  String get venueProfile => 'الملف';

  @override
  String get notifications => 'الإشعارات';

  @override
  String get notificationsReady => 'لا جديد الآن.';

  @override
  String get notificationThisVenue => 'هذا المكان';

  @override
  String get notificationThisMonth => 'هذا الشهر';

  @override
  String get notificationUnreadOnly => 'غير المقروء';

  @override
  String get notificationMarkAllRead => 'تعليم الكل كمقروء';

  @override
  String get notificationMarkRead => 'تعليم كمقروء';

  @override
  String get notificationViewAll => 'عرض الكل';

  @override
  String notificationLineStatus(String article, String status) {
    return '$article أصبح $status';
  }

  @override
  String notificationLineCancelled(String article, String reason) {
    return 'أُلغي $article. $reason';
  }

  @override
  String notificationOrderStatus(int ref, String status) {
    return 'الطلب $ref أصبح $status';
  }

  @override
  String notificationOrderCancelled(int ref, String reason) {
    return 'أُلغي الطلب $ref. $reason';
  }

  @override
  String get notificationReservationAccepted => 'تم قبول حجزك';

  @override
  String get notificationReservationCancelled => 'تم إلغاء حجزك';

  @override
  String get notificationReservationRequested => 'تم طلب حجز';

  @override
  String get profileTitle => 'الملف';

  @override
  String get profileReady => 'ملفك جاهز.';

  @override
  String get profileHint =>
      'حدّث اسمك ورقم هاتفك. يبقى البريد عنوان تسجيل الدخول.';

  @override
  String get emailLocked => 'البريد مرتبط بتسجيل الدخول ولا يمكن تغييره هنا.';

  @override
  String get saveProfile => 'حفظ الملف';

  @override
  String get profileSaved => 'تم تحديث الملف.';

  @override
  String get changePassword => 'تغيير كلمة المرور';

  @override
  String get changePasswordHint => 'سيتم تسجيل الخروج من الأجهزة الأخرى.';

  @override
  String get currentPassword => 'كلمة المرور الحالية';

  @override
  String get newPassword => 'كلمة المرور الجديدة';

  @override
  String get confirmPassword => 'تأكيد كلمة المرور';

  @override
  String get updatePassword => 'تحديث كلمة المرور';

  @override
  String get passwordChanged => 'تم تحديث كلمة المرور.';

  @override
  String get validationPasswordMatch => 'كلمتا المرور غير متطابقتين.';

  @override
  String get reserveNow => 'احجز الآن';

  @override
  String get ordersThisVenue => 'هذا المكان';

  @override
  String get emptyVenueOrders => 'لا طلبات في هذا المكان خلال هذه الفترة.';

  @override
  String get errorCannotReachServer =>
      'تعذّر الوصول إلى الخادم. تحقّق من الاتصال وأعد المحاولة.';

  @override
  String get errorSessionExpired => 'انتهت جلستك. سجّل الدخول من جديد.';

  @override
  String get errorServer => 'حدثت مشكلة في الخادم. أعد المحاولة بعد قليل.';

  @override
  String get pageNotFound => 'هذه الصفحة غير موجودة.';

  @override
  String get goHome => 'الذهاب إلى الصفحة الرئيسية';

  @override
  String get errorAccountDisabled => 'حساب الموظف معطّل.';

  @override
  String get placeNoMatch => 'لا يوجد عنوان مطابق. جرّب اسم شارع أو مدينة.';

  @override
  String get mapTilesFailed =>
      'تعذّر تحميل خلفية الخريطة. ما زالت العلامات تعمل.';

  @override
  String get cartLimit => 'لا يمكن للطلب أن يحتوي على المزيد من هذا.';

  @override
  String get orderFailedTable =>
      'لهذه الطاولة طلب مفتوح بالفعل. امسح طاولة أخرى أو اسأل الموظفين. أطباقك محفوظة.';

  @override
  String get orderFailedStock =>
      'نفد شيء من هذا الطلب. أزله ثم أرسل الطلب من جديد.';

  @override
  String get orderFailedRegister =>
      'صندوق هذا المكان مغلق ولا يمكنه استقبال الطلبات الآن. اسأل الموظفين. أطباقك محفوظة.';

  @override
  String get orderFailedGone =>
      'لم يعد أحد الأطباق أو طاولتك متاحًا. أزل الطبق أو امسح الطاولة من جديد.';

  @override
  String get orderFailedClosed =>
      'أُغلق طلبك المفتوح. امسح طاولتك لبدء طلب جديد. أطباقك محفوظة.';

  @override
  String get orderFailedNoAnswer =>
      'لا رد من الخادم. أطباقك محفوظة. أعد المحاولة: نتحقق أولًا من وصول الطلب حتى لا يُرسل مرتين.';

  @override
  String get dishUnavailable => 'لم يعد متاحًا';

  @override
  String get reservationCancelAsk => 'هل تريد إلغاء هذا الحجز؟';

  @override
  String get reservationKeep => 'الاحتفاظ به';

  @override
  String get reservationCancelDone => 'تم إلغاء الحجز.';

  @override
  String get reservationSent => 'أُرسل الطلب. سيؤكده المكان.';

  @override
  String get errorCurrentPassword => 'كلمة المرور الحالية غير صحيحة.';

  @override
  String get browseMenu => 'تصفح القائمة';

  @override
  String get reviewOrder => 'مراجعة الطلب';

  @override
  String get signOutAsk => 'هل تريد تسجيل الخروج من هذا الحساب؟';

  @override
  String get cancel => 'إلغاء';

  @override
  String get reservationLead =>
      'اختر التاريخ ووقت البداية، ثم يؤكد المكان طلبك.';
}
