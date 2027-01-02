// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'S&S office';

  @override
  String get tagline => 'المشغّلون والمستأجرون ومسؤول المنصة.';

  @override
  String get atmosphereTitle => 'ابقِ المنصة نزيهة';

  @override
  String get atmosphereBody =>
      'مسؤولون فائقون ومشغّلون. الصلاحيات لا تعيش في العميل.';

  @override
  String get authLead => 'دخول لوحة التحكم';

  @override
  String get registerLead => 'اطلب وصولاً للوحة';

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
  String get addEmployee => 'إضافة موظف';

  @override
  String get employees => 'الفريق';

  @override
  String get staff => 'مستخدمو المكتب';

  @override
  String get addStaff => 'إضافة مستخدم مكتب';

  @override
  String get adminFlag => 'مسؤول';

  @override
  String get defaultAdminFlag => 'افتراضي';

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
  String get errorEmailTaken => 'هذا البريد مستخدم بكلمة مرور مختلفة.';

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
  String get errorAccountDisabled => 'هذا الحساب معطّل.';

  @override
  String get errorCannotDisableDefaultAdmin =>
      'لا يمكن تعطيل حساب المسؤول الافتراضي.';

  @override
  String get errorCannotDisableSelf => 'لا يمكنك تعطيل حسابك.';

  @override
  String get navStats => 'الإحصاءات';

  @override
  String get navUsers => 'المستخدمون';

  @override
  String get navCustomers => 'العملاء';

  @override
  String get navBuildings => 'المباني';

  @override
  String get navCountries => 'البلدان / الخرائط';

  @override
  String get navPacks => 'الباقات';

  @override
  String get navSection => 'المنصة';

  @override
  String get statsTitle => 'الإحصاءات';

  @override
  String get customersTitle => 'العملاء';

  @override
  String get customersSubtitle => 'المالكون والعملاء على المنصة.';

  @override
  String get tabOwners => 'المالكون';

  @override
  String get tabCustomers => 'العملاء';

  @override
  String get createdAt => 'تاريخ الإنشاء';

  @override
  String accountCreated(String when) {
    return 'أُنشئ في $when';
  }

  @override
  String get packsTitle => 'الباقات';

  @override
  String get usersTitle => 'المستخدمون';

  @override
  String get usersSubtitle =>
      'حسابات المكتب التي يمكنها الدخول إلى هذه اللوحة.';

  @override
  String get buildingsTitle => 'المباني';

  @override
  String get buildingsSubtitle =>
      'كل الأماكن على المنصة. ابحث بالاسم أو المالك أو العنوان، وصفِّ حسب الباقة.';

  @override
  String get buildingSearchLabel => 'بحث';

  @override
  String get buildingSearchHint => 'اسم المكان أو المالك أو العنوان';

  @override
  String get buildingSearchAction => 'بحث';

  @override
  String get buildingPackFilter => 'الباقة';

  @override
  String get buildingPackAll => 'كل الباقات';

  @override
  String get buildingsFilterEmpty => 'لا توجد أماكن مطابقة لهذا البحث.';

  @override
  String get createUser => 'إنشاء مستخدم';

  @override
  String get editUser => 'تحديث المستخدم';

  @override
  String get save => 'حفظ';

  @override
  String get cancel => 'إلغاء';

  @override
  String get close => 'إغلاق';

  @override
  String get enabled => 'مفعّل';

  @override
  String get disabled => 'معطّل';

  @override
  String get status => 'الحالة';

  @override
  String get owner => 'المالك';

  @override
  String get contact => 'التواصل';

  @override
  String get buildingType => 'النوع';

  @override
  String get address => 'العنوان';

  @override
  String get location => 'الموقع';

  @override
  String get currency => 'العملة';

  @override
  String get country => 'البلد';

  @override
  String countryLabeled(String name, String code) {
    return '$name ($code)';
  }

  @override
  String get countriesTitle => 'البلدان / الخرائط';

  @override
  String get countriesSubtitle => 'عدد الأماكن في كل بلد.';

  @override
  String countryVenueCount(int count) {
    return '$count أماكن';
  }

  @override
  String get osmAttribution => '© مساهمو OpenStreetMap';

  @override
  String coordinates(String lat, String lng) {
    return '$lat، $lng';
  }

  @override
  String get passwordOptional => 'كلمة مرور جديدة (اختياري)';

  @override
  String get deleteUser => 'حذف المستخدم';

  @override
  String deleteUserConfirm(String name) {
    return 'حذف $name؟ سيفقد الوصول إلى اللوحة.';
  }

  @override
  String get viewDetails => 'التفاصيل';

  @override
  String get enabledLockedDefault => 'يبقى المسؤول الافتراضي مفعّلاً.';

  @override
  String get enabledLockedSelf => 'لا يمكنك تعطيل الحساب الذي تستخدمه.';

  @override
  String get packsSubtitle =>
      'الباقات العامة تظهر في التطبيقات ليتمكن المالك من الترقية. الباقات الخاصة تُمنح لمالكين محددين.';

  @override
  String get createPack => 'إنشاء باقة';

  @override
  String get editPack => 'تحديث الباقة';

  @override
  String get packCode => 'الرمز';

  @override
  String get packName => 'الاسم';

  @override
  String get packMonthly => 'السعر الشهري (د.ت)';

  @override
  String get packAnnual => 'السعر السنوي (د.ت)';

  @override
  String get packAnnualHint => 'اترك السعر السنوي فارغًا لعرض الشهري فقط.';

  @override
  String get packFee => 'رسوم تطبيق الزبون (%)';

  @override
  String get packFeeHint =>
      'تُحسب على طلبات تطبيق الزبون. تذاكر الموظفين تبقى 0٪.';

  @override
  String get packPublic => 'عامة';

  @override
  String get packPrivate => 'خاصة';

  @override
  String get packPublicHint =>
      'يرى المالكون هذه الباقة في التطبيقات ويمكنهم الترقية إليها.';

  @override
  String get packPrivateHint => 'هذه الباقة لا تظهر في التطبيقات.';

  @override
  String get packEnabled => 'مفعّلة';

  @override
  String get packEnabledHint =>
      'الباقة المعطّلة تبقى خارج القائمة العامة. الأماكن التي تستخدمها تُبقيها.';

  @override
  String get packSortOrder => 'الترتيب';

  @override
  String get packLimits => 'الحدود';

  @override
  String get packUnlimitedHint => 'اترك الحد فارغًا بلا سقف.';

  @override
  String get packCapabilities => 'الإمكانات';

  @override
  String get capMaxEmployees => 'الموظفون';

  @override
  String get capMaxEmployeesHint =>
      'عدد حسابات الموظفين التي يمكن لهذا المكان أن يملكها.';

  @override
  String get capMaxTables => 'الطاولات';

  @override
  String get capMaxTablesHint => 'عدد الطاولات التي يمكن لهذا المكان إضافتها.';

  @override
  String get capMaxCategories => 'التصنيفات';

  @override
  String get capMaxCategoriesHint =>
      'عدد تصنيفات القائمة التي يمكن لهذا المكان إضافتها.';

  @override
  String get capMaxArticles => 'الأصناف';

  @override
  String get capMaxArticlesHint =>
      'عدد الأصناف المعروضة للبيع التي يمكن لهذا المكان إضافتها.';

  @override
  String get capMaxIngredients => 'المكونات';

  @override
  String get capMaxIngredientsHint =>
      'عدد مكونات المخزون التي يمكن لهذا المكان إضافتها.';

  @override
  String get capCustomerDiscovery => 'خريطة الزبائن';

  @override
  String get capCustomerDiscoveryHint => 'يظهر المكان على خريطة الزبائن.';

  @override
  String get capTableQr => 'رمز الطاولة';

  @override
  String get capTableQrHint => 'يمكن للفريق طباعة رموز الطاولات ومسحها.';

  @override
  String get capCustomerOrdering => 'طلب الزبون';

  @override
  String get capCustomerOrderingHint =>
      'يمكن للزبون تمرير طلب من القائمة بعد مسح رمز الطاولة.';

  @override
  String get capInventory => 'المخزون والوصفات';

  @override
  String get capInventoryHint =>
      'الوصفات ومستوى المخزون وإعادة التزويد والخصم عند الطلب.';

  @override
  String get capAllowAppending => 'إضافة أصناف إلى طلب';

  @override
  String get capAllowAppendingHint =>
      'يمكن للمكان السماح بإضافة أصناف إلى طلب مفتوح.';

  @override
  String get capTableMultiOrder => 'عدة طلبات على الطاولة';

  @override
  String get capTableMultiOrderHint =>
      'يمكن للمكان السماح بأكثر من طلب مفتوح على الطاولة نفسها.';

  @override
  String get capStrictMode => 'خطوات المطبخ الصارمة';

  @override
  String get capStrictModeHint =>
      'يمكن للمكان فرض الخطوات بالترتيب: مأخوذ، جاهز، مُقدَّم، ثم مدفوع.';

  @override
  String get capCustomAccess => 'ملفات صلاحيات مخصصة';

  @override
  String get capCustomAccessHint =>
      'يمكن للمالك إضافة ملفات صلاحيات غير النادل والمدير والباريستا.';

  @override
  String get capReservations => 'الحجوزات';

  @override
  String get capReservationsHint =>
      'يمكن للموظفين والزبائن حجز الطاولات. يسري حد يومي إذا تم ضبطه.';

  @override
  String get capCashRegister => 'الصندوق';

  @override
  String get capCashRegisterHint =>
      'يمكن للمكان اشتراط صندوق مفتوح. الطلبات ولوحة المتابعة تتبعان تلك الوردية.';

  @override
  String get errorPackFeatureCashRegister => 'هذه الباقة لا تشمل الصندوق.';

  @override
  String get capMaxReservations => 'حجوزات في اليوم';

  @override
  String get capMaxReservationsHint =>
      'اتركه فارغاً بلا حد. يُحسب كل حجز غير ملغى يبدأ في تاريخ UTC واحد.';

  @override
  String packPriceMonth(String price) {
    return '$price د.ت / شهر';
  }

  @override
  String packPriceYear(String price) {
    return '$price د.ت / سنة';
  }

  @override
  String get packSystem => 'نظام';

  @override
  String get deletePack => 'حذف الباقة';

  @override
  String deletePackConfirm(String name) {
    return 'حذف $name؟';
  }

  @override
  String get errorPackCodeTaken => 'هذا الرمز مستخدم بالفعل.';

  @override
  String get errorCannotDeleteSystemPack => 'لا يمكن حذف الباقة المجانية.';

  @override
  String get errorPackInUse => 'ما زال مكان يستخدم هذه الباقة.';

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
  String get errorPackFeatureReservations => 'هذه الباقة لا تشمل الحجوزات.';

  @override
  String get errorPackLimitReservations =>
      'بلغت هذه الباقة حد الحجوزات لهذا اليوم.';

  @override
  String get errorPackPaidActive =>
      'هذا المكان على باقة مدفوعة. يمكن تعيين باقة أخرى بعد انتهاء المدة.';

  @override
  String get packHistoryTitle => 'سجل الباقات';

  @override
  String get packHistoryCurrent => 'الحالية';

  @override
  String get packEndReplaced => 'استُبدلت';

  @override
  String get packEndExpired => 'انتهت';

  @override
  String get packPaidLocked =>
      'هذا المكان على باقة مدفوعة. يمكن تعيين باقة أخرى بعد انتهاء المدة.';

  @override
  String get buildingDetailTitle => 'المكان';

  @override
  String get buildingDetailSubtitle =>
      'التواصل والباقة والعائد والعدادات لهذا المكان.';

  @override
  String get buildingTabDetails => 'التفاصيل';

  @override
  String get buildingTabPack => 'الباقة';

  @override
  String get buildingTabGain => 'العائد';

  @override
  String get buildingTabStats => 'الإحصاءات';

  @override
  String get assignPack => 'تعيين باقة';

  @override
  String get packBillingDaily => 'يومي';

  @override
  String get packBillingMonthly => 'شهري';

  @override
  String get packBillingYearly => 'سنوي';

  @override
  String packExpiresOn(String date) {
    return 'يعود إلى المجاني في $date';
  }

  @override
  String get packExpiresNever => 'الباقة المجانية. بلا تاريخ انتهاء.';

  @override
  String get packTermHint =>
      'المدة اليومية لا تتجاوز 20 يوماً. المدة الشهرية تنتهي بعد شهر على الأقل. المدة السنوية تنتهي بعد سنة على الأقل. يمكنك تأخير التاريخ.';

  @override
  String get packChangeDate => 'تغيير التاريخ';

  @override
  String get packAssignConfirm => 'تعيين';

  @override
  String get packDailyStartsMonthly => 'أكثر من 20 يوماً يبدأ مدة شهرية.';

  @override
  String get validationPackExpiry => 'اختر تاريخاً بعد اليوم.';

  @override
  String get validationPackMonthlyMin =>
      'المدة الشهرية تنتهي بعد شهر على الأقل من اليوم.';

  @override
  String get validationPackYearlyMin =>
      'المدة السنوية تنتهي بعد سنة على الأقل من اليوم.';

  @override
  String get quickCreatePack => 'إنشاء باقة خاصة';

  @override
  String get quickCreatePackHint =>
      'الباقة الجديدة تكون خاصة ولا تظهر في القائمة العامة.';

  @override
  String packFeeLabel(String fee) {
    return '$fee% على طلبات تطبيق الزبون';
  }

  @override
  String get packNoLimit => 'بدون حد';

  @override
  String get gainHint =>
      'سعر الباقة الشهري، إضافة إلى عمولة طلبات الزبائن. تذاكر الموظفين غير محسوبة.';

  @override
  String get gainMonthly => 'الاشتراك الشهري';

  @override
  String get gainFeeRate => 'عمولة تطبيق الزبون';

  @override
  String get gainCustomerOrders => 'طلبات الزبائن';

  @override
  String get gainCustomerSales => 'مبيعات تطبيق الزبون';

  @override
  String get gainFeeEarned => 'العمولة المحصّلة';

  @override
  String get statCategories => 'التصنيفات';

  @override
  String get statArticles => 'المواد';

  @override
  String get statTables => 'الطاولات';

  @override
  String get statOrders => 'الطلبات';

  @override
  String get statsSubtitle =>
      'الأشخاص والأماكن والطلبات، ومن على كل باقة عامة.';

  @override
  String get statOwners => 'المالكون';

  @override
  String get statCustomers => 'الزبائن';

  @override
  String get statVenues => 'الأماكن';

  @override
  String get statEmployees => 'الموظفون';

  @override
  String get statSubscription => 'الاشتراكات الشهرية';

  @override
  String get publicPacksTitle => 'الباقات العامة';

  @override
  String get publicPacksSubtitle =>
      'الأماكن والمالكون الموجودون حالياً على كل باقة عامة.';

  @override
  String get validationRequired => 'هذا الحقل مطلوب.';

  @override
  String get validationEmail => 'أدخل بريداً إلكترونياً صالحاً.';

  @override
  String get validationPassword =>
      '8 أحرف على الأقل، بدون مسافة في البداية أو النهاية.';

  @override
  String get validationPhone => 'أدخل رقماً مع رمز البلد، مثل ‎+216…';

  @override
  String get validationPackCode => 'ابدأ بحرف، ثم أحرف أو أرقام أو _.';

  @override
  String get validationPackMoney => 'أدخل سعراً بالدينار، حتى 3 أرقام عشرية.';

  @override
  String get validationPackFee => 'أدخل نسبة بين 0 و 100.';

  @override
  String get validationPackSort => 'أدخل عدداً صحيحاً.';

  @override
  String get validationPackLimit => 'أدخل رقماً، أو اتركه فارغاً بلا حد.';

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
  String get validationEmailTaken =>
      'هذا البريد الإلكتروني مستخدم من قبل مستخدم آخر في لوحة الإدارة.';

  @override
  String get validationPackName => 'استخدم 80 حرفًا كحد أقصى.';

  @override
  String get validationPackMoneyMax => 'أدخل 1,000,000 دينار كحد أقصى.';

  @override
  String get validationPackLimitMax =>
      'أدخل 100,000 كحد أقصى، أو اتركه فارغًا بدون حد.';

  @override
  String get buildingTypeCafe => 'مقهى';

  @override
  String get buildingTypeRestaurant => 'مطعم';

  @override
  String get buildingTypeLounge => 'لاونج';

  @override
  String get buildingTypeBar => 'بار';
}
