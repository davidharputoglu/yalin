// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get cancel => 'إلغاء';

  @override
  String get validate => 'تأكيد';

  @override
  String get close => 'إغلاق';

  @override
  String get save => 'حفظ';

  @override
  String get install => 'تثبيت';

  @override
  String get later => 'لاحقًا';

  @override
  String get update => 'تحديث';

  @override
  String get searchHint => 'ابحث عن تطبيق أو أمر...';

  @override
  String get noResults => 'لا توجد نتائج';

  @override
  String get settingsTooltip => 'الإعدادات (Ctrl+,)';

  @override
  String get addAppTooltip => 'إضافة تطبيق (Ctrl+O)';

  @override
  String get noCategory => 'بدون فئة';

  @override
  String indexingError(String error) {
    return 'خطأ في الفهرسة: $error';
  }

  @override
  String get installedAppTitle => 'تطبيق مثبّت مسبقًا';

  @override
  String get searchPlaceholder => 'بحث...';

  @override
  String get noAppFound => 'لم يتم العثور على أي تطبيق';

  @override
  String get lutrisGameTitle => 'لعبة عبر Lutris';

  @override
  String get lutrisSearchHint => 'اسم اللعبة (كتالوج Lutris على الإنترنت)...';

  @override
  String get typeToSearchLutris => 'اكتب حرفين على الأقل لرؤية الألعاب';

  @override
  String get noLutrisGameFound => 'لم يتم العثور على أي لعبة';

  @override
  String get categoryLabel => 'الفئة';

  @override
  String get categoryGames => 'ألعاب';

  @override
  String get categoryUtility => 'أدوات';

  @override
  String get rawgSearching => 'جارٍ البحث عن النوع (RAWG)...';

  @override
  String get rawgSuggestedGenre => 'النوع المقترح (RAWG)';

  @override
  String get rawgUnreachable => 'تعذّر الوصول إلى RAWG أو أن المفتاح غير صالح.';

  @override
  String get checkMyKey => 'التحقق من مفتاحي';

  @override
  String get subcategoryLabel => 'الفئة الفرعية (اختياري)';

  @override
  String get createDesktopEntryLabel => 'إضافة إلى قائمة التطبيقات (.desktop)';

  @override
  String get createBundleLabel => 'إنشاء حزمة قابلة للتصدير (للمشاركة)';

  @override
  String get newYalinVersionTitle => 'إصدار جديد من Yalın';

  @override
  String newYalinVersionBody(String version, String current) {
    return 'الإصدار $version من Yalın متاح (لديك $current).\n\nهل تريد تنزيله وتثبيته الآن في الطرفية؟';
  }

  @override
  String get updatesAvailableTitle => 'تحديثات متاحة';

  @override
  String updatesAvailableBody(String list) {
    return 'يتوفر تحديث لـ: $list.\n\nهل تريد تشغيل التحديث الآن في الطرفية (ستُطلب منك كلمة المرور)؟';
  }

  @override
  String get yalinUpdateOpened => 'فُتحت الطرفية للتحديث.';

  @override
  String get yalinUpdateNoPackageOrTerminal =>
      'لا توجد حزمة متاحة لتوزيعتك، أو لم يتم العثور على طرفية رسومية.';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get autoCategorizationSection => 'التصنيف التلقائي';

  @override
  String get rawgExplanation =>
      'اختياري — يتيح لـ Yalın اقتراح الفئة/النوع تلقائيًا عبر قاعدة بيانات RAWG العامة (ألعاب الفيديو). مفتاح مجاني على rawg.io/apidocs.\nلا يتصل Yalın بـ RAWG عبر الإنترنت إلا عند إضافة لعبة، ولا يفعل ذلك أبدًا في الخلفية.';

  @override
  String get rawgApiKeyLabel => 'مفتاح RAWG API';

  @override
  String get aboutSection => 'حول';

  @override
  String yalinVersionLabel(String version) {
    return 'Yalın — الإصدار $version';
  }

  @override
  String get aboutBody =>
      'طوّره HARPUTOGLU David Yilmaz بمساعدة الذكاء الاصطناعي.\nرخصة GPLv3 — راجع ملف LICENSE.\nللتواصل: kasparof57@gmail.com';

  @override
  String yalinUpToDate(String version) {
    return 'Yalın محدَّث ($version).';
  }

  @override
  String get checkForUpdatesButton => 'التحقق من التحديثات';

  @override
  String get addToYalinTitle => 'إضافة إلى Yalın';

  @override
  String get browseFileOption => 'استعراض ملف';

  @override
  String get browseFileSubtitle => '.swf, .exe, .appimage, .sh...';

  @override
  String get installedAppOption => 'تطبيق مثبّت مسبقًا';

  @override
  String get installedAppSubtitle =>
      'اختر من التطبيقات المكتشفة على هذا النظام';

  @override
  String get scummvmGameOption => 'لعبة ScummVM';

  @override
  String get scummvmGameSubtitle =>
      'مجلد لعبة مغامرات كلاسيكية (point-and-click)';

  @override
  String get lutrisGameOption => 'لعبة عبر Lutris';

  @override
  String get lutrisGameSubtitle =>
      'كتالوج مجتمع Lutris (التثبيت يتولاه Lutris)';

  @override
  String alreadyAddedMessage(String name) {
    return '$name موجود بالفعل في مكتبتك.';
  }

  @override
  String addedSearchToLaunch(String name) {
    return 'تمت إضافة $name — ابحث عنه لتشغيله.';
  }

  @override
  String categorizeQuestion(String name) {
    return '$name — في أي فئة؟';
  }

  @override
  String get lutrisNotInstalledTitle => 'Lutris غير مثبّت';

  @override
  String get lutrisNotInstalledBody =>
      'يلزم Lutris لتثبيت الألعاب من كتالوج مجتمعه. يتولى Lutris نفسه عملية التثبيت (محرك سكربتات خاص به، لم يُعِد Yalın تنفيذه).';

  @override
  String get classicInstallOption => 'تثبيت كلاسيكي';

  @override
  String get viaFlatpakOption => 'عبر Flatpak';

  @override
  String get lutrisTerminalOpened =>
      'فُتحت الطرفية. بعد تثبيت Lutris، أعد إضافة لعبة Lutris.';

  @override
  String get noTerminalFound =>
      'لم يتم العثور على طرفية رسومية على هذا النظام.';

  @override
  String get scummvmNotInstalledTitle => 'ScummVM غير مثبّت';

  @override
  String get scummvmNotInstalledBody =>
      'يلزم ScummVM لتشغيل هذا النوع من الألعاب. هل تريد تثبيته الآن (من مستودعات Fedora الرسمية، في طرفية سترى فيها كل أمر)؟';

  @override
  String get scummvmCategorizeTitle => 'لعبة ScummVM — في أي فئة؟';

  @override
  String get scummvmTerminalOpened =>
      'فُتحت الطرفية. بعد انتهاء التثبيت، أعد إضافة لعبة ScummVM.';

  @override
  String get windowsFilesystemBlocked =>
      'هذا الملف موجود على قرص بتنسيق Windows (NTFS/exFAT/FAT). أذونات Linux (التنفيذ، بادئات Wine) لا تعمل هناك بشكل صحيح.\n\nلا يستطيع Yalın التعامل مع هذا الملف ما دام على هذا القرص — انقله إلى قسم ext4 أو btrfs، أو أعد تهيئة هذا القرص بنظام ملفات Linux.';

  @override
  String get windowsFilesystemBlockedFolder =>
      'هذا المجلد موجود على قرص بتنسيق Windows (NTFS/exFAT/FAT). انقله إلى قسم ext4 أو btrfs.';

  @override
  String unsupportedFileType(String ext) {
    return 'نوع الملف غير مدعوم بعد (.$ext).';
  }

  @override
  String get ruffleNotInstalledMessage =>
      'Ruffle غير مثبّت (أو ليس في PATH). ثبّته من https://ruffle.rs ثم حاول مجددًا.';

  @override
  String get ruffleDownloading =>
      'Ruffle غير مثبّت بعد — جارٍ التنزيل الآن (قد يستغرق لحظة حسب اتصالك)...';

  @override
  String get ruffleInstallFailed =>
      'تعذّر تثبيت Ruffle تلقائيًا (لا يوجد اتصال بالشبكة؟). ثبّته يدويًا من https://ruffle.rs ثم حاول مجددًا.';

  @override
  String get swfDetected =>
      'تم اكتشاف ملف Flash (.swf). اختر فئته وإعدادات Ruffle.';

  @override
  String get appimageDetected =>
      'تم اكتشاف AppImage — هل تريد جعله قابلًا للتنفيذ وتشغيله؟';

  @override
  String get shDetected => 'تم اكتشاف سكربت (.sh). اختر فئته وطريقة تشغيله.';

  @override
  String exeDetected(String handler) {
    return 'تم اكتشاف ملف Windows (.exe) — هل تريد فتحه باستخدام $handler؟';
  }

  @override
  String get handlerWine => 'Wine';

  @override
  String get handlerCrossOver => 'CrossOver';

  @override
  String get handlerWineZGUI => 'WineZGUI';

  @override
  String get directLaunch => 'تشغيل مباشر';

  @override
  String get alreadyInstalledOnSystem => 'مثبّت مسبقًا على هذا النظام';

  @override
  String get dedicatedPrefixGui => 'بادئة مخصصة + واجهة رسومية';

  @override
  String get whichToolTitle => 'افتح بأي أداة؟';

  @override
  String get wineHqNotYetAvailableTitle => 'مستودع WineHQ غير متاح بعد';

  @override
  String wineHqFallbackBody(String versions, String target) {
    return 'ليس لدى WineHQ مستودع لإصدارك بالتحديد بعد.\n\nالإصدارات المتاحة لدى WineHQ: $versions\n\nهل تريد استخدام «$target» بدلًا منه (قد يعمل لكن دون ضمان)؟ وإلا فألغِ وحاول مجددًا عندما ينشر WineHQ إصدارك.';
  }

  @override
  String get cancelIWait => 'إلغاء، سأنتظر';

  @override
  String useAnywayButton(String target) {
    return 'استخدام $target على أي حال';
  }

  @override
  String get warningTitle => 'تحذير';

  @override
  String get wineRiskBody =>
      'يضيف تثبيت WineHQ مستودعًا من طرف ثالث إلى نظامك ويثبّت حزمًا لا توفرها Fedora. في حالات نادرة قد يسبب ذلك تعارضات في الحزم أو عدم استقرار.\n\nينفّذ Yalın الأوامر في طرفية ظاهرة وبكلمة المرور الخاصة بك — لكن هذا التثبيت يتم على مسؤوليتك الخاصة. لا Yalın ولا مؤلفه مسؤولان عن أي مشكلات يسببها WineHQ نفسه.';

  @override
  String get understoodContinue => 'فهمت، تابع';

  @override
  String get wineNotDetectedTitle => 'لم يتم اكتشاف Wine';

  @override
  String get stableRecommended => 'مستقر (موصى به)';

  @override
  String get nativePackageSubtitle => 'الحزمة الأصلية لتوزيعتك';

  @override
  String get stagingOption => 'Staging';

  @override
  String get stagingSubtitle => 'مستودع WineHQ، رقع إضافية';

  @override
  String get develOption => 'Devel';

  @override
  String get develSubtitle => 'مستودع WineHQ، إصدار قيد التطوير';

  @override
  String get winezguiSubtitle => 'Wine + واجهة رسومية، بادئة مخصصة لكل لعبة';

  @override
  String get wineInstallOpened =>
      'فُتحت الطرفية للتثبيت. عند الانتهاء، أعد تشغيل ملف .exe هذا لتشغيله باستخدام Wine.';

  @override
  String get wineNoRepoNetworkError =>
      'تعذّر الوصول إلى خادم WineHQ للتحقق من الإصدارات المتاحة (لا يوجد اتصال بالشبكة؟). حاول مجددًا لاحقًا.';

  @override
  String get installWineZguiTitle => 'تثبيت WineZGUI';

  @override
  String get classicInstallRecommended => 'تثبيت كلاسيكي (موصى به)';

  @override
  String get fromGithubSources => 'من مصادر GitHub — بدون Flatpak';

  @override
  String get flatpakVersionOption => 'إصدار Flatpak';

  @override
  String get viaFlathub =>
      'عبر Flathub — بيئة تشغيل مشتركة مع تطبيقات Flatpak الأخرى';

  @override
  String get bothOption => 'كلاهما';

  @override
  String get bothSubtitle => 'يثبّت الإصدارين معًا';

  @override
  String get wineZguiInstallOpened =>
      'فُتحت الطرفية للتثبيت. عند الانتهاء، أعد تشغيل ملف .exe هذا.';

  @override
  String get afterLaunchSection => 'بعد تشغيل التطبيق';

  @override
  String get afterLaunchStay => 'البقاء مفتوحًا';

  @override
  String get afterLaunchHide => 'إخفاء النافذة';

  @override
  String get afterLaunchQuit => 'إغلاق Yalın';

  @override
  String get afterLaunchHint =>
      '«الإخفاء» يُبقي Yalın يعمل في الخلفية: شغّله مجددًا (من القائمة أو باختصار) لإظهار النافذة. يغلق Esc تطبيق Yalın، إلا في وضع «الإخفاء».';

  @override
  String get dosboxNotInstalledTitle => 'DOSBox غير مثبّت';

  @override
  String get dosboxNotInstalledBody =>
      'يلزم DOSBox لتشغيل ألعاب MS-DOS. هل تريد تثبيته الآن (في طرفية سترى فيها كل أمر)؟';

  @override
  String get dosboxTerminalOpened =>
      'فُتحت الطرفية. بعد تثبيت DOSBox، أعد إضافة اللعبة.';

  @override
  String get dosDetected =>
      'تم اكتشاف لعبة MS-DOS — هل تريد تشغيلها باستخدام DOSBox؟';

  @override
  String get dosSpeedTitle => 'سرعة اللعبة';

  @override
  String get dosSpeedAuto => 'تلقائي';

  @override
  String get dosSpeedSlow => 'بطيء (≈ 286)';

  @override
  String get dosSpeedNormal => 'عادي (≈ 386)';

  @override
  String get dosSpeedFast => 'سريع (≈ 486)';

  @override
  String get dosSpeedMax => 'الحد الأقصى';

  @override
  String get dosSpeedHint => 'أثناء اللعب: Ctrl+F11 يبطّئ، Ctrl+F12 يسرّع.';

  @override
  String editEntryTitle(String name) {
    return 'تعديل $name';
  }

  @override
  String get editEntryTooltip => 'تعديل (F2)';

  @override
  String get bannerSection => 'الصورة / اللافتة';

  @override
  String get bannerNone => 'لا توجد صورة';

  @override
  String get bannerChange => 'اختر صورة…';

  @override
  String get bannerAuto => 'تلقائي (Steam)';

  @override
  String get bannerRemove => 'إزالة الصورة';

  @override
  String get bannerAutoNeedsKey => 'أضف مفتاح RAWG في الإعدادات أولًا.';

  @override
  String get bannerAutoNotFound => 'لم يتم العثور على صورة لهذا الاسم.';

  @override
  String get speedSection => 'السرعة (DOSBOX)';

  @override
  String get rawgCredit => 'البيانات والصور: RAWG';

  @override
  String get isolateDataLabel =>
      'الاحتفاظ بالبيانات في مجلد التطبيق (وليس على القرص الرئيسي)';

  @override
  String get wineRunnersSection => 'إصدارات Wine';

  @override
  String get wineRunnersManage => 'إدارة إصدارات Wine…';

  @override
  String get wineRunnersTitle => 'إصدارات Wine';

  @override
  String get wineRunnersHint =>
      'إصدارات Wine خاصة، تُثبَّت بدون صلاحيات root في ~/.local/share/yalin/wine (عدة مئات من الميغابايت لكل منها). أنت من يختار أيّها يُستخدم لكل تطبيق.';

  @override
  String get wineRunnersInstalled => 'المثبّتة';

  @override
  String get wineRunnersAvailable => 'المتاحة على الإنترنت';

  @override
  String get wineRunnersNoneInstalled => 'لا توجد إصدارات خاصة مثبّتة.';

  @override
  String get wineRunnersFetching => 'جارٍ البحث عن الإصدارات المتاحة...';

  @override
  String get wineRunnersFetchFailed =>
      'تعذّر جلب القائمة (لا يوجد اتصال بالشبكة، أو تم بلوغ حدّ GitHub). حاول مجددًا لاحقًا.';

  @override
  String get wineRunnersInstalledBadge => 'مثبّت';

  @override
  String wineRunnersDownloading(int percent) {
    return 'جارٍ التنزيل… $percent%';
  }

  @override
  String get wineRunnersVerifying => 'جارٍ التحقق…';

  @override
  String get wineRunnersExtracting => 'جارٍ الاستخراج…';

  @override
  String wineRunnersInstallFailed(String name) {
    return 'فشل تثبيت $name.';
  }

  @override
  String get wineRunnersDeleteTooltip => 'حذف هذا الإصدار';

  @override
  String get wineRunnersSystem => 'Wine الخاص بالنظام';

  @override
  String get wineRunnerChoiceSubtitle => 'إصدار خاص بـ Yalın';

  @override
  String get wineVersionSection => 'إصدار Wine';

  @override
  String get makeExecOption => 'جعل ملفات مجلد قابلة للتنفيذ';

  @override
  String get makeExecSubtitle =>
      'الملفات الثنائية والسكربتات للعبة Linux مفكوكة الضغط';

  @override
  String get makeExecNone =>
      'لا توجد ملفات يلزم جعلها قابلة للتنفيذ في هذا المجلد.';

  @override
  String get makeExecConfirmTitle => 'جعلها قابلة للتنفيذ؟';

  @override
  String makeExecConfirmBody(int count, String list) {
    return 'سيتم جعل $count ملف(ات) قابلة للتنفيذ (ملفات ثنائية وسكربتات):\n\n$list';
  }

  @override
  String get makeExecApply => 'جعلها قابلة للتنفيذ';

  @override
  String makeExecDone(int count) {
    return 'تم جعل $count ملف(ات) قابلة للتنفيذ.';
  }

  @override
  String get pickFileTitle => 'اختيار ملف';

  @override
  String get pickFileAccept => 'فتح';

  @override
  String get pickFolderTitle => 'اختيار مجلد';

  @override
  String get pickFolderAccept => 'اختيار';

  @override
  String get windowMinimize => 'تصغير';

  @override
  String get windowMaximize => 'تكبير / استعادة';

  @override
  String launchingApp(String name) {
    return 'جارٍ تشغيل $name…';
  }

  @override
  String get settingsSectionGeneral => 'عام';

  @override
  String get settingsSectionWindow => 'النافذة';

  @override
  String get settingsSectionLibrary => 'المكتبة';

  @override
  String get settingsSectionWine => 'Wine';

  @override
  String get settingsSectionOnline => 'التصنيف عبر الإنترنت';

  @override
  String get settingsSectionUpdates => 'التحديثات';

  @override
  String get settingsSectionAbout => 'حول';

  @override
  String get languageLabel => 'اللغة';

  @override
  String get languageSystem => 'لغة النظام';

  @override
  String get windowStyleLabel => 'نمط النافذة';

  @override
  String get windowStyleNormal => 'نافذة عادية (شريط عنوان)';

  @override
  String get windowStyleFrameless => 'بلا إطار (نمط المشغّل)';

  @override
  String get windowStyleHint =>
      'النافذة العادية تُصغَّر وتُكبَّر وتُغلق ويُغيَّر حجمها مثل أي تطبيق آخر. وضع بلا إطار يعرض أزراره الخاصة أعلى اليمين؛ غيّر حجمه بسحب حوافه.';

  @override
  String get libraryManageButton => 'إدارة مكتبتي…';

  @override
  String get libraryHint =>
      'أعد التسمية، غيّر الفئة، عدّل أمر التشغيل، أو احذف تطبيقات وألعابًا.';

  @override
  String get openDataFolder => 'فتح مجلد بيانات Yalın';

  @override
  String get autoBannerToggle => 'جلب اللافتات تلقائياً';

  @override
  String get rawgKeySaved => 'تم حفظ المفتاح.';

  @override
  String get checkUpdatesOnStart => 'التحقق من التحديثات عند التشغيل';

  @override
  String get libraryTitle => 'مكتبتي';

  @override
  String get librarySearchHint => 'التصفية بالاسم أو الفئة...';

  @override
  String get libraryEmpty => 'مكتبتك فارغة. أضف تطبيقات عبر «+».';

  @override
  String libraryCount(int count) {
    return '$count عنصر';
  }

  @override
  String get selectAll => 'تحديد الكل';

  @override
  String selectedCount(int count) {
    return 'تم تحديد $count';
  }

  @override
  String get bulkCategoryButton => 'تغيير الفئة…';

  @override
  String bulkCategoryTitle(int count) {
    return 'تغيير فئة $count عنصر';
  }

  @override
  String get deleteButton => 'حذف';

  @override
  String get deleteEntriesTitle => 'الإزالة من المكتبة؟';

  @override
  String deleteEntriesBody(int count) {
    return 'ستتم إزالة $count عنصر من Yalın. لا تُحذف الملفات نفسها.';
  }

  @override
  String deleteOneBody(String name) {
    return 'ستتم إزالة $name من Yalın. لا تُحذف الملفات نفسها.';
  }

  @override
  String get editNameLabel => 'الاسم';

  @override
  String get editCommandLabel => 'أمر التشغيل';

  @override
  String get editCommandHint => 'متقدم: لا تعدّله إلا إذا كنت تعرف ما تفعله.';

  @override
  String get openFolderButton => 'فتح المجلد';

  @override
  String get editMenuItem => 'تعديل…';

  @override
  String get settingsSectionDos => 'DOS وQBasic';

  @override
  String get qbasicDetected =>
      'تم اكتشاف برنامج QBasic (.bas) — هل تريد تشغيله باستخدام DOSBox؟';

  @override
  String get qbasicNeedExeTitle => 'QBASIC.EXE مطلوب';

  @override
  String get qbasicNeedExeBody =>
      'لتشغيل برنامج QBasic، يحتاج Yalın إلى نسختك من QBASIC.EXE (المرفقة مع MS-DOS 5/6.22 وWindows 95/98). ستُنسخ إلى مجلد بيانات Yalın مرة واحدة فقط.';

  @override
  String get qbasicPickExe => 'اختر QBASIC.EXE…';

  @override
  String get qbasicBadFile => 'هذا الملف ليس QBASIC.EXE (ولا QB.EXE).';

  @override
  String qbasicShortName(String name) {
    return 'الاسم «$name» لا يناسب DOS (8 أحرف كحد أقصى قبل الامتداد، بدون مسافات). أعد تسمية الملف (مثلًا GORILLAS.BAS) ثم حاول مجددًا.';
  }

  @override
  String get qbasicPathLabel => 'QBASIC.EXE المستخدم';

  @override
  String get qbasicNotSet => 'غير محدد';

  @override
  String get qbasicRemove => 'إزالة';

  @override
  String get qbasicHint =>
      'QBasic هي لغة البرمجة القديمة من Microsoft لنظام MS-DOS. لتشغيل لعبة QBasic (ملف .bas)، يحتاج Yalın إلى برنامج QBASIC.EXE الذي لا تسمح Microsoft بتوزيعه. إذا كانت لديك نسخة (MS-DOS 5/6.22، Windows 95/98…)، فانقر «اختر QBASIC.EXE…»: ينسخها Yalın إلى مجلده الخاص ويستخدمها لجميع ألعاب .bas لديك. عند انتهاء البرنامج يعود QBasic إلى محرره: أغلق نافذة DOSBox ببساطة. لا تلعب ألعاب QBasic؟ يمكنك تجاهل هذه الصفحة.';

  @override
  String get installerMenuOption => 'تثبيت برنامج Windows';

  @override
  String get installerMenuSubtitle => 'ملفات تثبيت .exe أو .msi (عبر Wine)';

  @override
  String get installerLooksTitle => 'برنامج تثبيت؟';

  @override
  String installerLooksBody(String name) {
    return 'يبدو أن «$name» برنامج تثبيت. هل تريد تثبيته (سيعثر Yalın لاحقًا على البرنامج المثبَّت ليضيفه إلى مكتبتك) أم تشغيله كما هو؟';
  }

  @override
  String get installerRunAsIs => 'تشغيله كما هو';

  @override
  String get wineRequiredTitle => 'Wine مطلوب';

  @override
  String get wineRequiredBody =>
      'يلزم Wine لتثبيت برامج Windows. نزّل إصدارًا من Wine بدون صلاحيات root («إدارة إصدارات Wine»)، أو ثبّت Wine عبر مدير الحزم في توزيعتك.';

  @override
  String get installerPrefixTitle => 'أين تريد تثبيت البرنامج؟';

  @override
  String get installerPrefixBody =>
      'ينشئ Yalın بيئة Wine مخصصة لهذا البرنامج (عدة مئات من الميغابايت). يمكنك وضعها على قرص آخر لتجنّب إثقال القرص الرئيسي.';

  @override
  String get installerPrefixDefault => 'المجلد الافتراضي لـ Yalın';

  @override
  String get installerPrefixChoose => 'اختيار مجلد آخر…';

  @override
  String get installerWaitTitle => 'جارٍ التثبيت…';

  @override
  String get installerWaitBody =>
      'أنهِ التثبيت في النافذة التي فُتحت للتو. سيتابع Yalın بعدها تلقائيًا. (قد يستغرق التشغيل الأول لحظة: Wine يجهّز بيئته.)';

  @override
  String get installerStopWaiting => 'التوقف عن الانتظار';

  @override
  String get installerFoundTitle => 'البرامج المثبَّتة';

  @override
  String get installerFoundBody => 'اختر البرامج التي تريد إضافتها إلى مكتبتك:';

  @override
  String installerNothingFound(String path) {
    return 'لم يتم اكتشاف أي برنامج جديد في بيئة Wine:\n$path\n\nإذا نجح التثبيت، فأضف ملف .exe الخاص به عبر «استعراض ملف».';
  }

  @override
  String get installerAddSelected => 'إضافة';

  @override
  String installerAdded(int count) {
    return 'تمت إضافة $count برنامج(برامج).';
  }

  @override
  String get optShellSection => 'تشغيل السكربت';

  @override
  String get optTerminalShow => 'إظهار طرفية';

  @override
  String get optTerminalInDir => 'فتح الطرفية في مجلد البرنامج';

  @override
  String get optRuffleSection => 'إعدادات RUFFLE';

  @override
  String get optQuality => 'جودة الصورة';

  @override
  String get optQualityLow => 'منخفضة';

  @override
  String get optQualityMedium => 'متوسطة';

  @override
  String get optQualityHigh => 'عالية';

  @override
  String get optQualityBest => 'الأفضل';

  @override
  String get optFullscreen => 'ملء الشاشة';

  @override
  String get optNoGui => 'إخفاء شريط قوائم Ruffle';

  @override
  String get optGraphics => 'العرض الرسومي';

  @override
  String get optGraphicsHint => 'إذا لم تفتح اللعبة، جرّب «OpenGL».';

  @override
  String get optFrameRate => 'سرعة اللعبة (إطارات في الثانية)';

  @override
  String get optFrameRateHint =>
      'اتركه فارغًا للاحتفاظ بسرعة اللعبة الأصلية. كلما قلّ الرقم أصبحت اللعبة أبطأ.';

  @override
  String get launchFailedTitle => 'توقف البرنامج';

  @override
  String launchFailedBody(String name, int code) {
    return 'توقف $name مباشرة بعد التشغيل (الرمز $code). هذا ما عرضه:';
  }

  @override
  String get launchNoOutput => '(لم يعرض البرنامج أي رسالة)';

  @override
  String get settingsSectionLaunch => 'تشغيل البرامج';

  @override
  String get shDefaultsTitle => 'السكربتات (.sh)';

  @override
  String get shDefaultsHint =>
      'إعدادات تُطبَّق افتراضيًا عند إضافة سكربت. يمكنك أيضًا اختيارها لكل سكربت على حدة، عند الإضافة أو لاحقًا عبر «تعديل».';

  @override
  String get askFileAtLaunch => 'طلب ملف عند كل تشغيل';

  @override
  String get askFileAtLaunchHint =>
      'يفتح Yalın نافذة لاختيار ملف، ثم يشغّل البرنامج بهذا الملف كوسيط.';

  @override
  String get battleNetSection => 'Battle.net (اختياري)';

  @override
  String get battleNetHint =>
      'لفتح لعبة ثبّتها Battle.net مباشرة، أضف رمزها أدناه (مثل WoW لـ World of Warcraft و D3 لـ Diablo III). يحتفظ الأمر بمجلد Wine نفسه.';

  @override
  String get battleNetGameLabel => 'رمز اللعبة (مثل WoW أو D3)';

  @override
  String get battleNetAddArg => 'إضافة الوسيط إلى أمر التشغيل';

  @override
  String get lutrisOnlineSection => 'Lutris (عبر الإنترنت)';

  @override
  String get lutrisOnlineSubtitle => 'التثبيت أو التشغيل عبر Lutris';

  @override
  String get settingsSectionGog => 'GOG.com';

  @override
  String get gogHint =>
      'اربط حساب GOG لعرض ألعابك وتثبيتها. يقوم Yalın بتنزيل gogdl وتحديثه تلقائيًا دون حزم نظام.';

  @override
  String get gogLoginButton => 'تسجيل الدخول إلى GOG';

  @override
  String get gogLogoutButton => 'تسجيل الخروج';

  @override
  String get gogLoggedIn => 'تم تسجيل الدخول إلى GOG';

  @override
  String get gogNotLoggedIn => 'لم يتم تسجيل الدخول إلى GOG';

  @override
  String get gogLoginTitle => 'تسجيل الدخول إلى GOG';

  @override
  String get gogLoginBody =>
      '1. يفتح المتصفح صفحة تسجيل الدخول إلى GOG.\n2. بعد تسجيل الدخول، انسخ عنوان الصفحة (يحتوي على code=...) أو الرمز فقط.\n3. الصقه أدناه ثم أكّد.';

  @override
  String get gogLoginFieldLabel => 'الرمز أو عنوان العودة';

  @override
  String get gogLoginAction => 'تأكيد تسجيل الدخول';

  @override
  String get gogLoginFailed =>
      'تعذر تسجيل الدخول إلى GOG. تحقق من الرمز وحاول مرة أخرى.';

  @override
  String get gogGamesButton => 'ألعاب GOG الخاصة بي';

  @override
  String get gogGamesTitle => 'ألعاب GOG الخاصة بي';

  @override
  String get gogGamesEmpty => 'لم يتم العثور على ألعاب في حساب GOG هذا.';

  @override
  String get gogGamesLoading => 'جارٍ تحميل ألعاب GOG…';

  @override
  String get gogGamesError =>
      'تعذر جلب قائمة ألعاب GOG (تسجيل الدخول أو الشبكة).';

  @override
  String get gogRetry => 'إعادة المحاولة';

  @override
  String get gogMenuOption => 'لعبة GOG.com';

  @override
  String get gogMenuSubtitle => 'تنزيل لعبة من حساب GOG وتثبيتها';

  @override
  String gogInstallTitle(String name) {
    return 'تثبيت $name';
  }

  @override
  String get gogInstallBody => 'اختر مكان تنزيل اللعبة وتثبيتها.';

  @override
  String get gogInstallDefault => 'المجلد الافتراضي لـ Yalın';

  @override
  String get gogInstallChoose => 'اختيار مجلد آخر…';

  @override
  String gogDownloading(String name) {
    return 'جارٍ تنزيل $name وتثبيتها…';
  }

  @override
  String gogDownloadFailed(String name) {
    return 'فشل تنزيل $name.';
  }

  @override
  String gogNoExe(String path) {
    return 'تم تنزيل اللعبة في $path، لكن لم يتم العثور على برنامج .exe.';
  }

  @override
  String gogInstalled(String name) {
    return 'تمت إضافة $name إلى المكتبة.';
  }

  @override
  String get gogGogdlMissing => 'تعذر تنزيل gogdl (لا توجد شبكة؟).';

  @override
  String get gogSearchHint => 'البحث عن لعبة';

  @override
  String gogVersionLabel(String version) {
    return 'gogdl $version';
  }

  @override
  String yalinUpdateReady(String version) {
    return 'التحديث $version جاهز. سيتم تثبيته تلقائيًا عند التشغيل التالي لـ Yalın.';
  }

  @override
  String get yalinAutoUpdateHint =>
      'يقوم Yalın بتحديث نفسه في الخلفية دون كلمة مرور. يُفعَّل الإصدار الجديد عند التشغيل التالي.';

  @override
  String get offlineImportButton => 'لديّ ملفات التثبيت بالفعل…';

  @override
  String get offlineImportTitle => 'ملف تثبيت دون اتصال';

  @override
  String offlineImportFound(String count) {
    return 'تم العثور على $count ملف .bin بجوار ملف التثبيت. سيبدأ Yalın التثبيت باستخدام Wine من هذا المجلد.';
  }

  @override
  String get offlineImportNoBin =>
      'لم يتم العثور على ملف .bin بجوار ملف التثبيت. تابع إذا كان هذا طبيعيًا (مثلًا لملف .msi).';

  @override
  String get offlineMenuOption => 'ملف تثبيت دون اتصال (GOG…)';

  @override
  String get offlineMenuSubtitle =>
      'التثبيت باستخدام ملفات .exe و .bin التي تم تنزيلها بالفعل';

  @override
  String gogPlatformTitle(String name) {
    return 'اختر إصدار $name';
  }

  @override
  String get gogPlatformLinux => 'إصدار Linux الأصلي';

  @override
  String get gogPlatformLinuxHint =>
      'يُنزَّل لنظام Linux ويُشغَّل مباشرة دون Wine.';

  @override
  String get gogPlatformWindows => 'إصدار Windows (Wine)';

  @override
  String get gogPlatformWindowsHint =>
      'يُنزَّل لنظام Windows ويُشغَّل باستخدام Wine.';

  @override
  String gogNoLinuxExe(String path) {
    return 'تم تنزيل اللعبة في $path، لكن لم يتم العثور على برنامج Linux قابل للتشغيل.';
  }

  @override
  String get bannerFromFolder => 'اختر من المجلد…';

  @override
  String get bannerFromFolderTitle => 'الصور الموجودة في المجلد';

  @override
  String get optRunInDir => 'تشغيل في مجلد التطبيق';

  @override
  String get searchImagesLabel => 'البحث عن صور في المجلد';

  @override
  String get labelFileType => 'نوع الملف';

  @override
  String get labelOrigin => 'المصدر';

  @override
  String get typeShellScript => 'برنامج نصي shell ‎(.sh)';

  @override
  String get typeFlashSwf => 'رسوم Flash ‎(.swf)';

  @override
  String get typeAppImage => 'تطبيق AppImage ‎(.AppImage)';

  @override
  String get typeWindowsExe => 'برنامج Windows ‎(.exe)';

  @override
  String get typeDosProgram => 'برنامج MS-DOS';

  @override
  String get typeQBasic => 'برنامج QBasic ‎(.bas)';

  @override
  String get typeLinuxBinary => 'ملف ثنائي Linux';

  @override
  String get typeLutrisGame => 'لعبة Lutris';

  @override
  String get typeScummVmGame => 'لعبة ScummVM';

  @override
  String get typeDesktopApp => 'تطبيق Linux ‎(.desktop)';

  @override
  String get typeUnknown => 'ملف';

  @override
  String get originLocalFile => 'ملف محلي';

  @override
  String get originLinux => 'Linux';

  @override
  String get originWindows => 'Windows';

  @override
  String get originWine => 'Wine';

  @override
  String get originDos => 'MS-DOS';

  @override
  String get originGogLinux => 'GOG · Linux أصلي';

  @override
  String get originGogWindows => 'GOG · Windows (Wine)';

  @override
  String get originUnknown => 'غير معروف';

  @override
  String get launchTooltip => 'تشغيل';

  @override
  String get steamMenuOption => 'لعبة Steam';

  @override
  String get steamMenuSubtitle => 'إضافة لعبة Steam مثبتة';

  @override
  String get steamGamesTitle => 'ألعاب Steam المثبتة';

  @override
  String get steamGamesEmpty =>
      'لم يتم العثور على ألعاب Steam مثبتة. تأكد من تثبيت Steam.';

  @override
  String get steamGamesLoading => 'جارٍ البحث عن ألعاب Steam…';

  @override
  String get typeSteamGame => 'لعبة Steam';

  @override
  String get battlenetMenuOption => 'Battle.net (Blizzard)';

  @override
  String get battlenetMenuSubtitle => 'تثبيت أو إضافة مشغل Battle.net';

  @override
  String get battlenetDownloadTitle => 'تثبيت Battle.net';

  @override
  String get battlenetDownloading => 'جارٍ تنزيل مثبت Battle.net…';

  @override
  String get battlenetDownloadFailed => 'فشل تنزيل Battle.net.';

  @override
  String get battlenetInstallTitle => 'تثبيت Battle.net';

  @override
  String get battlenetInstalling => 'جارٍ تثبيت مشغل Battle.net باستخدام Wine…';

  @override
  String get battlenetInstallFailed =>
      'تعذر تثبيت Battle.net (لم يتم العثور على المشغل).';

  @override
  String get typeBattleNet => 'مشغل Battle.net';

  @override
  String get originBattleNet => 'Blizzard · Battle.net (Wine)';

  @override
  String get gogToolDownloading => 'جارٍ تنزيل gogdl…';

  @override
  String get gogInstallFolderLabel => 'مجلد التثبيت';

  @override
  String get gogInstallDlcs => 'تثبيت الإضافات (DLC) أيضاً';

  @override
  String get gogInstallLanguage => 'لغة اللعبة';

  @override
  String get gogViewStore => 'عرض صفحة GOG (فيديوهات، صور)';

  @override
  String get archiveMenuOption => 'استيراد أرشيف مضغوط';

  @override
  String get archiveMenuSubtitle =>
      'ZIP و7Z وRAR وTAR…: فك الضغط وإضافة اللعبة أو الأداة';

  @override
  String archiveDetected(String name) {
    return 'تم اكتشاف أرشيف: $name';
  }

  @override
  String get archiveBody =>
      'يفك Yalın ضغط الأرشيف في هذا المجلد، ثم يبحث عن البرنامج لإضافته إلى المكتبة.';

  @override
  String get archiveFolderLabel => 'مجلد التثبيت';

  @override
  String get archiveExtract => 'فك الضغط';

  @override
  String archiveExtracting(String name) {
    return 'جاري فك ضغط $name…';
  }

  @override
  String get archiveExtractFailed => 'تعذر فك ضغط الأرشيف.';

  @override
  String get archiveMissingTool =>
      'ثبّت أداة فك ضغط (unzip أو 7zip/7z أو unrar) ثم أعد المحاولة.';

  @override
  String archiveNoProgram(String folder) {
    return 'تم فك ضغط الأرشيف في $folder، لكن لم يتم العثور على برنامج لتشغيله.';
  }

  @override
  String get archiveChooseTitle => 'اختر البرنامج المراد إضافته';

  @override
  String get binaryDetected => 'تم اكتشاف ملف تنفيذي لنظام Linux';

  @override
  String get settingsSectionExport => 'التصدير والاستيراد';

  @override
  String get exportHint =>
      'صدّر تطبيقاتك وإعدادات Yalın إلى قرص خارجي مهيأ بنظام ملفات Linux (ext4، ext3، btrfs، xfs…). لا تُقبل أقراص NTFS وexFAT وFAT.';

  @override
  String get exportAppsTitle => 'تصدير التطبيقات (الألعاب والأدوات)';

  @override
  String get exportAppsSubtitle =>
      'ينسخ ملفات التطبيقات والمكتبة والأغلفة إلى قرص Linux خارجي.';

  @override
  String get exportAppsButton => 'تصدير التطبيقات…';

  @override
  String get exportConfigTitle => 'تصدير إعدادات Yalın';

  @override
  String get exportConfigSubtitle =>
      'ينسخ الإعدادات والمكتبة والأغلفة والسكربتات وجلسة GOG.';

  @override
  String get exportConfigButton => 'تصدير الإعدادات…';

  @override
  String get exportConfigNote =>
      'الألعاب والأدوات (Wine وRuffle وGOG) غير مضمنة في الإعدادات: صدّرها عبر «تصدير التطبيقات».';

  @override
  String get exportLinuxOnlyTitle => 'مطلوب قرص Linux';

  @override
  String get exportLinuxOnlyBody =>
      'المجلد المختار ليس على قرص Linux (ext4، ext3، btrfs، xfs…).\n\nاختر مجلدًا على قرص خارجي مهيأ بنظام ملفات Linux. لا تُقبل أقراص NTFS وexFAT وFAT.';

  @override
  String get exportEmptyLibrary => 'مكتبتك فارغة: لا يوجد تطبيق لتصديره.';

  @override
  String exportAppsProgress(String name) {
    return 'جارٍ تصدير $name…';
  }

  @override
  String exportAppsDone(int count, String folder) {
    return 'تم تصدير $count تطبيقًا إلى $folder.';
  }

  @override
  String exportAppsDoneMissing(int count, String folder, int missing) {
    return 'تم تصدير $count تطبيقًا إلى $folder.\n$missing تطبيقًا بدون ملفات (تطبيق نظام أو ملف غير موجود): تم تصدير البطاقة فقط.';
  }

  @override
  String get exportConfigProgress => 'جارٍ تصدير الإعدادات…';

  @override
  String exportConfigDone(String folder) {
    return 'تم تصدير الإعدادات إلى $folder.';
  }

  @override
  String exportFailed(String error) {
    return 'فشل التصدير: $error';
  }

  @override
  String get settingsSectionAppearance => 'المظهر';

  @override
  String get appearanceHint =>
      'خصّص مظهر Yalın. يتم حفظ الثيم المختار وإعادة تطبيقه عند التشغيل التالي.';

  @override
  String get themeSectionPresets => 'الثيمات المضمنة';

  @override
  String get themeSectionCustom => 'ثيماتي';

  @override
  String get themeCustomEmpty => 'لا يوجد ثيم مخصص بعد. أنشئ ثيمك بألوانك.';

  @override
  String get themeCreateButton => 'إنشاء ثيم مخصص…';

  @override
  String get themeEditButton => 'تعديل';

  @override
  String get themeDeleteButton => 'حذف';

  @override
  String get themeEditorTitleNew => 'ثيم مخصص جديد';

  @override
  String get themeEditorTitleEdit => 'تعديل الثيم';

  @override
  String get themeNameLabel => 'اسم الثيم';

  @override
  String get themeNameRequired => 'أعطِ الثيم اسمًا.';

  @override
  String get themeColorBackground => 'الخلفية';

  @override
  String get themeColorContainer => 'اللوحات';

  @override
  String get themeColorAccent => 'لون التمييز';

  @override
  String get themeColorText => 'النص';

  @override
  String get themePreview => 'معاينة';

  @override
  String get themeHue => 'اللون';

  @override
  String get themeSaturation => 'التشبع';

  @override
  String get themeBrightness => 'السطوع';

  @override
  String get themeHexLabel => 'رمز اللون (#RRGGBB)';

  @override
  String themeSaved(String name) {
    return 'تم حفظ الثيم «$name».';
  }

  @override
  String get themeDeleted => 'تم حذف الثيم.';

  @override
  String get themeDeleteConfirmTitle => 'حذف هذا الثيم؟';

  @override
  String themeDeleteConfirmBody(String name) {
    return 'سيتم حذف الثيم «$name» من ثيماتك المخصصة.';
  }

  @override
  String get clearSearch => 'مسح البحث';

  @override
  String get themeNameTurquoise => 'تركواز';

  @override
  String get themeNameAquamarine => 'أكوا مارين';

  @override
  String get themeNameBlack => 'أسود';

  @override
  String get themeNameDark => 'داكن';

  @override
  String get themeNameOcean => 'محيط';

  @override
  String get themeNameEmerald => 'زمردي';

  @override
  String get themeNameAmethyst => 'جمشتي';

  @override
  String get themeNameAmber => 'كهرماني';

  @override
  String get themeNameRuby => 'ياقوتي';

  @override
  String get themeNameRose => 'وردي';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get settingsSectionSteam => 'Steam';

  @override
  String get settingsSectionEpic => 'Epic Games';

  @override
  String get settingsSectionEa => 'EA';

  @override
  String get typeEpicGame => 'لعبة Epic Games';

  @override
  String get typeEaApp => 'EA App';

  @override
  String get originEpic => 'Epic Games';

  @override
  String get originEa => 'EA';

  @override
  String get steamAccountMenuOption => 'ألعاب حسابي على Steam';

  @override
  String get steamAccountMenuSubtitle => 'عرض وإضافة ألعاب حسابك على Steam';

  @override
  String get steamAccountHint =>
      'أدخل مفتاح API الخاص بـ Steam ومعرّف Steam (SteamID64 أو رابط الملف الشخصي أو الاسم المخصص) لعرض ألعاب حسابك.';

  @override
  String get steamApiKeyLabel => 'مفتاح API الخاص بـ Steam';

  @override
  String get steamIdLabel => 'معرّف Steam (SteamID64 أو رابط الملف الشخصي)';

  @override
  String get steamOpenApiKey => 'الحصول على مفتاح API لـ Steam';

  @override
  String get steamProfilePublicHint =>
      'يجب أن يكون ملفك الشخصي على Steam عامًا (الخصوصية ← تفاصيل اللعبة: عام) حتى يتمكن Yalın من قراءة قائمة ألعابك.';

  @override
  String get steamConnectButton => 'ربط حساب Steam';

  @override
  String get steamDisconnectButton => 'قطع الاتصال';

  @override
  String steamAccountConnected(String name) {
    return 'تم ربط حساب Steam: $name';
  }

  @override
  String get steamConnectedToast => 'تم ربط حساب Steam.';

  @override
  String get steamNotConnected => 'لا يوجد حساب Steam مرتبط.';

  @override
  String get steamAccountConnectFailed =>
      'تعذّر الاتصال بـ Steam. تحقق من مفتاح API والمعرّف.';

  @override
  String get steamAccountEmptyFields => 'أدخل مفتاح API ومعرّف Steam.';

  @override
  String get steamAccountPrivate =>
      'قائمة الألعاب مخفية: اجعل ملفك الشخصي على Steam عامًا (تفاصيل اللعبة: عام).';

  @override
  String get steamAccountGamesTitle => 'ألعاب حسابي على Steam';

  @override
  String get steamAccountGamesEmpty =>
      'لم يتم العثور على ألعاب في حساب Steam هذا.';

  @override
  String get steamGamesSearchHint => 'ابحث عن لعبة';

  @override
  String steamInstallOpened(String name) {
    return 'تم فتح تثبيت «$name» في Steam.';
  }

  @override
  String get steamMenuInAddHint =>
      'تجد هذه الحسابات أيضًا في قائمة + بالمكتبة.';

  @override
  String get epicMenuOption => 'حساب Epic Games';

  @override
  String get epicMenuSubtitle => 'تسجيل الدخول وتثبيت ألعاب Epic Games';

  @override
  String get epicAccountHint =>
      'اربط حساب Epic Games باستخدام Legendary (أداة مفتوحة المصدر). ينزّل Yalın أداة Legendary تلقائيًا ويثبّت الألعاب باستخدام Wine.';

  @override
  String epicConnected(String name) {
    return 'تم ربط حساب Epic: $name';
  }

  @override
  String get epicConnectedToast => 'تم ربط حساب Epic Games.';

  @override
  String get epicNotConnected => 'لا يوجد حساب Epic Games مرتبط.';

  @override
  String get epicLoginTitle => 'حساب Epic Games';

  @override
  String get epicLoginBody =>
      'افتح صفحة تسجيل الدخول إلى Epic وسجّل الدخول، ثم انسخ قيمة «authorizationCode» الظاهرة والصقها هنا (يُقبل أيضًا ملف JSON الكامل).';

  @override
  String get epicLoginOpenPage => 'فتح صفحة تسجيل الدخول إلى Epic';

  @override
  String get epicLoginFieldLabel => 'رمز تفويض Epic';

  @override
  String get epicLoginAction => 'تسجيل الدخول';

  @override
  String get epicLoginFailed => 'تعذّر الاتصال بـ Epic. تحقق من الرمز الملصق.';

  @override
  String get epicLogout => 'قطع الاتصال';

  @override
  String get epicPreparing => 'جارٍ تجهيز Legendary…';

  @override
  String get epicLegendaryDownloading => 'جارٍ تنزيل Legendary (Epic Games)…';

  @override
  String get epicLegendaryFailed => 'تعذّر تنزيل Legendary لـ Epic Games.';

  @override
  String get epicLoggingIn => 'جارٍ تسجيل الدخول إلى حساب Epic…';

  @override
  String get epicGamesTitle => 'ألعاب حسابي على Epic';

  @override
  String get epicGamesLoading => 'جارٍ تحميل ألعاب Epic…';

  @override
  String get epicGamesLoadFailed => 'تعذّر تحميل ألعاب Epic. تحقق من اتصالك.';

  @override
  String get epicGamesEmpty => 'لم يتم العثور على ألعاب في حساب Epic هذا.';

  @override
  String get epicInstalled => 'مثبّتة';

  @override
  String get epicNotInstalled => 'غير مثبّتة';

  @override
  String epicDownloading(String name) {
    return 'جارٍ تنزيل $name…';
  }

  @override
  String epicInstallTitle(String name) {
    return 'تثبيت $name';
  }

  @override
  String get epicInstallFailed => 'فشل تثبيت لعبة Epic.';

  @override
  String epicInstalledMessage(String name) {
    return 'تم تثبيت لعبة Epic: $name';
  }

  @override
  String get epicGamesButton => 'عرض ألعاب Epic الخاصة بي';

  @override
  String get eaMenuOption => 'EA App (EA)';

  @override
  String get eaMenuSubtitle => 'تثبيت أو إضافة مشغّل EA App';

  @override
  String get eaInfoHint =>
      'يتم تسجيل الدخول إلى حساب EA داخل EA App. ينزّل Yalın المثبّت الرسمي ويثبّته باستخدام Wine ويضيف المشغّل إلى المكتبة.';

  @override
  String get eaInstalledStatus => 'EA App مثبّتة.';

  @override
  String get eaNotInstalledStatus => 'EA App غير مثبّتة.';

  @override
  String get eaInstallButton => 'تثبيت EA App';

  @override
  String get eaAddButton => 'إضافة EA App إلى المكتبة';

  @override
  String get eaWebsiteButton => 'الموقع الرسمي لـ EA';

  @override
  String get eaDownloadTitle => 'تنزيل EA App';

  @override
  String get eaDownloading => 'جارٍ تنزيل مثبّت EA App…';

  @override
  String get eaDownloadFailed => 'تعذّر تنزيل EA App.';

  @override
  String get eaInstallTitle => 'تثبيت EA App';

  @override
  String get eaInstalling => 'جارٍ تثبيت EA App باستخدام Wine…';

  @override
  String get eaInstallFailed => 'تعذّر تثبيت EA App.';

  @override
  String get eaAddedToLibrary => 'تمت إضافة EA App إلى المكتبة.';

  @override
  String get deleteForeverButton => 'حذف نهائي';

  @override
  String get deleteForeverTitle => 'هل تريد الحذف النهائي؟';

  @override
  String deleteForeverBody(String name) {
    return 'سيتم مسح «$name» وملفاته من القرص. هذا الإجراء لا يمكن التراجع عنه.';
  }

  @override
  String deleteForeverBodyCount(int count) {
    return 'سيتم مسح $count عنصرًا وملفاتها من القرص. هذا الإجراء لا يمكن التراجع عنه.';
  }

  @override
  String get deleteForeverTargetsLabel => 'سيتم حذف:';

  @override
  String get deleteForeverKindGame => 'مجلد اللعبة / التطبيق';

  @override
  String get deleteForeverKindPrefix => 'بادئة Wine';

  @override
  String get deleteForeverKindData => 'مجلد البيانات';

  @override
  String get deleteForeverKindFile => 'ملف';

  @override
  String get deleteForeverNoTargets =>
      'لم يتم العثور على مجلد لعبة أو بادئة Wine: سيتم حذف مدخل المكتبة وصورته فقط.';

  @override
  String get deleteForeverFailedTitle => 'الحذف غير مكتمل';

  @override
  String deleteForeverFailedBody(String paths) {
    return 'تعذّر الحذف:\n$paths\nتم الإبقاء على المدخل في المكتبة.';
  }

  @override
  String get deleteForeverKindLauncher => 'اختصار .desktop';

  @override
  String get deleteForeverCheckTitle => 'فحص بعد الحذف';

  @override
  String get deleteForeverCheckBody =>
      'لا تزال هذه الملفات أو البادئات المرتبطة بالمدخل موجودة:';

  @override
  String get deleteForeverCheckHint =>
      'لم يتم حذفها تلقائيًا (مجلد مشترك، خارج مجلدك الشخصي، أو عنصر غير مُدار بواسطة Yalın). يمكنك حذفها يدويًا إذا لم تعد بحاجة إليها.';

  @override
  String get deleteForeverCleanButton => 'حذف البقايا';

  @override
  String get deleteForeverCleanTitle => 'هل تريد حذف البقايا؟';

  @override
  String deleteForeverCleanBody(int count) {
    return 'سيتم حذف $count عنصرًا متبقيًا نهائيًا. هذا الإجراء لا يمكن التراجع عنه.';
  }

  @override
  String get deleteForeverCleanDone => 'تم مسح البقايا المحذوفة.';

  @override
  String get deleteForeverCheckSafeHint =>
      'يمكن مسح البقايا التي يمكن حذفها دون خطر فقط باستخدام الزر أدناه؛ احذف البقية يدويًا إذا لم تعد بحاجة إليها.';

  @override
  String get lutrisChooseVersionTitle => 'اختر إصدارًا';

  @override
  String get lutrisNoVersionFound => 'لم يتم العثور على إصدار';

  @override
  String get lutrisUseDefaultVersion => 'استخدم الإصدار الافتراضي';

  @override
  String get settingsSectionItch => 'itch.io';

  @override
  String get itchHint =>
      'اربط حساب itch.io بمفتاح API لرؤية ألعابك المشتراة وتثبيتها.';

  @override
  String get itchApiKeyLabel => 'مفتاح API الخاص بـ itch.io';

  @override
  String get itchOpenApiKey => 'افتح صفحة مفاتيح API في itch.io';

  @override
  String get itchConnectButton => 'الاتصال بـ itch.io';

  @override
  String get itchConnectTitle => 'الاتصال بـ itch.io';

  @override
  String get itchConnectFailed => 'تعذر الاتصال بـ itch.io. تحقق من مفتاح API.';

  @override
  String itchConnected(String name) {
    return 'متصل بـ itch.io: $name';
  }

  @override
  String get itchNotConnected => 'غير متصل بـ itch.io';

  @override
  String get itchLogoutButton => 'قطع الاتصال';

  @override
  String get itchGamesButton => 'ألعابي على itch.io';

  @override
  String get itchGamesTitle => 'ألعابي على itch.io';

  @override
  String get itchGamesLoading => 'جارٍ تحميل ألعاب itch.io…';

  @override
  String get itchGamesEmpty => 'لم يتم العثور على ألعاب في حساب itch.io هذا.';

  @override
  String get itchGamesError =>
      'تعذر جلب قائمة ألعاب itch.io (المفتاح أو الشبكة).';

  @override
  String get itchConnectedToast => 'تم الاتصال بـ itch.io';

  @override
  String get itchMenuOption => 'لعبة itch.io';

  @override
  String get itchMenuSubtitle => 'تنزيل لعبة من حساب itch.io وتثبيتها';

  @override
  String get itchChooseUploadTitle => 'اختر ملفًا';

  @override
  String get itchNoUploads => 'لا يوجد ملف قابل للتنزيل لهذه اللعبة.';

  @override
  String get itchUploadsError => 'تعذر جلب ملفات اللعبة.';

  @override
  String itchDownloading(String name) {
    return 'جارٍ تنزيل $name…';
  }

  @override
  String itchDownloadFailed(String name) {
    return 'تعذر تنزيل $name.';
  }

  @override
  String itchExtracting(String name) {
    return 'جارٍ تثبيت $name…';
  }

  @override
  String get itchExtractFailed => 'تعذر فك الضغط.';

  @override
  String get itchMissingTool =>
      'أداة فك الضغط مفقودة (ثبّت unzip أو 7z أو bsdtar).';

  @override
  String get itchNoProgram => 'لم يتم العثور على برنامج قابل للتشغيل في الملف.';

  @override
  String itchInstalled(String name) {
    return 'تمت إضافة $name إلى المكتبة.';
  }

  @override
  String get itchNoFileUrl => 'لم يتم العثور على رابط التنزيل.';

  @override
  String get settingsSectionUbisoft => 'Ubisoft';

  @override
  String get ubisoftMenuOption => 'Ubisoft Connect';

  @override
  String get ubisoftMenuSubtitle => 'ثبّت مشغّل Ubisoft Connect أو أضفه';

  @override
  String get ubisoftInfoHint =>
      'يتم تسجيل الدخول إلى حساب Ubisoft داخل Ubisoft Connect. ينزّل Yalın مثبّت البرنامج الرسمي، ويثبّته باستخدام Wine، ثم يضيف المشغّل إلى المكتبة.';

  @override
  String get ubisoftInstalledStatus => 'Ubisoft Connect مثبّت.';

  @override
  String get ubisoftNotInstalledStatus => 'Ubisoft Connect غير مثبّت.';

  @override
  String get ubisoftInstallButton => 'تثبيت Ubisoft Connect';

  @override
  String get ubisoftAddButton => 'إضافة Ubisoft Connect إلى المكتبة';

  @override
  String get ubisoftWebsiteButton => 'الموقع الرسمي لـ Ubisoft';

  @override
  String get ubisoftDownloading => 'جارٍ تنزيل Ubisoft Connect…';

  @override
  String get ubisoftDownloadTitle => 'تنزيل Ubisoft Connect';

  @override
  String get ubisoftInstalling => 'جارٍ تثبيت Ubisoft Connect…';

  @override
  String get ubisoftInstallTitle => 'تثبيت Ubisoft Connect';

  @override
  String get ubisoftDownloadFailed => 'تعذّر تنزيل Ubisoft Connect.';

  @override
  String get ubisoftInstallFailed => 'تعذّر تثبيت Ubisoft Connect.';

  @override
  String get ubisoftAddedToLibrary => 'تمت إضافة Ubisoft Connect إلى المكتبة.';

  @override
  String get typeUbisoft => 'Ubisoft Connect';

  @override
  String get originUbisoft => 'Ubisoft';

  @override
  String get settingsSectionExtras => 'خصائص اللعب';

  @override
  String get extrasHint =>
      'فعّل فقط الخصائص التي تريد استخدامها. كلها معطّلة افتراضيًا.';

  @override
  String get featurePlaytimeTitle => 'تتبّع وقت اللعب';

  @override
  String get featurePlaytimeHint => 'يسجّل مدة كل لعبة وتاريخ آخر تشغيل لها.';

  @override
  String get featureSavesTitle => 'نسخ الحفظ';

  @override
  String get featureSavesHint => 'انسخ مجلدات الحفظ في بادئات Wine واسترجعها.';

  @override
  String get featureGamepadTitle => 'أذرع التحكم';

  @override
  String get featureGamepadHint =>
      'اختبر أزرار ذراع التحكم واختر ملفًا لكل لعبة.';

  @override
  String get featurePerformanceTitle => 'الأداء';

  @override
  String get featurePerformanceHint =>
      'يعرض خيارَي MangoHud وGameMode لكل لعبة.';

  @override
  String get featureGameUpdatesTitle => 'تحديثات الألعاب';

  @override
  String get featureGameUpdatesHint =>
      'يتحقق عند البدء من تحديثات Steam وEpic ويظهرها في المكتبة.';

  @override
  String get featureSteamAutoTitle => 'ألعاب Steam تلقائيًا';

  @override
  String get featureSteamAutoHint => 'يضيف ألعاب Steam المثبّتة إلى المكتبة.';

  @override
  String get featureEpicAutoTitle => 'ألعاب Epic تلقائيًا';

  @override
  String get featureEpicAutoHint => 'يضيف ألعاب Epic المثبّتة إلى المكتبة.';

  @override
  String get featureSyncButton => 'مزامنة الآن';

  @override
  String featureSyncDone(int count) {
    return 'أُضيف $count لعبة إلى المكتبة.';
  }

  @override
  String get gameUpdateBadge => 'يتوفر تحديث';

  @override
  String get checkGameUpdatesButton => 'التحقق من تحديثات الألعاب';

  @override
  String get gameUpdatesNone => 'لم يُعثر على تحديثات للألعاب.';

  @override
  String gameUpdatesFound(int count) {
    return '$count لعبة لديها تحديث متاح.';
  }

  @override
  String get playtimeLabel => 'وقت اللعب';

  @override
  String get playtimeNever => 'لم تُشغَّل بعد';

  @override
  String playtimeDuration(int hours, int minutes) {
    return '$hours س $minutes د';
  }

  @override
  String playtimeLastLaunch(String date) {
    return 'آخر تشغيل: $date';
  }

  @override
  String get savesButton => 'الحفظ…';

  @override
  String savesTitle(String name) {
    return 'الحفظ — $name';
  }

  @override
  String get savesIntro =>
      'اختر المجلدات المراد نسخها ثم أنشئ نسخة. الاسترجاع يعيد الملفات المحفوظة إلى مكانها.';

  @override
  String get savesNoPrefix => 'لم يُعثر على بادئة Wine لهذه اللعبة.';

  @override
  String get savesNoCandidates => 'لم يُعثر على مجلد حفظ في هذه البادئة.';

  @override
  String get savesSelectFolders => 'المجلدات المراد نسخها';

  @override
  String get savesCreateBackup => 'إنشاء نسخة';

  @override
  String get savesBackupCreated => 'تم إنشاء النسخة.';

  @override
  String get savesBackupFailed => 'تعذّر إنشاء النسخة.';

  @override
  String get savesRestore => 'استرجاع';

  @override
  String get savesRestoreConfirmTitle => 'استرجاع النسخة؟';

  @override
  String savesRestoreConfirmBody(String date) {
    return 'ستُستبدل ملفات هذه اللعبة الحالية بالنسخة المؤرخة $date.';
  }

  @override
  String get savesRestored => 'تم استرجاع النسخة.';

  @override
  String get savesRestoreFailed => 'تعذّر الاسترجاع.';

  @override
  String get savesDelete => 'حذف';

  @override
  String get savesDeleteConfirm => 'حذف هذه النسخة؟';

  @override
  String get savesNoBackups => 'لا توجد نسخ لهذه اللعبة.';

  @override
  String savesBackupLabel(String date) {
    return '$date';
  }

  @override
  String get gamepadTestButton => 'اختبار ذراع تحكم';

  @override
  String get gamepadTestTitle => 'اختبار ذراع التحكم';

  @override
  String get gamepadNoDevice =>
      'لم يُعثر على ذراع تحكم. وصّل ذراعًا وحاول مرة أخرى.';

  @override
  String get gamepadPressButton => 'اضغط الأزرار وحرّك العصي.';

  @override
  String get gamepadButtons => 'الأزرار';

  @override
  String get gamepadAxes => 'المحاور';

  @override
  String get gamepadProfileSection => 'ملف ذراع التحكم';

  @override
  String get gamepadProfileAuto => 'تلقائي';

  @override
  String get gamepadProfileXbox => 'Xbox';

  @override
  String get gamepadProfilePlaystation => 'PlayStation';

  @override
  String get gamepadProfileNintendo => 'Nintendo';

  @override
  String get gamepadProfileHint =>
      'ملف Nintendo يبدّل تسميات الأزرار A/B وX/Y.';

  @override
  String get perfMangoHud => 'إظهار الأداء (MangoHud)';

  @override
  String get perfGameMode => 'تفعيل GameMode';

  @override
  String get perfMissingTools =>
      'MangoHud أو GameMode غير مثبّت. ثبّته ليعمل الخيار.';

  @override
  String get perfHint => 'تُطبَّق هذه الخيارات عند تشغيل اللعبة.';

  @override
  String get themeNameLight => 'فاتح';

  @override
  String get bannerSizeLabel => 'حجم اللافتات';

  @override
  String get bannerSizeSmall => 'صغير';

  @override
  String get bannerSizeNormal => 'عادي';

  @override
  String get bannerSizeLarge => 'كبير';

  @override
  String get quickAccentLabel => 'لون التمييز';

  @override
  String get quickAccentHint => 'ينشئ سمة مخصّصة من السمة الحالية بهذا اللون.';

  @override
  String get globalShortcutTitle => 'اختصار لوحة مفاتيح عام';

  @override
  String get globalShortcutHint =>
      'افتح Yalın بمفتاح واحد حتى مع وجود نافذة أخرى نشطة. يُضبط تلقائيًا على GNOME وKDE وXFCE وCinnamon وMATE وLXQt.';

  @override
  String get globalShortcutEnable => 'تفعيل اختصار لوحة المفاتيح العام';

  @override
  String get globalShortcutKeyLabel => 'المفتاح';

  @override
  String get globalShortcutSaved => 'تم حفظ اختصار لوحة المفاتيح.';

  @override
  String get globalShortcutFailed =>
      'تعذّر حفظ الاختصار تلقائيًا. أضف اختصارًا إلى yalin في إعدادات سطح المكتب.';

  @override
  String get importAppsTitle => 'استيراد التطبيقات';

  @override
  String get importAppsSubtitle =>
      'استورد مجلد Yalin-Applications-… أُنشئ على حاسوب آخر.';

  @override
  String get importAppsButton => 'استيراد التطبيقات';

  @override
  String importAppsDone(int count) {
    return 'تم استيراد $count تطبيق.';
  }

  @override
  String get importAppsNone => 'لا توجد تطبيقات للاستيراد في هذا المجلد.';

  @override
  String get importAppsFailed => 'تعذّر الاستيراد: مجلد تصدير غير صالح.';

  @override
  String get importConfigTitle => 'استيراد الإعدادات';

  @override
  String get importConfigSubtitle =>
      'استورد مجلد Yalin-Config-… (الإعدادات والمكتبة).';

  @override
  String get importConfigButton => 'استيراد الإعدادات';

  @override
  String get importConfigConfirmTitle => 'استيراد الإعدادات؟';

  @override
  String get importConfigConfirmBody =>
      'ستُضاف الإعدادات والمدخلات الناقصة في المكتبة. لا تُحذف مدخلاتك الحالية.';

  @override
  String importConfigDone(int count) {
    return 'تم استيراد الإعدادات: $count مدخل.';
  }

  @override
  String get importConfigFailed => 'تعذّر استيراد الإعدادات.';

  @override
  String get featureGamepadNavTitle => 'التنقل بيد التحكم';

  @override
  String get featureGamepadNavHint =>
      'استخدم أزرار الاتجاهات أو العصا للتنقل، وA للتأكيد، وB للرجوع.';

  @override
  String get dxvkSection => 'DXVK وVKD3D';

  @override
  String get dxvkHint =>
      'يحسّن DXVK ألعاب Direct3D 9 و10 و11. ويحسّن VKD3D ألعاب Direct3D 12. يُنسخان إلى بادئة Wine لهذه اللعبة.';

  @override
  String get dxvkName => 'DXVK';

  @override
  String get vkd3dName => 'VKD3D';

  @override
  String dxvkInstalled(String version) {
    return 'المثبّت: $version';
  }

  @override
  String get dxvkNotInstalled => 'غير مثبّت';

  @override
  String get dxvkInstall => 'تثبيت';

  @override
  String get dxvkUpdate => 'تحديث';

  @override
  String get dxvkRemove => 'إزالة';

  @override
  String get dxvkWorking => 'جارٍ التثبيت…';

  @override
  String get dxvkFailed => 'فشل التثبيت. تحقق من اتصال الإنترنت وبادئة Wine.';

  @override
  String get dxvkRemoved => 'تمت إزالة DXVK وVKD3D من البادئة.';

  @override
  String get dxvkNoPrefix => 'لم يتم العثور على بادئة Wine لهذه اللعبة.';

  @override
  String get gameUpdatesInstallButton => 'تثبيت التحديثات';

  @override
  String get gameUpdatesNoneFound => 'لا توجد تحديثات معلّقة.';

  @override
  String get gameUpdatesAll => 'تحديث الكل';

  @override
  String gameUpdateDone(String name) {
    return '$name محدّث.';
  }

  @override
  String gameUpdateFailed(String name) {
    return 'فشل تحديث $name.';
  }

  @override
  String gameUpdateNotSupported(String name) {
    return 'لا يمكن تحديث $name تلقائيًا.';
  }

  @override
  String get gameUpdateSteam => 'يثبّت Steam التحديث عند التشغيل التالي.';

  @override
  String gameUpdateWorking(String name) {
    return 'جارٍ تحديث $name…';
  }

  @override
  String get settingsSectionEmulators => 'المحاكيات';

  @override
  String get emulatorsHint =>
      'يكتشف Yalın المحاكيات المثبّتة. أضف مجلد ألعاب لإنشاء عناصر في المكتبة.';

  @override
  String get emulatorsDetected => 'المحاكيات المكتشفة';

  @override
  String get emulatorsNone => 'لم يتم اكتشاف أي محاكٍ.';

  @override
  String get emulatorsAddFolder => 'إضافة مجلد ألعاب';

  @override
  String emulatorsScanDone(int count) {
    return 'تمت إضافة $count لعبة.';
  }

  @override
  String get emulatorsScanNone => 'لم يتم العثور على لعبة متوافقة.';

  @override
  String get emulatorNotInstalledTitle => 'المحاكي غير مثبّت';

  @override
  String emulatorNotInstalledBody(String ext) {
    return 'ثبّت محاكيًا لملفات .$ext باستخدام مدير حزم توزيعتك، ثم حاول مرة أخرى.';
  }

  @override
  String get originEmulator => 'محاكٍ';

  @override
  String get diagnosticsButton => 'التحقق من المتطلبات';

  @override
  String get diagnosticsTitle => 'تشخيص المتطلبات';

  @override
  String get diagnosticsHint => 'يتحقق من الأدوات المفيدة لـ Yalın والألعاب.';

  @override
  String get diagnosticsOk => 'جاهز';

  @override
  String get diagnosticsMissing => 'مفقود';

  @override
  String get diagnosticsCheckGtk => 'GTK 3';

  @override
  String get diagnosticsCheckSqlite => 'SQLite';

  @override
  String get diagnosticsCheckXdg => 'xdg-open';

  @override
  String get diagnosticsCheckTerminal => 'الطرفية';

  @override
  String get diagnosticsCheckWine => 'Wine';

  @override
  String get diagnosticsCheckVulkan => 'Vulkan';

  @override
  String get diagnosticsCheckGpu => 'بطاقة الرسومات';

  @override
  String get diagnosticsInstallHint => 'ثبّته باستخدام مدير حزم توزيعتك.';

  @override
  String get diagnosticsVulkanHint => 'Vulkan مطلوب لـ DXVK وVKD3D.';

  @override
  String get diagnosticsAllOk => 'جميع المتطلبات الأساسية متوفرة.';

  @override
  String get dxvkInvalidPrefix =>
      'بادئة Wine غير صالحة: ملف user.reg مفقود. شغّل اللعبة مرة واحدة لإنشاء البادئة.';

  @override
  String get dxvkZstdMissing =>
      'يلزم zstd لتثبيت VKD3D. ثبّته بمدير حزم توزيعتك.';

  @override
  String get uiSoundsTitle => 'أصوات الواجهة';

  @override
  String get uiSoundsHint =>
      'أصوات قصيرة ومحايدة للنقر والتنقل والمفاتيح والتأكيدات. دون أصوات ألعاب.';
}
