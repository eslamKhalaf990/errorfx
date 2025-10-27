Map<String, dynamic> defaultLanguage = Localization.EN;

class Localization{
  static const Map<String, String> AR = {
    "settings" : 'الإعدادات',
    "create_account" : 'تسجيل حساب جديد',
    "or" : 'أو',
    "email_required" : 'الايميل مطلوب',
    "password_required" : 'كلمة المرور مطلوبة',
    "username" : 'اسم المستخدم',
    "no_user" : 'الايميل غير موجود',
    "pending_to_assign" : 'بانتظار تعيين سائق',
    "track_driver" : 'تتبع سائق الشاحنة',
    "navigate" : 'تتبع مسارك لنقطة الاستلام',
    "estimated" : 'الوقت المقدر',
    "confirm_request" : 'تأكيد الطلب',
    "distance" : 'المسافة كم',
    "prepare_request" : 'اعداد طلب الشاحنة',
    "request_time_out" : 'انتهت مهلة محاولة الاتصال',
    "access_denied" : 'لم يتم المصادقة، سجل الدخول باستخدام الايميل',
    "you_have_to_login" : 'يرجي تسجيل الدخول مره واحده علي الاقل',
    "do_not_have_biometrics" : 'هاتفك لا يدعم تسجيل الدخول بالبصمة',
    "service_provided" : 'الخدمات التي تقدمها هذه الشركة',
    "company_provide" : 'الشركات التي تقدم هذه الخدمة',
    "company_headquarter" : 'مقر الشركة',
    "no_internet" : 'لا يتوفر اتصال بالانترنت',
    "driver_name" : 'سائق الشاحنة',
    "select_pick_date" : 'اختر التوقيت',
    "pickup_truck" : 'تفاصيل الشاحنة',
    "confirm_pickup" : 'تأكيد نقطة الاستلام',
    "confirm_drop" : 'تأكيد نقطة التسليم',
    "proceed_to_payment" : 'المتابعة للدفع',
    "date" : 'التاريخ',
    "pay" : 'اكمل للدفع',
    "search_place" : 'ابحث بالمكان',
    "continue" : 'اكمل',
    "confirm_location" : 'اختر المكان اولا',
    "account_deleted" : 'تم حذف حسابك بنجاح',
    "account_not_deleted" : ' لم يتم حذف جسابك',
    "payed" : 'تم الدفع',
    "order_processed" : 'تم التحقق من الطلب',
    "shipped" : 'تم شحن الطلب',
    "out_for_delivery" : 'جاهز للتسليم',
    "payment" : 'الدفع',
    "pick_location" : 'حدد مكان الاستلام',
    "truck_specs" : 'مواصفات الشاحنة',
    "time" : 'الوقت',
    "orders_history" : 'الطلبات المكتملة',
    "orders_details" : 'تفاصيل الطلب',
    "not_email_format" : 'ليس بريد الكتروني مناسب',
    "delivered" : 'تم التوصيل',
    "pending" : 'معلق',
    "on_the_way" : 'في الطريق',
    "download_agreement" : 'تحميل الاتفاقية',
    "choose_service" : 'اختر خدمتك',
    "now" : 'الان',
    "pickup_location" : 'موقع استلام الشحنة',
    "drop_location" : 'موقع تسليم الشحنة',
    "view_details" : 'عرض التفاصيل',
    "about_company" : 'عن الشركة',
    "arabic" : 'اللغة العربية',
    "arabic_language" : 'اللغة العربية',
    "english_language" : 'English',
    "english" : 'English',
    "order" : 'طلب',
    "request" : 'طلب',
    "price" : 'السعر',
    "agreement" : 'اتفاقية الترخيص',
    "total_price" : 'الاٍجمالي',
    "email" : 'البريد الالكتروني',
    "password" : 'كلمة المرور',
    "missing_otp_digits" : 'الرمز غير مكتمل',
    "wrong_email_password" : 'البريد الالكتروني او كلمة المرور غير صحيحة',
    "user_exists" : 'البريد الالكتروني مسجل مسبقا',
    "open_fingerprint_settings" : 'افتح التحقق بالبصمة من الاعدادات اولا قبل طلب الخدمة',
    "password_changed" : 'تم تغيير كلمة المرور بنجاح',
    "password_not_changed" : 'لم يتم تغيير كلمة المرور',
    "something_went_wrong" : 'حدث خطأ ما',
    "wrong_password" : 'كلمة مرور خاطئة',
    "wrong_email" : 'البريد الالكنروني خاطئ',
    "wrong_otp" : 'رمز التحقق غير صحيح',
    "user_updated" : 'تم تحديث بيانات الصفحة الشخصية',
    "user_not_updated" : 'لم يتم تحديث بياناتك',
    "exit_app" : 'الخروج من التطبيق',
    "want_exit" : 'هل انت متأكد من الخروج من التطبيق',
    "log_out_confirmation" : 'هل انت متأكد من تسجيل الخروج؟',
    "field_required" : 'هذا الحقل مطلوب',
    "password_unmatched" : 'كلمتي المرور غير متطابقتان',
    "password_validation" : 'كلمة  المرور لا يجب ان تقل عن ٦ احرف',
    "order_completed" : 'تم اكمال طلبك بنجاح',
    "order_not_completed" : 'فشل في اكمال طلبك',
    "old_password" : 'كلمة المرور القديمة',
    "new_password" : 'كلمة المرور الجديدة',
    "confirm_new_password" : 'تأكيد كلمة المرور',
    "biometric_auth_android" : 'البصمة',
    "biometric_auth_ios" : 'بصمة الوجه',
    "cancel" : 'الغاء',
    "confirm_delete_account" : 'تأكيد حذف حسابك',
    "create_password" : 'كلمة مرور جديدة',
    "unmatched_password" : 'كلمة مرور غير متطابقة',
    "sign_in" : 'تسجيل الدخول',
    "sign_up" : 'تسجيل حساب جديد',
    "have_account" : 'لديك حساب بالفعل؟',
    "otp_verification" : 'رمز التحقق',
    "sent_otp" : 'ارسلنا رمز التحقق لبريدك الالكتروني الان',
    "send_otp_head" : 'سوف نرسل رمز التحقق لبريدك الالكتروني الان',
    "send_otp" : 'ارسل رمز التحقق',
    "forget_password" : 'هل نسيت كلمة المرور؟',
    "have_no_account" : 'ليس لديك حساب؟',
    "amount" : 'الكمية',
    "number" : 'الرقم',
    "name" : 'الإسم',
    "bio" : 'الوصف',
    "confirm" : 'تأكيد',
    "choose_expert":'اختر خبير',
    "profile" : 'الحساب',
    "phone" : 'الهاتف',
    "languages" : 'اللغة',
    "address" : 'العنوان',
    "next" : 'التالي',
    "account": 'الحساب',
    "general": 'عام',
    "help": 'المساعدة',
    "edit_profile":"تعديل البيانات",
    "change_password":"تغيير كلمة المرور",
    "log_out": "تسجيل الخروج",
    "delete_account":"حذف الحساب",
    "notifications":"الإشعارات",
    "dark_mode":"الوضع الليلي",
    "privacy":"سياسة الخصوصية",
    "terms":"الشروط والاحكام",
    "contact":"تواصل معنا",
    "tell_friend":"مشاركة التطبيق",
    "support" : "إدعمنا",
    "home" : "الرئيسية",
    "orders" : "الطلبات",
    "appointments" : "المواعيد",
    "services" : "الخدمات",
    "companies" : "الشركات",
    "company_profile" : "معلومات عن الشركة",
    "today" : "اليوم",
    "skip_login" : "تخطي تسجيل الدخول",
    "guest" : "ضيفنا",
    "sign_in_first" : "يرجي تسجيل الدخول اولا",
    "location_permission" : "خاصية تحديد الموقع لا تعمل",
    "yes" : "نعم",
    "no" : "لا",
    "app_exit" : "هل انت متأكد من الخروج من التطبيق؟",
  };

  static const Map<String, String> EN = {
    "delivered" : 'Delivered',
    "or" : 'or',
    "create_account" : 'Create New Account',
    "email_required" : 'Kindly fill your email',
    "password_required" : 'Kindly fill your password',
    "username" : 'Username',
    "pending_to_assign" : 'Pending to assign driver',
    "no_user" : 'No such user',
    "track_driver" : 'Track Your Driver',
    "guest" : 'Our Guest',
    "prepare_request" : 'Prepare Request',
    "distance" : 'Distance in KM',
    "confirm_request" : 'Confirming Request',
    "estimated" : 'Estimated time',
    "service_provided" : 'Services provided by this company',
    "company_provide" : 'Companies provide this service',
    "company_headquarter" : 'Company Headquarters',
    "navigate" : 'Navigate to pickup point',
    "app_exit" : 'Are you sure you want to exit the app?',
    "yes" : "yes",
    "no" : "no",
    "order_processed" : 'Order Processed',
    "proceed_to_payment" : 'Proceed To Payment',
    "shipped" : 'Shipped',
    "out_for_delivery" : 'Out for delivery',
    "pick_location" : 'Define pickup location',
    "search_place" : 'Search by place',
    "continue" : 'Continue',
    "confirm_location" : 'Specify location first',
    "account_deleted" : 'Your account deleted successfully',
    "account_not_deleted" : 'Couldn\'t delete your account',
    "confirm_pickup" : 'Confirm Pickup Location',
    "confirm_drop" : 'Confirm Drop Location',
    "no_internet" : 'No internet',
    "you_have_to_login" : 'You have to login at least one time',
    "access_denied" : 'Access denied try to login with email & password',
    "do_not_have_biometrics" : 'You don\'t have biometric authentication',
    "request_time_out" : 'The request timed out',
    "pay" : 'Pay',
    "select_pick_date" : 'Select Date',
    "payed" : 'Payed',
    "pickup_truck" : 'Pickup Truck',
    "truck_specs" : 'Truck Specifications',
    "payment" : 'Payment',
    "driver_name" : 'Driver Name',
    "date" : 'Date',
    "time" : 'Time',
    "orders_history" : 'Orders History',
    "orders_details" : 'Orders Details',
    "not_email_format" : 'Not valid email format',
    "pending" : 'Pending',
    "on_the_way" : 'On The Way',
    "download_agreement" : 'Downloading Agreement',
    "choose_service" : 'Choose Your Service',
    "today" : 'Today',
    "pickup_location" : 'Pickup Location',
    "drop_location" : 'Drop Location',
    "about_company" : 'About The Company',
    "services" : 'Services',
    "company_profile" : 'Company Profile',
    "view_details" : 'View Details',
    "biometric_auth_android" : 'Fingerprint',
    "biometric_auth_ios" : 'Face ID',
    "booked" : 'Booked',
    "arabic" : 'العربية',
    "english" : 'العربية',
    "arabic_language" : 'العربية',
    "english_language" : 'English',
    "order" : 'Order',
    "email" : 'Email',
    "agreement" : 'Licence and Agreement',
    "password" : 'Password',
    "old_password" : 'Old Password',
    "new_password" : 'New Password',
    "confirm_new_password" : 'Confirm new Password',
    "sign_in" : 'Sign In',
    "sign_up" : 'Sign Up',
    "confirm_delete_account" : 'Are you sure you want to delete \nyour account?',
    "log_out_confirmation" : 'Are you sure you want to log out?',
    "create_password" : 'Create Password',
    "unmatched_password" : 'Passwords are not the same!',
    "forget_password" : 'Forget your password?',
    "order_completed" : 'Your order has been confirmed',
    "order_not_completed" : 'Your order hasn\'t been completed',
    "wrong_email_password" : 'Wrong email or password',
    "user_exists" : 'user already exists',
    "open_fingerprint_settings" : 'open your fingerprint in your settings first to complete your order',
    "password_changed" : 'password changed successfully',
    "password_not_changed" : 'couldn\'t change password',
    "something_went_wrong" : 'something went wrong',
    "wrong_password" : 'wrong password',
    "sign_in_first" : 'Sign in first',
    "wrong_email" : 'wrong email',
    "wrong_otp" : 'wrong otp',
    "user_updated" : 'user info updated successfully',
    "user_not_updated" : 'couldn\'t update user info',
    "exit_app" : 'exit app',
    "want_exit" : 'Are you sure you want to exit the app',
    "missing_otp_digits" : 'missing otp digits',
    "field_required" : 'this field is required',
    "password_validation" : 'password is less than 6 digits',
    "password_unmatched" : 'passwords are unmatched',
    "otp_verification" : 'OTP Verification',
    "sent_otp" : 'We have sent you an OTP to your registered email address',
    "send_otp_head" : 'we will send you an OTP to your email address',
    "send_otp" : 'Send OTP',
    "have_no_account" : 'Don\'t have an account?',
    "have_account" : 'Already have an account?',
    "confirm" : 'Confirm',
    "price" : 'Price',
    "total_price" : 'Total Price',
    "name" : 'Name',
    "bio" : 'Bio',
    "amount" : 'Amount',
    "number" : 'No.',
    "settings" : 'Settings',
    "profile" : 'Profile',
    "languages" : 'Languages',
    "phone" : 'Phone',
    "address" : 'Address',
    "next" : 'Next',
    "account": 'Account',
    "general": 'General',
    "help": 'Help',
    "edit_profile":"Edit Profile",
    "change_password":"Change Password",
    "log_out": "Log Out",
    "delete_account":"Delete Account",
    "notifications":"Notifications",
    "dark_mode":"Dark Mode",
    "privacy":"Privacy",
    "terms":"Terms & Conditions",
    "contact":"Contact Us",
    "tell_friend":"Tell a friend",
    "support" : "Support",
    "home" : "Home",
    "orders" : "Orders",
    "cancel" : 'Cancel',
    "companies" : 'Companies',
    "skip_login" : 'Skip Login',
    "location_permission" : 'Location is not enabled',
  };
}

class Strings {

  static String edit_profile = defaultLanguage["edit_profile"];
  static String create_account = defaultLanguage["create_account"];
  static String username = defaultLanguage["username"];
  static String email_required = defaultLanguage["email_required"];
  static String password_required = defaultLanguage["password_required"];
  static String no_user = defaultLanguage["no_user"];
  static String track_driver = defaultLanguage["track_driver"];
  static String yes = defaultLanguage["yes"];
  static String no = defaultLanguage["no"];
  static String app_exit = defaultLanguage["app_exit"];
  static String navigate = defaultLanguage["navigate"];
  static String confirm_pickup = defaultLanguage["confirm_pickup"];
  static String confirm_drop = defaultLanguage["confirm_drop"];
  static String account_deleted = defaultLanguage["account_deleted"];
  static String search_place = defaultLanguage["search_place"];
  static String continue_now = defaultLanguage["continue"];
  static String proceed_to_payment = defaultLanguage["proceed_to_payment"];
  static String skip_login = defaultLanguage["skip_login"];
  static String guest = defaultLanguage["guest"];
  static String sign_in_first = defaultLanguage["sign_in_first"];
  static String prepare_request = defaultLanguage["prepare_request"];
  static String distance = defaultLanguage["distance"];
  static String estimated = defaultLanguage["estimated"];
  static String service_provided = defaultLanguage["service_provided"];
  static String company_provide = defaultLanguage["company_provide"];
  static String company_headquarter = defaultLanguage["company_headquarter"];
  static String location_permission = defaultLanguage["location_permission"];
  static String account_not_deleted = defaultLanguage["account_not_deleted"];
  static String order_processed = defaultLanguage["order_processed"];
  static String shipped = defaultLanguage["shipped"];
  static String out_for_delivery = defaultLanguage["out_for_delivery"];
  static String you_have_to_login = defaultLanguage["you_have_to_login"];
  static String do_not_have_biometrics = defaultLanguage["do_not_have_biometrics"];
  static String access_denied = defaultLanguage["access_denied"];
  static String no_internet = defaultLanguage["no_internet"];
  static String request_time_out = defaultLanguage["request_time_out"];
  static String pay = defaultLanguage["pay"];
  static String select_pick_date = defaultLanguage["select_pick_date"];
  static String pickup_truck = defaultLanguage["pickup_truck"];
  static String truck_specs = defaultLanguage["truck_specs"];
  static String payed = defaultLanguage["payed"];
  static String payment = defaultLanguage["payment"];
  static String driver_name = defaultLanguage["driver_name"];
  static String orders_history = defaultLanguage["orders_history"];
  static String orders_details = defaultLanguage["orders_details"];
  static String not_email_format = defaultLanguage["not_email_format"];
  static String today = defaultLanguage["today"];
  static String date = defaultLanguage["date"];
  static String time = defaultLanguage["time"];
  static String delivered = defaultLanguage["delivered"];
  static String pending = defaultLanguage["pending"];
  static String pending_to_assign = defaultLanguage["pending_to_assign"];
  static String on_the_way = defaultLanguage["on_the_way"];
  static String choose_service = defaultLanguage["choose_service"];
  static String pick_location = defaultLanguage["pick_location"];
  static String drop_location = defaultLanguage["drop_location"];
  static String pickup_location = defaultLanguage["pickup_location"];
  static String view_details = defaultLanguage["view_details"];
  static String company_profile = defaultLanguage["company_profile"];
  static String about_company = defaultLanguage["about_company"];
  static String english_language = defaultLanguage["english_language"];
  static String services = defaultLanguage["services"];
  static String companies = defaultLanguage["companies"];
  static String download_agreement = defaultLanguage["download_agreement"];
  static String number = defaultLanguage["number"];
  static String orders = defaultLanguage["orders"];
  static String oldPassword = defaultLanguage["old_password"];
  static String newPassword = defaultLanguage["new_password"];
  static String confirm_password = defaultLanguage["confirm_new_password"];
  static String wrong_password = defaultLanguage["wrong_password"];
  static String biometric_auth_ios = defaultLanguage["biometric_auth_ios"];
  static String biometric_auth_android = defaultLanguage["biometric_auth_android"];
  static String wrong_email_password = defaultLanguage["wrong_email_password"];
  static String user_exists = defaultLanguage["user_exists"];
  static String password_changed = defaultLanguage["password_changed"];
  static String open_fingerprint_settings = defaultLanguage["open_fingerprint_settings"];
  static String password_not_changed = defaultLanguage["password_not_changed"];
  static String something_went_wrong = defaultLanguage["something_went_wrong"];
  static String wrong_email = defaultLanguage["wrong_email"];
  static String user_updated = defaultLanguage["user_updated"];
  static String wrong_otp = defaultLanguage["wrong_otp"];
  static String user_not_updated = defaultLanguage["user_not_updated"];
  static String exit_app = defaultLanguage["exit_app"];
  static String want_exit = defaultLanguage["want_exit"];
  static String missing_otp_digits = defaultLanguage["missing_otp_digits"];
  static String field_required = defaultLanguage["field_required"];
  static String password_validation = defaultLanguage["password_validation"];
  static String password_unmatched = defaultLanguage["password_unmatched"];
  static String order_completed = defaultLanguage["order_completed"];
  static String order_not_completed = defaultLanguage["order_not_completed"];
  static String order = defaultLanguage["order"];
  static String arabic = defaultLanguage["arabic"];
  static String english = defaultLanguage["english"];
  static String email = defaultLanguage["email"];
  static String have_account = defaultLanguage["have_account"];
  static String otp_verification = defaultLanguage["otp_verification"];
  static String sent_otp = defaultLanguage["sent_otp"];
  static String send_otp_head = defaultLanguage["send_otp_head"];
  static String send_otp = defaultLanguage["send_otp"];
  static String agreement = defaultLanguage["agreement"];
  static String password = defaultLanguage["password"];
  static String create_password = defaultLanguage["create_password"];
  static String unmatched_password = defaultLanguage["unmatched_password"];
  static String forget_password = defaultLanguage["forget_password"];
  static String sign_in = defaultLanguage["sign_in"];
  static String sign_up = defaultLanguage["sign_up"];
  static String have_no_account = defaultLanguage["have_no_account"];
  static String price = defaultLanguage["price"];
  static String amount = defaultLanguage["amount"];
  static String total_price = defaultLanguage["total_price"];
  static String confirm = defaultLanguage["confirm"];
  static String confirm_request = defaultLanguage["confirm_request"];
  static String profile = defaultLanguage["profile"];
  static String languages = defaultLanguage["languages"];
  static String phone = defaultLanguage["phone"];
  static String name = defaultLanguage["name"];
  static String bio = defaultLanguage["bio"];
  static String address = defaultLanguage["address"];
  static String next = defaultLanguage["next"];
  static String settings = defaultLanguage["settings"];
  static String account = defaultLanguage["account"];
  static String general = defaultLanguage["general"];
  static String help = defaultLanguage["help"];
  static String change_password = defaultLanguage["change_password"];
  static String log_out = defaultLanguage["log_out"];
  static String delete_account = defaultLanguage["delete_account"];
  static String notifications = defaultLanguage["notifications"];
  static String dark_mode = defaultLanguage["dark_mode"];
  static String privacy = defaultLanguage["privacy"];
  static String terms = defaultLanguage["terms"];
  static String contact = defaultLanguage["contact"];
  static String tell_friend = defaultLanguage["tell_friend"];
  static String support = defaultLanguage["support"];
  static String home = defaultLanguage["home"];
  static String cancel = defaultLanguage["cancel"];
  static String confirm_delete_account = defaultLanguage["confirm_delete_account"];
  static String log_out_confirmation = defaultLanguage["log_out_confirmation"];
  static String confirm_location = defaultLanguage["confirm_location"];
  static String or = defaultLanguage["or"];

  static void updateLanguage(Map<String, dynamic> newLanguage){
    edit_profile = newLanguage["edit_profile"];
    or = newLanguage["or"];
    create_account = newLanguage["create_account"];
    username = newLanguage["username"];
    email_required = newLanguage["email_required"];
    password_required = newLanguage["password_required"];
    pending_to_assign = newLanguage["pending_to_assign"];
    no_user = newLanguage["no_user"];
    track_driver = newLanguage["track_driver"];
    app_exit = newLanguage["app_exit"];
    navigate = newLanguage["navigate"];
    location_permission = newLanguage["location_permission"];
    service_provided = newLanguage["service_provided"];
    company_headquarter = newLanguage["company_headquarter"];
    company_provide = newLanguage["company_provide"];
    confirm_request = newLanguage["confirm_request"];
    estimated = newLanguage["estimated"];
    distance = newLanguage["distance"];
    prepare_request = newLanguage["prepare_request"];
    confirm_location = newLanguage["confirm_location"];
    confirm_pickup = newLanguage["confirm_pickup"];
    confirm_drop = newLanguage["confirm_drop"];
    account_not_deleted = newLanguage["account_not_deleted"];
    order_processed = newLanguage["order_processed"];
    account_deleted = newLanguage["account_deleted"];
    shipped = newLanguage["shipped"];
    sign_in_first = newLanguage["sign_in_first"];
    out_for_delivery = newLanguage["out_for_delivery"];
    pick_location = newLanguage["pick_location"];
    search_place = newLanguage["search_place"];
    continue_now = newLanguage["continue"];
    no_internet = newLanguage["no_internet"];
    you_have_to_login = newLanguage["you_have_to_login"];
    do_not_have_biometrics = newLanguage["do_not_have_biometrics"];
    access_denied = newLanguage["access_denied"];
    select_pick_date = newLanguage["select_pick_date"];
    pay = newLanguage["pay"];
    guest = newLanguage["guest"];
    proceed_to_payment = newLanguage["proceed_to_payment"];
    request_time_out = newLanguage["request_time_out"];
    pickup_truck = newLanguage["pickup_truck"];
    truck_specs = newLanguage["truck_specs"];
    payed = newLanguage["payed"];
    payment = newLanguage["payment"];
    orders_details = newLanguage["orders_details"];
    driver_name = newLanguage["driver_name"];
    orders_history = newLanguage["orders_history"];
    not_email_format = newLanguage["not_email_format"];
    today = newLanguage["today"];
    date = newLanguage["date"];
    time = newLanguage["time"];
    delivered = newLanguage["delivered"];
    pending = newLanguage["pending"];
    on_the_way = newLanguage["on_the_way"];
    companies = newLanguage["companies"];
    drop_location = newLanguage["drop_location"];
    pickup_location = newLanguage["pickup_location"];
    english_language = newLanguage["english_language"];
    choose_service = newLanguage["choose_service"];
    services = newLanguage["services"];
    view_details = newLanguage["view_details"];
    confirm_delete_account = newLanguage["confirm_delete_account"];
    about_company = newLanguage["about_company"];
    company_profile = newLanguage["company_profile"];
    email = newLanguage["email"];
    orders = newLanguage["orders"];
    order = newLanguage["order"];
    password = newLanguage["password"];
    oldPassword = newLanguage["old_password"];
    newPassword = newLanguage["new_password"];
    confirm_password = newLanguage["confirm_new_password"];
    biometric_auth_ios = newLanguage["biometric_auth_ios"];
    biometric_auth_android = newLanguage["biometric_auth_android"];
    wrong_email = newLanguage["wrong_email"];
    user_updated = newLanguage["user_updated"];
    wrong_email_password = newLanguage["wrong_email_password"];
    wrong_otp = newLanguage["wrong_otp"];
    user_not_updated = newLanguage["user_not_updated"];
    exit_app = newLanguage["exit_app"];
    want_exit = newLanguage["want_exit"];
    password_changed = newLanguage["password_changed"];
    open_fingerprint_settings = newLanguage["open_fingerprint_settings"];
    password_not_changed = newLanguage["password_not_changed"];
    something_went_wrong = newLanguage["something_went_wrong"];
    user_exists = newLanguage["user_exists"];
    missing_otp_digits = newLanguage["missing_otp_digits"];
    field_required = newLanguage["field_required"];
    password_validation = newLanguage["password_validation"];
    password_unmatched = newLanguage["password_unmatched"];
    order_completed = newLanguage["order_completed"];
    order_not_completed = newLanguage["order_not_completed"];
    cancel = newLanguage["cancel"];
    agreement = newLanguage["agreement"];
    download_agreement = newLanguage["download_agreement"];
    forget_password = newLanguage["forget_password"];
    wrong_password = newLanguage["wrong_password"];
    sign_in = newLanguage["sign_in"];
    sign_up = newLanguage["sign_up"];
    have_no_account = newLanguage["have_no_account"];
    have_account = newLanguage["have_account"];
    otp_verification = newLanguage["otp_verification"];
    sent_otp = newLanguage["sent_otp"];
    create_password = newLanguage["create_password"];
    unmatched_password = newLanguage["unmatched_password"];
    send_otp = newLanguage["send_otp"];
    send_otp_head = newLanguage["send_otp_head"];
    price = newLanguage["price"];
    total_price = newLanguage["total_price"];
    number = newLanguage["number"];
    amount = newLanguage["amount"];
    name = newLanguage["name"];
    bio = newLanguage["bio"];
    arabic = newLanguage["arabic"];
    english = newLanguage["english"];
    confirm = newLanguage["confirm"];
    profile = newLanguage["profile"];
    languages = newLanguage["languages"];
    phone = newLanguage["phone"];
    address = newLanguage["address"];
    next = newLanguage["next"];
    settings = newLanguage["settings"];
    account = newLanguage["account"];
    general = newLanguage["general"];
    help = newLanguage["help"];
    change_password = newLanguage["change_password"];
    log_out = newLanguage["log_out"];
    delete_account = newLanguage["delete_account"];
    notifications = newLanguage["notifications"];
    dark_mode = newLanguage["dark_mode"];
    privacy = newLanguage["privacy"];
    terms = newLanguage["terms"];
    contact = newLanguage["contact"];
    tell_friend = newLanguage["tell_friend"];
    support = newLanguage["support"];
    home = newLanguage["home"];
    log_out_confirmation = newLanguage["log_out_confirmation"];
    skip_login = newLanguage["skip_login"];
  }
}