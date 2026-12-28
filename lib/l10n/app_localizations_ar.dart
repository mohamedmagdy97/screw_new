// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'سكرو حاسبة';

  @override
  String get next => 'التالي';

  @override
  String get cancel => 'إلغاء';

  @override
  String get yes => 'نعم';

  @override
  String get no => 'لا';

  @override
  String get ok => 'تمام';

  @override
  String get skip => 'تخطي';

  @override
  String get close => 'إغلاق';

  @override
  String get share => 'مشاركة';

  @override
  String get chooseGameMode => 'اختر وضع اللعبة';

  @override
  String get modeClassic => 'كلاسيك\n ( فردي )';

  @override
  String get modeFriends => 'صاحب صاحبه\n ( زوجي )';

  @override
  String get unfinishedGameTitle => 'لعبة غير مكتملة';

  @override
  String get unfinishedGameBody => 'عندك لعبة لم تنتهِ، تحب تكمّلها؟';

  @override
  String get startNewGame => 'بدء لعبة جديدة';

  @override
  String get resume => 'متابعة';

  @override
  String get pressBackAgain => 'للخروج اضغط مرتين';

  @override
  String get chooseNumberOfPlayers => 'أختر عدد الاعبيين';

  @override
  String get chooseNumberOfTeams => 'أختر عدد الفرق';

  @override
  String enterPlayerNameN(int n) {
    return 'ادخل اسم اللاعب $n';
  }

  @override
  String get enterPlayerName => 'ادخل اسم اللاعب';

  @override
  String get teamFirst => 'الفريق الأول';

  @override
  String get teamSecond => 'الفريق الثاني';

  @override
  String get teamThird => 'الفريق الثالث';

  @override
  String get teamFourth => 'الفريق الرابع';

  @override
  String get recentPlayers => 'لاعبون سابقون';

  @override
  String get results => 'النتائج';

  @override
  String get warning => 'تحذير';

  @override
  String get confirmResetRound => 'هل تريد إعادة بدأ الجولة؟';

  @override
  String get gameOver => 'انتهت اللعبة';

  @override
  String winnerLabel(String names) {
    return '👑 الفائز: $names';
  }

  @override
  String loserLabel(String names) {
    return '😅 الخاسر: $names';
  }

  @override
  String get andJoin => ' و ';

  @override
  String get roundsFinished => 'انتهت الجولات';

  @override
  String roundNumber(int n) {
    return 'الجولة رقم $n';
  }

  @override
  String get undo => 'تراجع';

  @override
  String get saveHint => 'الان يمكنك حفظ الجولة واستكمالها لاحقا';

  @override
  String get saveResult => 'حفظ النتيجة';

  @override
  String get resetRound => 'اعادة بدأ الجولة';

  @override
  String get shareResult => 'مشاركة النتيجة';

  @override
  String get shareNeed4 => 'لمشاركة النتائج يجب ادخال 4 جولات على الاقل';

  @override
  String get shareText => '📸 شوف نتيجتي! من تطبيق سكرو حاسبة';

  @override
  String get previewTitle => '📸 معاينة الصورة';

  @override
  String teamTotal(int total) {
    return 'المجموع: $total';
  }

  @override
  String get shareCardTitle => 'نتيجة اللعبة';

  @override
  String scoreDialogEdit(String name) {
    return 'تعديل نتيجة الاعب $name المضافة أخيراً';
  }

  @override
  String scoreDialogAdd(String name) {
    return 'إضافة نتيجة الاعب $name في الجولة';
  }

  @override
  String get times2 => ' 2 x احسب النتيجة ';

  @override
  String get times4 => ' 4 x احسب النتيجة ';

  @override
  String get screwZero => ' سكرو (0) ';

  @override
  String get cannotEditWarning => 'انتبه لا يمكن التعديل على النتيجة';

  @override
  String get roundSaved => 'تم حفظ الجولة';

  @override
  String get roundSaveFailed => 'تعذّر حفظ الجولة';

  @override
  String get statsTitle => 'إحصائيات اللاعبين';

  @override
  String get statsLoadError => 'تعذّر تحميل الإحصائيات';

  @override
  String get statsEmpty =>
      'لا توجد إحصائيات بعد.\nأكمل جولة واحدة واحفظها من لوحة النتائج وستظهر هنا.';

  @override
  String get bestWinRate => 'أعلى نسبة فوز';

  @override
  String get mostLosses => 'أكثر خسارة';

  @override
  String get winRate => 'نسبة الفوز';

  @override
  String get played => 'لعب';

  @override
  String get wins => 'فوز';

  @override
  String get lossesLabel => 'خسارة';

  @override
  String get avgScore => 'متوسط النقاط';

  @override
  String winRateSemantics(String name, int percent) {
    return '$name: نسبة الفوز $percent بالمئة';
  }

  @override
  String get onb1Title => 'احسب نقاط سكرو بسهولة';

  @override
  String get onb1Body =>
      'اختر وضع اللعب: فردي كلاسيك أو فرق (زوجي)، واكتب أسماء اللاعبين وابدأ.';

  @override
  String get onb2Title => 'سجّل كل جولة بلمسة';

  @override
  String get onb2Body =>
      'أدخل نتيجة كل لاعب، واضرب في 2 أو 4 عند الحاجة، وتراجع عن أي خطأ بزر \"تراجع\". الأقل نقاطًا يفوز.';

  @override
  String get onb3Title => 'لعبتك محفوظة وإحصائياتك جاهزة';

  @override
  String get onb3Body =>
      'تُحفظ اللعبة الجارية تلقائيًا لتكمّلها لاحقًا، وتتابع نسب الفوز، وتشارك النتيجة كصورة أنيقة.';

  @override
  String get startPlaying => 'ابدأ اللعب';

  @override
  String get prayerTimes => 'مواقيت الصلاة';

  @override
  String get notifications => 'الاشعارات';

  @override
  String get rules => 'قوانين اللعبة';

  @override
  String get history => 'الجولات السابقة';

  @override
  String get statsMenu => 'إحصائيات اللاعبين';

  @override
  String get video => 'فيديو شرح اللعبة';

  @override
  String get sharedResults => 'مشاركات نتائج الاخرين';

  @override
  String get publicChat => 'محادثة عامة';

  @override
  String get blockedUsers => 'المستخدمون المحظورون';

  @override
  String get rateUs => 'قيّمنا';

  @override
  String get language => 'English';

  @override
  String get enterYourData => 'ادخل بياناتك';

  @override
  String get firstNameHint => 'الاسم الاول';

  @override
  String get nameLabel => 'الاسم';

  @override
  String get phoneLabel => 'رقم الموبايل';

  @override
  String get cityHint => 'اسم المدينة أو المحافظة';

  @override
  String get cityLabel => 'المدينة';

  @override
  String get chatUnavailableTitle => 'غير متاح';

  @override
  String get chatUnavailableBody => 'الدخول للشات غير متاح حاليًا';

  @override
  String get dontLetGameDistract => '🌙 لا تجعل اللعبة تلهيك عن الصلاة 🌙';

  @override
  String get fieldRequired => 'هذا الحقل مطلوب';

  @override
  String get noSpecialChars => 'لا يجب ان يحتوي علي حروف خاصة';

  @override
  String get invalidPhone => 'يجب ان يكون رقم موبايل صحيح';

  @override
  String get nameTooShort => 'عدد الحروف الاسم قصيرة';

  @override
  String get nameTooLong => 'عدد حروف الكلمه كبيرة';

  @override
  String get textTooShort => 'عدد حروف الكلمه قصيرة';

  @override
  String get reportMessage => 'إبلاغ عن الرسالة';

  @override
  String blockUserN(String name) {
    return 'حظر $name';
  }

  @override
  String get userExistsInvalidCity =>
      'هذه البيانات مسجلة بالفعل، يرجى إدخال المدينة كما كانت مسجلة سابقًا';

  @override
  String get userExistsPhone =>
      'رقم الهاتف مسجل بالفعل، يرجى إدخال الأسم والمدينة كما كانت مسجلة سابقًا';

  @override
  String get userExistsName =>
      'الاسم مسجل بالفعل، يرجى إدخال رقم الهاتف والمدينة لو كانت مسجلة مسبقًا او ادخل اسم اخر';

  @override
  String get historyTitle => 'الجولات السابقة';

  @override
  String get historyEmpty => 'لا يوجد سجلات سابقة';

  @override
  String gameN(int n) {
    return 'الجولة $n';
  }

  @override
  String lowestScoreWinner(String name) {
    return '($name) صاحب أقل سكور';
  }

  @override
  String get clearAllWarning => 'سيتم حذف جميع السجلات';

  @override
  String deleteGameWarning(int n) {
    return 'سيتم حذف الجولة رقم $n';
  }

  @override
  String get notificationsTitle => 'الإشعارات';

  @override
  String get notificationsEmpty => 'لا توجد إشعارات حالياً';

  @override
  String get notificationHidden => ' ✅ تم اخفاء الاشعار ';

  @override
  String get deleteNotificationQuestion => '! هل تريد حذف الاشعار';

  @override
  String get videoTitle => 'شرح قواعد اللعبة';

  @override
  String get sharedTitle => 'مشاركات الاخرين';

  @override
  String get today => 'اليوم';

  @override
  String get yesterday => 'الأمس';

  @override
  String get deletedSuccessfully => 'تم الحذف بنجاح ✓';

  @override
  String get allResultsShown => 'تم عرض جميع النتائج';

  @override
  String get confirmDelete => 'تأكيد الحذف';

  @override
  String get confirmDeleteShare => 'هل أنت متأكد أنك تريد حذف هذه المشاركة؟';

  @override
  String get delete => 'حذف';

  @override
  String get noSharesYet => 'لا توجد مشاركات حالياً';

  @override
  String get forceUpdateTitle => 'تحديث إجباري';

  @override
  String forceUpdateBody(String version) {
    return 'يرجى تحديث التطبيق للإصدار $version للاستمرار في استخدام جميع المميزات.';
  }

  @override
  String get updateNow => 'تحديث الآن';

  @override
  String newVersionAvailable(String version) {
    return 'إصدار جديد ($version) متاح 🎉\nجرّب أحدث المميزات الآن!';
  }

  @override
  String get update => 'تحديث';

  @override
  String get splashSalawat => 'صلي على النبي';

  @override
  String get reminderTitle => 'وقت لعبة سكرو! 🃏';

  @override
  String get reminderBody =>
      'اجمع أصحابك والعبوا جولة وسجّلوا النتيجة في التطبيق.';

  @override
  String get reminderEnabled => 'تم تفعيل التذكير الأسبوعي (الجمعة 8 مساءً)';

  @override
  String get reminderDisabled => 'تم إيقاف التذكير الأسبوعي';

  @override
  String get reminderPermission =>
      'فعّل صلاحية الإشعارات من إعدادات الجهاز أولًا';

  @override
  String get tournamentMenu => 'بطولة الأصدقاء';

  @override
  String get tournamentTitle => 'بطولة الأصدقاء';

  @override
  String get tournamentNameLabel => 'اسم البطولة';

  @override
  String get tournamentPlayersLabel => 'اللاعبون';

  @override
  String get tournamentPlayersHint =>
      'اكتب الأسماء مفصولة بفاصلة (من 2 إلى 8 لاعبين)';

  @override
  String get tournamentStart => 'ابدأ البطولة';

  @override
  String get tournamentInvalidPlayers => 'أدخل من 2 إلى 8 لاعبين بأسماء مختلفة';

  @override
  String get tournamentAddGame => 'إضافة نتيجة لعبة';

  @override
  String tournamentGameResultTitle(int n) {
    return 'نتيجة اللعبة $n';
  }

  @override
  String get tournamentSave => 'حفظ';

  @override
  String get tournamentRemoveLast => 'حذف آخر لعبة';

  @override
  String get tournamentEnd => 'إنهاء البطولة';

  @override
  String get tournamentEndConfirm => 'سيتم حذف البطولة ونتائجها. متأكد؟';

  @override
  String get tournamentPoints => 'نقطة';

  @override
  String get tournamentRulesNote =>
      'في كل لعبة: الأقل نقاطًا 3 نقاط، والثاني 2، والثالث 1.';

  @override
  String tournamentGamesPlayed(int n) {
    return 'عدد الألعاب: $n';
  }

  @override
  String get tournamentInvalidScore => 'أدخل رقمًا صحيحًا';

  @override
  String addScoreSemantic(String name) {
    return 'إضافة نتيجة $name';
  }

  @override
  String editScoreSemantic(String name) {
    return 'تعديل آخر نتيجة $name';
  }

  @override
  String scoreSheetAddTitle(String name, int round) {
    return 'نتيجة $name · الجولة $round';
  }

  @override
  String scoreSheetEditTitle(String name, int round) {
    return 'تعديل نتيجة $name · الجولة $round';
  }

  @override
  String get pickYourCards => 'اختر كروتك';

  @override
  String get orTypeScore => 'أو اكتب النتيجة مباشرة';

  @override
  String get cardsTotal => 'المجموع';

  @override
  String get clearCards => 'مسح';

  @override
  String get removeLastCard => 'حذف آخر كارت';

  @override
  String get addScore => 'إضافة';

  @override
  String get saveChanges => 'حفظ التعديل';

  @override
  String get multiplyBy2 => '×2 مضاعفة';

  @override
  String get multiplyBy4 => '×4 الجولة الأخيرة';

  @override
  String get screwZeroShort => 'سكرو (0)';

  @override
  String get cardPower => 'باور';

  @override
  String get cardPlus20 => '+20';

  @override
  String get cardScrollGreen => 'سكرول أخضر';

  @override
  String get cardScrollRed => 'سكرول أحمر';

  @override
  String get editsLogTitle => 'سجل التعديلات';

  @override
  String editsLogEntry(
    String name,
    int round,
    String oldValue,
    String newValue,
  ) {
    return '$name · الجولة $round: $oldValue ← $newValue';
  }

  @override
  String get editsLogEmpty => 'لا توجد تعديلات';

  @override
  String editsCount(int n) {
    return 'تعديلات ($n)';
  }

  @override
  String get tapScoreToEdit => 'اضغط على أي نتيجة لتعديلها';

  @override
  String get rulesTitle => 'قوانين اللعبة';

  @override
  String get rulesSearchHint => 'ابحث في القواعد والكروت';

  @override
  String get rulesNoResults => 'لا توجد نتائج مطابقة';

  @override
  String get rulesFilterAll => 'الكل';

  @override
  String get rulesCatBasics => 'الأساسيات';

  @override
  String get rulesCatPower => 'كروت الباور';

  @override
  String get rulesCatOscar => 'كروت أوسكار';

  @override
  String get rulesCatRamadan => 'كروت رمضان';

  @override
  String get rulesCatTeams => 'وضع الفرق';

  @override
  String get rulesCatGoal => 'الهدف';

  @override
  String get powerCardsTitle => 'الكروت الخاصة';

  @override
  String get powerCardsTooltip => 'مرجع الكروت';

  @override
  String get inviteFriend => 'ادعُ صديقًا';

  @override
  String inviteText(String link) {
    return 'جرّب «سكرو حاسبة» 🃏 حاسبة نقاط لعبة سكرو بسهولة وسرعة!\n$link';
  }

  @override
  String shareTextWithLink(String link) {
    return '📸 شوف نتيجتي! من تطبيق سكرو حاسبة\n$link';
  }

  @override
  String get shareCardDownload => 'حمّل التطبيق من Google Play';

  @override
  String get drawerSectionPlay => 'اللعب';

  @override
  String get drawerSectionCommunity => 'المجتمع';

  @override
  String get drawerSectionTools => 'أدوات';

  @override
  String get drawerSectionSettings => 'الإعدادات';

  @override
  String get weeklyReminderLabel => 'تذكير أسبوعي بلعبة';

  @override
  String get weeklyReminderSub => 'كل جمعة 8 مساءً';

  @override
  String get toggleThemeTooltip => 'تبديل الوضع الفاتح/الداكن';

  @override
  String get toggleLanguageTooltip => 'تغيير اللغة';

  @override
  String get version => 'الإصدار';

  @override
  String get heroTagline => 'احسب نقاط لعبتك بسهولة وسرعة';

  @override
  String get modeClassicTitle => 'كلاسيك';

  @override
  String get modeClassicDesc => 'كل لاعب لنفسه (من 2 إلى 12 لاعب)';

  @override
  String get modeFriendsTitle => 'صاحب صاحبه';

  @override
  String get modeFriendsDesc => 'فرق من لاعبين اثنين (حتى 4 فرق)';

  @override
  String roundOfFive(int n) {
    return 'الجولة $n من 5';
  }

  @override
  String get moreAppsTitle => 'تطبيقات تانية من MegTech';

  @override
  String get moreAppsGet => 'نزّل';

  @override
  String get moreAppsAll => 'كل تطبيقاتنا';

  @override
  String get aboutTitle => 'عن التطبيق';

  @override
  String get aboutDeveloperTitle => 'المطوّر';

  @override
  String aboutVersion(String version, String build) {
    return 'الإصدار $version ($build)';
  }

  @override
  String get aboutAppTitle => 'إيه هو سكرو حاسبة؟';

  @override
  String get aboutAppBody =>
      'سكرو حاسبة بيحسبلكم نقط السكرو وانتو بتلعبوا من غير ورقة وقلم: كلاسيك (كل واحد لنفسه) أو صاحب صاحبه. بيحفظ سجل الجولات، ويطلّع إحصائيات اللاعبين، ويخليكم تعملوا بطولة مع صحابكم.';

  @override
  String aboutDeveloperBody(String brand) {
    return 'سكرو حاسبة من تطوير $brand، مطوّر مستقل بيعمل ألعاب وتطبيقات عربية. التطبيق بيحسب كل حاجة على موبايلك، وسجل جولاتك محفوظ عندك.';
  }

  @override
  String get aboutWhatsApp => 'كلّمني على واتساب';

  @override
  String get aboutWhatsAppHint => 'مشكلة، سؤال، أو أي فكرة';

  @override
  String aboutWhatsAppMessage(String version) {
    return 'السلام عليكم، بخصوص تطبيق سكرو حاسبة (إصدار $version):';
  }

  @override
  String get aboutSuggest => 'اقترح فكرة';

  @override
  String get aboutSuggestHint => 'ميزة نفسك تشوفها في التطبيق؟ ابعتهالي';

  @override
  String get aboutSuggestMessage =>
      'السلام عليكم، عندي فكرة لتطبيق سكرو حاسبة:';

  @override
  String get aboutOpenFailed => 'مقدرناش نفتح واتساب. الرقم اتنسخ.';

  @override
  String get aboutContact => 'تواصل معانا';

  @override
  String get aboutEmailCopied => 'اتنسخ الإيميل';

  @override
  String get aboutRate => 'قيّم سكرو حاسبة على المتجر';

  @override
  String get aboutRateHint => 'لو التطبيق عجبك، تقييمك بيساعد ناس تانية تلاقيه';

  @override
  String get aboutShare => 'شارك التطبيق مع أصحابك';

  @override
  String get aboutLicenses => 'تراخيص المكتبات';

  @override
  String get aboutFooter => 'اقتراحاتكم بتخلي التطبيق أحسن. ابعتوها لنا.';

  @override
  String get aboutMadeBy => 'من';

  @override
  String get titlesHeader => 'الألقاب';

  @override
  String get titleKing => 'ملك السكرو';

  @override
  String titleKingDetail(int count) {
    return 'كسب $count مرة';
  }

  @override
  String get titleBiggestScrew => 'أكبر سكرو';

  @override
  String get titleCleanestGame => 'أنضف لعبة';

  @override
  String get titleMostGames => 'ابن الترابيزة';

  @override
  String titlePointsDetail(int points) {
    return '$points نقطة';
  }

  @override
  String titleGamesDetail(int count) {
    return 'لعب $count لعبة';
  }

  @override
  String shareCardWinner(String names) {
    return '🏆 الفايز: $names';
  }

  @override
  String shareResultMessage(String link) {
    return '🃏 دي نتيجة لعبتنا في سكرو حاسبة! احسبوا نقطكم انتو كمان:\n$link';
  }

  @override
  String get shareResultNow => 'ابعت النتيجة لصحابك';

  @override
  String get rematch => 'نفس اللاعيبة تاني';

  @override
  String get chatDeleteAccount => 'احذف حسابي';

  @override
  String get chatDeleteAccountTitle => 'تحذف حسابك في الشات؟';

  @override
  String get chatDeleteAccountBody =>
      'هنمسح حسابك وكل رسايلك وصورك في الشات نهائيًا، ومش هينفع نرجّعهم. ممكن تسجّل تاني في أي وقت.';

  @override
  String get chatDeleteAccountConfirm => 'احذف';

  @override
  String get chatAccountDeleted => 'اتمسح حسابك ورسايلك من الشات';

  @override
  String get chatDeleteAccountFailed =>
      'مقدرناش نمسح الحساب. اتأكد من النت وجرّب تاني.';

  @override
  String get liveStart => 'خلّي صحابك يتابعوا لايف';

  @override
  String liveOnAir(String code) {
    return 'لايف · $code';
  }

  @override
  String get liveStartFailed =>
      'مقدرناش نبدأ اللايف. اتأكد من النت وجرّب تاني.';

  @override
  String get liveHostTitle => 'اللعبة لايف';

  @override
  String get liveHostHint =>
      'صحابك يفتحوا «تابع لعبة لايف» من القائمة ويمسحوا الكود ده أو يكتبوه';

  @override
  String get liveCodeCopied => 'اتنسخ الكود';

  @override
  String get liveShareCode => 'ابعت الكود';

  @override
  String liveShareText(String code, String link) {
    return 'تابع لعبتنا لايف في سكرو حاسبة 🃏\nافتح «تابع لعبة لايف» واكتب الكود: $code\nمعندكش التطبيق؟ $link';
  }

  @override
  String get liveStop => 'وقّف اللايف';

  @override
  String get liveJoinTitle => 'تابع لعبة لايف';

  @override
  String get liveJoinHint =>
      'اكتب الكود اللي ظاهر عند صاحبك، أو امسح الـ QR من موبايله، وهتشوف النتيجة وهي بتتحدّث.';

  @override
  String get liveJoinButton => 'تابع';

  @override
  String get liveScanButton => 'امسح QR';

  @override
  String get liveCodeInvalid => 'الكود 6 حروف وأرقام، زي ABC234';

  @override
  String get liveScanTitle => 'امسح كود اللعبة';

  @override
  String get liveScanHint => 'وجّه الكاميرا على الـ QR اللي في موبايل صاحبك';

  @override
  String get liveScanError =>
      'مقدرناش نفتح الكاميرا. اسمح للتطبيق باستخدامها أو اكتب الكود بإيدك.';

  @override
  String liveViewerTitle(String code) {
    return 'لايف · $code';
  }

  @override
  String liveRound(int n) {
    return 'الجولة $n من 5';
  }

  @override
  String get liveFinished => 'الجولات خلصت';

  @override
  String get liveEnded => 'صاحب اللعبة وقّف اللايف';

  @override
  String get liveNotFound =>
      'مفيش لعبة لايف بالكود ده. اتأكد من الكود، أو يمكن اللعبة خلصت.';

  @override
  String get liveLoadError => 'مقدرناش نوصل للعبة. اتأكد من النت.';

  @override
  String get aboutPrivacy => 'سياسة الخصوصية';

  @override
  String get seasonIconTitle => 'أيقونة المناسبات';

  @override
  String get seasonIconSubtitle => 'أيقونة التطبيق بتلبس رمضان والعيد';

  @override
  String seasonCountdown(String greeting, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days يوم',
      few: '$days أيام',
      two: 'يومين',
      one: 'يوم',
    );
    return '$greeting · باقي $_temp0';
  }

  @override
  String get promoInstall => 'حمّل';
}
