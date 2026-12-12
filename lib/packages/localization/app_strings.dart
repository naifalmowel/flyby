class AppStrings {
  final String languageCode;

  AppStrings(this.languageCode);

  bool get isArabic => languageCode == 'ar';

  String get appTitle => 'FLYBY';
  String get brandSlogan => isArabic ? 'محطة تستحق الحب' : 'A Stop Worth Loving';

  // Navigation
  String get navHome => isArabic ? 'الرئيسية' : 'Home';
  String get navMenu => isArabic ? 'القائمة' : 'Menu';
  String get navOffers => isArabic ? 'العروض' : 'Offers';
  String get navBranches => isArabic ? 'الفروع' : 'Branches';
  String get navCart => isArabic ? 'السلة' : 'Cart';
  String get navAbout => isArabic ? 'عن فلاي باي' : 'About FLYBY';
  String get navContact => isArabic ? 'تواصل معنا' : 'Contact Us';

  // Home Screen
  String get welcomeMessage => isArabic ? 'مرحباً بك في فلاي باي ' : 'Welcome to FLYBY ';
  String get heroSubtitle => isArabic
      ? 'استمتع بأجود أنواع القهوة المختصة والمأكولات الطازجة في دولة الإمارات'
      : 'Enjoy premium specialty coffee & fresh culinary delights in the UAE';
  String get exploreMenu => isArabic ? 'استكشف القائمة' : 'Explore Menu';
  String get viewOffers => isArabic ? 'عرض العروض المميزة' : 'View Offers';
  String get nearestBranch => isArabic ? 'أقرب فرع لك' : 'Nearest Branch';
  String get locateNearest => isArabic ? 'تحديد الموقع الآن' : 'Locate Nearest Branch';
  String get featuredProducts => isArabic ? 'الأكثر طلباً' : 'Featured Products';
  String get specialPromotions => isArabic ? 'العروض الخاصة' : 'Special Offers';

  // Menu Screen
  String get allCategories => isArabic ? 'الكل' : 'All';
  String get searchPlaceholder => isArabic ? 'ابحث عن مشروبك أو وجبتك الفضل...' : 'Search coffee, beverages or meals...';
  String get noProductsFound => isArabic ? 'لا تتوفر منتجات تضمن هذا البحث' : 'No products found matching your search';
  String get customizeItem => isArabic ? 'تخصيص الطلب' : 'Customize Item';
  String get selectSize => isArabic ? 'اختر الحجم' : 'Select Size';
  String get selectAddOns => isArabic ? 'الإضافات الاختيارية' : 'Optional Add-ons';
  String get addToCart => isArabic ? 'إضافة إلى السلة' : 'Add to Cart';
  String get unavailableInBranch => isArabic ? 'غير متوفر في الفرع المحدد' : 'Unavailable in selected branch';

  // Branch Discovery & Distance
  String get branchesTitle => isArabic ? 'فروع فلاي باي في الإمارات' : 'FLYBY Branches in UAE';
  String get searchBranch => isArabic ? 'ابحث عن اسم الفرع أو المدينة...' : 'Search branch name or location...';
  String get sortByDistance => isArabic ? 'مرتب حسب الأقرب لك' : 'Sorted by distance';
  String get locationDeniedNotice => isArabic
      ? 'تم إيقاف تحديد الموقع، يمكنك اختيار الفرع يدوياً من القائمة أدناه'
      : 'Location disabled. You can manually choose your preferred branch below';
  String get kmAway => isArabic ? 'كم' : 'km away';
  String get openDirections => isArabic ? 'اتجاهات الخريطة' : 'Get Directions';
  String get selectBranch => isArabic ? 'اختر هذا الفرع' : 'Select Branch';
  String get selectedBranch => isArabic ? 'الفرع المحدد حالياً' : 'Selected Branch';
  String get workingHours => isArabic ? 'ساعات العمل' : 'Working Hours';
  String get contactBranch => isArabic ? 'تواصل عبر الواتساب' : 'Contact via WhatsApp';

  // Offers Screen
  String get activeOffers => isArabic ? 'عروض فلاي باي الحصرية' : 'Exclusive FLYBY Offers';
  String get validUntil => isArabic ? 'صالح حتى' : 'Valid until';
  String get claimOffer => isArabic ? 'اطلب العرض الآن' : 'Order Offer Now';

  // Cart & Checkout
  String get yourCart => isArabic ? 'سلة المشتريات' : 'Your Shopping Cart';
  String get emptyCart => isArabic ? 'سلة التسوق فارغة حالياً' : 'Your shopping cart is currently empty';
  String get subtotal => isArabic ? 'المجموع الفرعي' : 'Subtotal';
  String get total => isArabic ? 'المجموع الكلي' : 'Total Amount';
  String get currency => isArabic ? 'د.إ' : 'AED';
  String get clearCart => isArabic ? 'تفريغ السلة' : 'Clear Cart';
  String get sendViaWhatsApp => isArabic ? 'إرسال الطلب عبر الواتساب' : 'Send Order via WhatsApp';
  String get chooseBranchWarning => isArabic
      ? 'يرجى اختيار الفرع المراد استلام الطلب منه قبل متابعة الشراء'
      : 'Please select a branch to pickup your order before proceeding';
  String get orderSuccessNotice => isArabic
      ? 'سيتم فتح تطبيق الواتساب لإرسال ملخص تفاصيل طلبك مباشرة للفرع'
      : 'WhatsApp will open with your prefilled itemized order details';

  // About & Contact
  String get aboutTitle => isArabic ? 'قصة فلاي باي' : 'The FLYBY Story';
  String get aboutContent => isArabic
      ? 'فلاي باي هي علامة تجارية إماراتية رائدة تقديم تجربة قهوة ومأكولات استثنائية تحت شعار "محطة تستحق الحب". نبتكر مفاهيم تجمع بين الراحة والحداثة وأعلى معايير الجودة.'
      : 'FLYBY is a premier UAE brand crafting exceptional coffee & food experiences under our signature "A Stop Worth Loving". We blend relaxation, modern elegance, and uncompromising quality.';
  String get contactUs => isArabic ? 'يسعدنا تواصلكم' : 'Get in Touch';
  String get followUs => isArabic ? 'تابعونا على وسائل التواصل' : 'Follow Us';
}
