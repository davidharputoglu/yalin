// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get cancel => 'İptal';

  @override
  String get validate => 'Onayla';

  @override
  String get close => 'Kapat';

  @override
  String get save => 'Kaydet';

  @override
  String get install => 'Kur';

  @override
  String get later => 'Daha sonra';

  @override
  String get update => 'Güncelle';

  @override
  String get searchHint => 'Bir uygulama veya komut ara...';

  @override
  String get noResults => 'Sonuç yok';

  @override
  String get settingsTooltip => 'Ayarlar (Ctrl+,)';

  @override
  String get addAppTooltip => 'Uygulama ekle (Ctrl+O)';

  @override
  String get noCategory => 'Kategorisiz';

  @override
  String indexingError(String error) {
    return 'Dizinleme hatası: $error';
  }

  @override
  String get installedAppTitle => 'Zaten yüklü uygulama';

  @override
  String get searchPlaceholder => 'Ara...';

  @override
  String get noAppFound => 'Uygulama bulunamadı';

  @override
  String get lutrisGameTitle => 'Lutris ile oyun';

  @override
  String get lutrisSearchHint => 'Oyun adı (çevrimiçi Lutris kataloğu)...';

  @override
  String get typeToSearchLutris => 'Oyunları görmek için en az 2 harf yaz';

  @override
  String get noLutrisGameFound => 'Oyun bulunamadı';

  @override
  String get categoryLabel => 'Kategori';

  @override
  String get categoryGames => 'Oyunlar';

  @override
  String get categoryUtility => 'Yardımcı program';

  @override
  String get rawgSearching => 'Tür aranıyor (RAWG)...';

  @override
  String get rawgSuggestedGenre => 'Önerilen tür (RAWG)';

  @override
  String get rawgUnreachable => 'RAWG\'a ulaşılamıyor veya anahtar geçersiz.';

  @override
  String get checkMyKey => 'Anahtarımı kontrol et';

  @override
  String get subcategoryLabel => 'Alt kategori (isteğe bağlı)';

  @override
  String get createDesktopEntryLabel => 'Uygulama menüsüne ekle (.desktop)';

  @override
  String get createBundleLabel =>
      'Dışa aktarılabilir paket oluştur (paylaşmak için)';

  @override
  String get newYalinVersionTitle => 'Yalın\'ın yeni sürümü';

  @override
  String newYalinVersionBody(String version, String current) {
    return 'Yalın $version sürümü mevcut (sende $current var).\n\nŞimdi bir terminalde indirilip kurulsun mu?';
  }

  @override
  String get updatesAvailableTitle => 'Güncellemeler mevcut';

  @override
  String updatesAvailableBody(String list) {
    return 'Şunlar için güncelleme mevcut: $list.\n\nGüncelleme şimdi bir terminalde başlatılsın mı (parolan istenecek)?';
  }

  @override
  String get yalinUpdateOpened => 'Güncelleme için terminal açıldı.';

  @override
  String get yalinUpdateNoPackageOrTerminal =>
      'Dağıtımın için uygun paket yok veya grafik terminal bulunamadı.';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get autoCategorizationSection => 'OTOMATİK KATEGORİLENDİRME';

  @override
  String get rawgExplanation =>
      'İsteğe bağlı — Yalın\'ın, herkese açık RAWG (video oyunları) veri tabanı üzerinden kategori/tür önermesini sağlar. Ücretsiz anahtar: rawg.io/apidocs.\nYalın, RAWG\'a yalnızca bir oyun eklediğinde internetten bağlanır, asla arka planda değil.';

  @override
  String get rawgApiKeyLabel => 'RAWG API anahtarı';

  @override
  String get aboutSection => 'HAKKINDA';

  @override
  String yalinVersionLabel(String version) {
    return 'Yalın — sürüm $version';
  }

  @override
  String get aboutBody =>
      'HARPUTOGLU David Yilmaz tarafından yapay zekâ desteğiyle geliştirildi.\nGPLv3 lisansı — LICENSE dosyasına bak.\nİletişim: kasparof57@gmail.com';

  @override
  String yalinUpToDate(String version) {
    return 'Yalın güncel ($version).';
  }

  @override
  String get checkForUpdatesButton => 'Güncellemeleri denetle';

  @override
  String get addToYalinTitle => 'Yalın\'a ekle';

  @override
  String get browseFileOption => 'Dosya seç';

  @override
  String get browseFileSubtitle => '.swf, .exe, .appimage, .sh...';

  @override
  String get installedAppOption => 'Zaten yüklü uygulama';

  @override
  String get installedAppSubtitle => 'Bu sistemde algılanan uygulamalardan seç';

  @override
  String get scummvmGameOption => 'ScummVM oyunu';

  @override
  String get scummvmGameSubtitle =>
      'Klasik bir point-and-click oyununun klasörü';

  @override
  String get lutrisGameOption => 'Lutris ile oyun';

  @override
  String get lutrisGameSubtitle =>
      'Lutris topluluk kataloğu (kurulum Lutris\'e devredilir)';

  @override
  String alreadyAddedMessage(String name) {
    return '$name zaten kitaplığında.';
  }

  @override
  String addedSearchToLaunch(String name) {
    return '$name eklendi — başlatmak için ara.';
  }

  @override
  String categorizeQuestion(String name) {
    return '$name — hangi kategoride?';
  }

  @override
  String get lutrisNotInstalledTitle => 'Lutris yüklü değil';

  @override
  String get lutrisNotInstalledBody =>
      'Topluluk kataloğundan oyun kurmak için Lutris gerekli. Kurulumu Lutris\'in kendisi yapar (kendi betik motoru, Yalın tarafından yeniden yazılmadı).';

  @override
  String get classicInstallOption => 'Klasik kurulum';

  @override
  String get viaFlatpakOption => 'Flatpak ile';

  @override
  String get lutrisTerminalOpened =>
      'Terminal açıldı. Lutris kurulduktan sonra Lutris oyunu eklemeyi yeniden dene.';

  @override
  String get noTerminalFound => 'Bu sistemde grafik terminal bulunamadı.';

  @override
  String get scummvmNotInstalledTitle => 'ScummVM yüklü değil';

  @override
  String get scummvmNotInstalledBody =>
      'Bu tür oyunları başlatmak için ScummVM gerekli. Şimdi kurulsun mu (resmî Fedora depoları, her komutu göreceğin bir terminalde)?';

  @override
  String get scummvmCategorizeTitle => 'ScummVM oyunu — hangi kategoride?';

  @override
  String get scummvmTerminalOpened =>
      'Terminal açıldı. Kurulum bittikten sonra ScummVM oyununu eklemeyi yeniden dene.';

  @override
  String get windowsFilesystemBlocked =>
      'Bu dosya Windows biçimli bir diskte (NTFS/exFAT/FAT). Linux izinleri (çalıştırma, Wine önekleri) orada düzgün çalışmaz.\n\nYalın, bu dosya bu diskteyken onu yönetemez — dosyayı ext4 veya btrfs bir bölüme taşı ya da bu diski Linux dosya sistemiyle yeniden biçimlendir.';

  @override
  String get windowsFilesystemBlockedFolder =>
      'Bu klasör Windows biçimli bir diskte (NTFS/exFAT/FAT). Onu ext4 veya btrfs bir bölüme taşı.';

  @override
  String unsupportedFileType(String ext) {
    return 'Dosya türü henüz desteklenmiyor (.$ext).';
  }

  @override
  String get ruffleNotInstalledMessage =>
      'Ruffle yüklü değil (veya PATH içinde değil). https://ruffle.rs adresinden kur, sonra yeniden dene.';

  @override
  String get ruffleDownloading =>
      'Ruffle henüz yüklü değil — indiriliyor (bağlantına göre biraz sürebilir)...';

  @override
  String get ruffleInstallFailed =>
      'Ruffle otomatik olarak kurulamadı (ağ yok mu?). https://ruffle.rs adresinden elle kur, sonra yeniden dene.';

  @override
  String get swfDetected =>
      'Flash dosyası (.swf) algılandı. Kategorisini ve Ruffle ayarlarını seç.';

  @override
  String get appimageDetected =>
      'AppImage algılandı — çalıştırılabilir yapılıp başlatılsın mı?';

  @override
  String get shDetected =>
      'Betik (.sh) algılandı. Kategorisini ve nasıl başlatılacağını seç.';

  @override
  String exeDetected(String handler) {
    return 'Windows dosyası (.exe) algılandı — $handler ile açılsın mı?';
  }

  @override
  String get handlerWine => 'Wine';

  @override
  String get handlerCrossOver => 'CrossOver';

  @override
  String get handlerWineZGUI => 'WineZGUI';

  @override
  String get directLaunch => 'Doğrudan başlatma';

  @override
  String get alreadyInstalledOnSystem => 'Bu sistemde zaten yüklü';

  @override
  String get dedicatedPrefixGui => 'Özel önek + grafik arayüz';

  @override
  String get whichToolTitle => 'Hangi araçla açılsın?';

  @override
  String get wineHqNotYetAvailableTitle => 'WineHQ deposu henüz mevcut değil';

  @override
  String wineHqFallbackBody(String versions, String target) {
    return 'WineHQ\'nun tam sürümün için henüz bir deposu yok.\n\nWineHQ\'daki mevcut sürümler: $versions\n\nBunun yerine \"$target\" kullanılsın mı (çalışabilir ama garanti değil)? Aksi halde iptal et ve WineHQ seninkini yayımlayınca yeniden dene.';
  }

  @override
  String get cancelIWait => 'İptal, bekleyeceğim';

  @override
  String useAnywayButton(String target) {
    return 'Yine de $target kullan';
  }

  @override
  String get warningTitle => 'Uyarı';

  @override
  String get wineRiskBody =>
      'WineHQ kurulumu, sisteme üçüncü taraf bir depo ekler ve Fedora tarafından sağlanmayan paketler yükler. Nadiren paket çakışmalarına veya kararsızlığa yol açabilir.\n\nYalın komutları görünür bir terminalde, kendi parolanla çalıştırır — ancak bu kurulum KENDİ SORUMLULUĞUNDADIR. Ne Yalın ne de yazarı, WineHQ\'nun kendisinin yol açabileceği sorunlardan sorumlu değildir.';

  @override
  String get understoodContinue => 'Anladım, devam et';

  @override
  String get wineNotDetectedTitle => 'Wine algılanmadı';

  @override
  String get stableRecommended => 'Kararlı (önerilir)';

  @override
  String get nativePackageSubtitle => 'Dağıtımının yerel paketi';

  @override
  String get stagingOption => 'Staging';

  @override
  String get stagingSubtitle => 'WineHQ deposu, ek yamalar';

  @override
  String get develOption => 'Devel';

  @override
  String get develSubtitle => 'WineHQ deposu, geliştirme sürümü';

  @override
  String get winezguiSubtitle => 'Wine + grafik arayüz, oyun başına özel önek';

  @override
  String get wineInstallOpened =>
      'Kurulum için terminal açıldı. Bittiğinde Wine ile çalıştırmak için bu .exe dosyasını yeniden başlat.';

  @override
  String get wineNoRepoNetworkError =>
      'Mevcut sürümleri denetlemek için WineHQ sunucusuna ulaşılamadı (ağ yok mu?). Daha sonra yeniden dene.';

  @override
  String get installWineZguiTitle => 'WineZGUI\'yi kur';

  @override
  String get classicInstallRecommended => 'Klasik kurulum (önerilir)';

  @override
  String get fromGithubSources => 'GitHub kaynaklarından — Flatpak yok';

  @override
  String get flatpakVersionOption => 'Flatpak sürümü';

  @override
  String get viaFlathub =>
      'Flathub ile — diğer Flatpak uygulamalarıyla paylaşılan çalışma zamanı';

  @override
  String get bothOption => 'İkisi de';

  @override
  String get bothSubtitle => 'İki sürümü birlikte kurar';

  @override
  String get wineZguiInstallOpened =>
      'Kurulum için terminal açıldı. Bittiğinde bu .exe dosyasını yeniden başlat.';

  @override
  String get afterLaunchSection => 'BİR UYGULAMA BAŞLATILDIKTAN SONRA';

  @override
  String get afterLaunchStay => 'Açık kal';

  @override
  String get afterLaunchHide => 'Pencereyi gizle';

  @override
  String get afterLaunchQuit => 'Yalın\'dan çık';

  @override
  String get afterLaunchHint =>
      '“Gizle”, Yalın\'ı arka planda çalışır tutar: pencereyi yeniden göstermek için onu yeniden başlat (menü veya kısayol). Esc, “Gizle” modu dışında Yalın\'dan çıkar.';

  @override
  String get dosboxNotInstalledTitle => 'DOSBox yüklü değil';

  @override
  String get dosboxNotInstalledBody =>
      'MS-DOS oyunlarını başlatmak için DOSBox gerekli. Şimdi kurulsun mu (her komutu göreceğin bir terminalde)?';

  @override
  String get dosboxTerminalOpened =>
      'Terminal açıldı. DOSBox kurulduktan sonra oyunu eklemeyi yeniden dene.';

  @override
  String get dosDetected =>
      'MS-DOS oyunu algılandı — DOSBox ile başlatılsın mı?';

  @override
  String get dosSpeedTitle => 'Oyun hızı';

  @override
  String get dosSpeedAuto => 'Otomatik';

  @override
  String get dosSpeedSlow => 'Yavaş (≈ 286)';

  @override
  String get dosSpeedNormal => 'Normal (≈ 386)';

  @override
  String get dosSpeedFast => 'Hızlı (≈ 486)';

  @override
  String get dosSpeedMax => 'Maksimum';

  @override
  String get dosSpeedHint =>
      'Oyunda: Ctrl+F11 yavaşlatır, Ctrl+F12 hızlandırır.';

  @override
  String editEntryTitle(String name) {
    return '$name öğesini düzenle';
  }

  @override
  String get editEntryTooltip => 'Düzenle (F2)';

  @override
  String get bannerSection => 'GÖRSEL / BANNER';

  @override
  String get bannerNone => 'Görsel yok';

  @override
  String get bannerChange => 'Görsel seç…';

  @override
  String get bannerAuto => 'Otomatik (Steam)';

  @override
  String get bannerRemove => 'Görseli kaldır';

  @override
  String get bannerAutoNeedsKey => 'Önce Ayarlar\'a RAWG anahtarını ekle.';

  @override
  String get bannerAutoNotFound => 'Bu ad için görsel bulunamadı.';

  @override
  String get speedSection => 'HIZ (DOSBOX)';

  @override
  String get rawgCredit => 'Veriler ve görseller: RAWG';

  @override
  String get isolateDataLabel =>
      'Verileri uygulamanın klasöründe tut (ana diskte değil)';

  @override
  String get wineRunnersSection => 'WINE SÜRÜMLERİ';

  @override
  String get wineRunnersManage => 'Wine sürümlerini yönet…';

  @override
  String get wineRunnersTitle => 'Wine sürümleri';

  @override
  String get wineRunnersHint =>
      'Root yetkisi olmadan ~/.local/share/yalin/wine içine kurulan özel Wine sürümleri (her biri birkaç yüz MB). Her uygulama için hangisini kullanacağını sen seçersin.';

  @override
  String get wineRunnersInstalled => 'KURULU';

  @override
  String get wineRunnersAvailable => 'ÇEVRİMİÇİ MEVCUT';

  @override
  String get wineRunnersNoneInstalled => 'Kurulu özel sürüm yok.';

  @override
  String get wineRunnersFetching => 'Mevcut sürümler aranıyor...';

  @override
  String get wineRunnersFetchFailed =>
      'Liste alınamadı (ağ yok veya GitHub sınırına ulaşıldı). Daha sonra yeniden dene.';

  @override
  String get wineRunnersInstalledBadge => 'Kurulu';

  @override
  String wineRunnersDownloading(int percent) {
    return 'İndiriliyor… %$percent';
  }

  @override
  String get wineRunnersVerifying => 'Doğrulanıyor…';

  @override
  String get wineRunnersExtracting => 'Çıkarılıyor…';

  @override
  String wineRunnersInstallFailed(String name) {
    return '$name kurulumu başarısız oldu.';
  }

  @override
  String get wineRunnersDeleteTooltip => 'Bu sürümü sil';

  @override
  String get wineRunnersSystem => 'Sistemin Wine\'ı';

  @override
  String get wineRunnerChoiceSubtitle => 'Yalın\'ın özel sürümü';

  @override
  String get wineVersionSection => 'WINE SÜRÜMÜ';

  @override
  String get makeExecOption => 'Bir klasördeki dosyaları çalıştırılabilir yap';

  @override
  String get makeExecSubtitle =>
      'Arşivden çıkarılmış bir Linux oyununun ikili dosyaları ve betikleri';

  @override
  String get makeExecNone =>
      'Bu klasörde çalıştırılabilir yapılacak dosya yok.';

  @override
  String get makeExecConfirmTitle => 'Çalıştırılabilir yapılsın mı?';

  @override
  String makeExecConfirmBody(int count, String list) {
    return '$count dosya çalıştırılabilir yapılacak (ikili dosyalar ve betikler):\n\n$list';
  }

  @override
  String get makeExecApply => 'Çalıştırılabilir yap';

  @override
  String makeExecDone(int count) {
    return '$count dosya çalıştırılabilir yapıldı.';
  }

  @override
  String get pickFileTitle => 'Dosya seç';

  @override
  String get pickFileAccept => 'Aç';

  @override
  String get pickFolderTitle => 'Klasör seç';

  @override
  String get pickFolderAccept => 'Seç';

  @override
  String get windowMinimize => 'Küçült';

  @override
  String get windowMaximize => 'Büyüt / geri yükle';

  @override
  String launchingApp(String name) {
    return '$name başlatılıyor…';
  }

  @override
  String get settingsSectionGeneral => 'Genel';

  @override
  String get settingsSectionWindow => 'Pencere';

  @override
  String get settingsSectionLibrary => 'Kitaplık';

  @override
  String get settingsSectionWine => 'Wine';

  @override
  String get settingsSectionOnline => 'Çevrimiçi kategorilendirme';

  @override
  String get settingsSectionUpdates => 'Güncellemeler';

  @override
  String get settingsSectionAbout => 'Hakkında';

  @override
  String get languageLabel => 'Dil';

  @override
  String get languageSystem => 'Sistem dili';

  @override
  String get windowStyleLabel => 'Pencere stili';

  @override
  String get windowStyleNormal => 'Normal pencere (başlık çubuğu)';

  @override
  String get windowStyleFrameless => 'Çerçevesiz (başlatıcı stili)';

  @override
  String get windowStyleHint =>
      'Normal pencere, diğer uygulamalar gibi küçültülür, büyütülür, kapatılır ve yeniden boyutlandırılır. Çerçevesiz modda kendi düğmeleri sağ üstte görünür; kenarlarından sürükleyerek yeniden boyutlandır.';

  @override
  String get libraryManageButton => 'Kitaplığımı yönet…';

  @override
  String get libraryHint =>
      'Yeniden adlandır, kategori değiştir, başlatma komutunu düzenle veya uygulama ve oyunları sil.';

  @override
  String get openDataFolder => 'Yalın veri klasörünü aç';

  @override
  String get autoBannerToggle => 'Banner\'ları otomatik getir';

  @override
  String get rawgKeySaved => 'Anahtar kaydedildi.';

  @override
  String get checkUpdatesOnStart => 'Başlangıçta güncellemeleri denetle';

  @override
  String get libraryTitle => 'Kitaplığım';

  @override
  String get librarySearchHint => 'Ada veya kategoriye göre filtrele...';

  @override
  String get libraryEmpty => 'Kitaplığın boş. «+» ile uygulama ekle.';

  @override
  String libraryCount(int count) {
    return '$count öğe';
  }

  @override
  String get selectAll => 'Tümünü seç';

  @override
  String selectedCount(int count) {
    return '$count seçili';
  }

  @override
  String get bulkCategoryButton => 'Kategoriyi değiştir…';

  @override
  String bulkCategoryTitle(int count) {
    return '$count öğenin kategorisini değiştir';
  }

  @override
  String get deleteButton => 'Sil';

  @override
  String get deleteEntriesTitle => 'Kitaplıktan kaldırılsın mı?';

  @override
  String deleteEntriesBody(int count) {
    return '$count öğe Yalın\'dan kaldırılacak. Dosyaların kendisi silinmez.';
  }

  @override
  String deleteOneBody(String name) {
    return '$name Yalın\'dan kaldırılacak. Dosyaların kendisi silinmez.';
  }

  @override
  String get editNameLabel => 'Ad';

  @override
  String get editCommandLabel => 'Başlatma komutu';

  @override
  String get editCommandHint =>
      'Gelişmiş: yalnızca ne yaptığını biliyorsan değiştir.';

  @override
  String get openFolderButton => 'Klasörü aç';

  @override
  String get editMenuItem => 'Düzenle…';

  @override
  String get settingsSectionDos => 'DOS ve QBasic';

  @override
  String get qbasicDetected =>
      'QBasic programı (.bas) algılandı — DOSBox ile başlatılsın mı?';

  @override
  String get qbasicNeedExeTitle => 'QBASIC.EXE gerekli';

  @override
  String get qbasicNeedExeBody =>
      'Bir QBasic programını çalıştırmak için Yalın\'ın QBASIC.EXE kopyana ihtiyacı var (MS-DOS 5/6.22 ve Windows 95/98 ile gelir). Yalın\'ın veri klasörüne yalnızca bir kez kopyalanır.';

  @override
  String get qbasicPickExe => 'QBASIC.EXE seç…';

  @override
  String get qbasicBadFile => 'Bu dosya QBASIC.EXE (ya da QB.EXE) değil.';

  @override
  String qbasicShortName(String name) {
    return '«$name» adı DOS için uygun değil (uzantıdan önce en fazla 8 karakter, boşluk yok). Dosyayı yeniden adlandır (örneğin GORILLAS.BAS) ve tekrar dene.';
  }

  @override
  String get qbasicPathLabel => 'Kullanılan QBASIC.EXE';

  @override
  String get qbasicNotSet => 'Tanımlı değil';

  @override
  String get qbasicRemove => 'Kaldır';

  @override
  String get qbasicHint =>
      'QBasic, Microsoft\'un MS-DOS için eski programlama dilidir. Bir QBasic oyununu (.bas dosyası) çalıştırmak için Yalın\'ın QBASIC.EXE programına ihtiyacı var; Microsoft bunun dağıtılmasına izin vermez. Bir kopyan varsa (MS-DOS 5/6.22, Windows 95/98…) «QBASIC.EXE seç…» düğmesine tıkla: Yalın onu kendi klasörüne kopyalar ve tüm .bas oyunların için kullanır. Bir program bittiğinde QBasic düzenleyicisine döner: DOSBox penceresini kapatman yeterli. QBasic oyunları oynamıyor musun? Bu sayfayı yok sayabilirsin.';

  @override
  String get installerMenuOption => 'Windows programı kur';

  @override
  String get installerMenuSubtitle =>
      'Kurulum dosyaları .exe veya .msi (Wine ile)';

  @override
  String get installerLooksTitle => 'Kurulum programı mı?';

  @override
  String installerLooksBody(String name) {
    return '«$name» bir kurulum programına benziyor. Kurmak ister misin (Yalın daha sonra kurulan programı bulup kitaplığına ekler) yoksa olduğu gibi mi çalıştırılsın?';
  }

  @override
  String get installerRunAsIs => 'Olduğu gibi çalıştır';

  @override
  String get wineRequiredTitle => 'Wine gerekli';

  @override
  String get wineRequiredBody =>
      'Windows programlarını kurmak için Wine gerekli. Root yetkisi olmadan bir Wine sürümü indir («Wine sürümlerini yönet») veya dağıtımının paket yöneticisiyle Wine kur.';

  @override
  String get installerPrefixTitle => 'Program nereye kurulsun?';

  @override
  String get installerPrefixBody =>
      'Yalın bu program için özel bir Wine ortamı oluşturur (birkaç yüz MB). Ana diski doldurmamak için başka bir diske koyabilirsin.';

  @override
  String get installerPrefixDefault => 'Yalın\'ın varsayılan klasörü';

  @override
  String get installerPrefixChoose => 'Başka klasör seç…';

  @override
  String get installerWaitTitle => 'Kuruluyor…';

  @override
  String get installerWaitBody =>
      'Az önce açılan pencerede kurulumu tamamla. Yalın sonra kendiliğinden devam eder. (İlk başlatma biraz sürebilir: Wine ortamını hazırlıyor.)';

  @override
  String get installerStopWaiting => 'Beklemeyi bırak';

  @override
  String get installerFoundTitle => 'Kurulan programlar';

  @override
  String get installerFoundBody => 'Kitaplığına eklenecek programları seç:';

  @override
  String installerNothingFound(String path) {
    return 'Wine ortamında yeni program algılanmadı:\n$path\n\nKurulum başarılıysa .exe dosyasını «Dosya seç» ile ekle.';
  }

  @override
  String get installerAddSelected => 'Ekle';

  @override
  String installerAdded(int count) {
    return '$count program eklendi.';
  }

  @override
  String get optShellSection => 'BETİK BAŞLATMA';

  @override
  String get optTerminalShow => 'Terminal göster';

  @override
  String get optTerminalInDir => 'Terminali programın klasöründe aç';

  @override
  String get optRuffleSection => 'RUFFLE AYARLARI';

  @override
  String get optQuality => 'Görüntü kalitesi';

  @override
  String get optQualityLow => 'Düşük';

  @override
  String get optQualityMedium => 'Orta';

  @override
  String get optQualityHigh => 'Yüksek';

  @override
  String get optQualityBest => 'En iyi';

  @override
  String get optFullscreen => 'Tam ekran';

  @override
  String get optNoGui => 'Ruffle menü çubuğunu gizle';

  @override
  String get optGraphics => 'Grafik işleme';

  @override
  String get optGraphicsHint => 'Oyun açılmazsa «OpenGL» dene.';

  @override
  String get optFrameRate => 'Oyun hızı (saniyedeki kare)';

  @override
  String get optFrameRateHint =>
      'Oyunun özgün hızını korumak için boş bırak. Sayı ne kadar düşükse oyun o kadar yavaş olur.';

  @override
  String get launchFailedTitle => 'Program durdu';

  @override
  String launchFailedBody(String name, int code) {
    return '$name başladıktan hemen sonra durdu (kod $code). Şunları yazdırdı:';
  }

  @override
  String get launchNoOutput => '(program hiçbir mesaj yazdırmadı)';

  @override
  String get settingsSectionLaunch => 'Programları başlatma';

  @override
  String get shDefaultsTitle => 'Betikler (.sh)';

  @override
  String get shDefaultsHint =>
      'Bir betik eklediğinde varsayılan olarak uygulanan ayarlar. Bunları betik betik de seçebilirsin: eklerken veya sonra «Düzenle» ile.';

  @override
  String get askFileAtLaunch => 'Her başlatmada bir dosya sor';

  @override
  String get askFileAtLaunchHint =>
      'Yalın bir dosya seçmek için pencere açar, sonra programı bu dosyayı bağımsız değişken olarak başlatır.';

  @override
  String get battleNetSection => 'Battle.net (isteğe bağlı)';

  @override
  String get battleNetHint =>
      'Battle.net tarafından yüklenen bir oyunu doğrudan açmak için kodunu aşağıya ekle (ör. World of Warcraft için WoW, Diablo III için D3). Komut aynı Wine klasörünü korur.';

  @override
  String get battleNetGameLabel => 'Oyun kodu (ör. WoW, D3)';

  @override
  String get battleNetAddArg => 'Bağımsız değişkeni başlatmaya ekle';

  @override
  String get lutrisOnlineSection => 'Lutris (çevrimiçi)';

  @override
  String get lutrisOnlineSubtitle => 'Lutris ile yükle veya başlat';

  @override
  String get settingsSectionGog => 'GOG.com';

  @override
  String get gogHint =>
      'Oyunlarını görmek ve kurmak için GOG hesabını bağla. Yalın, gogdl\'yi sistem paketi olmadan kendisi indirir ve günceller.';

  @override
  String get gogLoginButton => 'GOG\'a giriş yap';

  @override
  String get gogLogoutButton => 'Çıkış yap';

  @override
  String get gogLoggedIn => 'GOG\'a giriş yapıldı';

  @override
  String get gogNotLoggedIn => 'GOG\'a giriş yapılmadı';

  @override
  String get gogLoginTitle => 'GOG girişi';

  @override
  String get gogLoginBody =>
      '1. Tarayıcın GOG giriş sayfasını açar.\n2. Giriş yaptıktan sonra sayfanın adresini (code=... içerir) veya yalnızca kodu kopyala.\n3. Aşağıya yapıştır ve onayla.';

  @override
  String get gogLoginFieldLabel => 'Kod veya dönüş adresi';

  @override
  String get gogLoginAction => 'Girişi onayla';

  @override
  String get gogLoginFailed =>
      'GOG\'a giriş yapılamadı. Kodu kontrol edip yeniden dene.';

  @override
  String get gogGamesButton => 'GOG oyunlarım';

  @override
  String get gogGamesTitle => 'GOG oyunlarım';

  @override
  String get gogGamesEmpty => 'Bu GOG hesabında oyun bulunamadı.';

  @override
  String get gogGamesLoading => 'GOG oyunların yükleniyor…';

  @override
  String get gogGamesError => 'GOG oyun listesi alınamadı (giriş veya ağ).';

  @override
  String get gogRetry => 'Yeniden dene';

  @override
  String get gogMenuOption => 'GOG.com oyunu';

  @override
  String get gogMenuSubtitle => 'GOG hesabından bir oyun indir ve kur';

  @override
  String gogInstallTitle(String name) {
    return '$name oyununu kur';
  }

  @override
  String get gogInstallBody => 'Oyunun indirilip kurulacağı yeri seç.';

  @override
  String get gogInstallDefault => 'Yalın varsayılan klasörü';

  @override
  String get gogInstallChoose => 'Başka bir klasör seç…';

  @override
  String gogDownloading(String name) {
    return '$name indiriliyor ve kuruluyor…';
  }

  @override
  String gogDownloadFailed(String name) {
    return '$name indirilemedi.';
  }

  @override
  String gogNoExe(String path) {
    return 'Oyun $path klasörüne indirildi, ancak .exe programı bulunamadı.';
  }

  @override
  String gogInstalled(String name) {
    return '$name kitaplığa eklendi.';
  }

  @override
  String get gogGogdlMissing => 'gogdl indirilemedi (ağ yok mu?).';

  @override
  String get gogSearchHint => 'Oyun ara';

  @override
  String gogVersionLabel(String version) {
    return 'gogdl $version';
  }

  @override
  String yalinUpdateReady(String version) {
    return '$version güncellemesi hazır. Yalın bir sonraki açılışta kendiliğinden güncellenecek.';
  }

  @override
  String get yalinAutoUpdateHint =>
      'Yalın arka planda kendini günceller, parola gerekmez. Yeni sürüm bir sonraki açılışta etkin olur.';

  @override
  String get offlineImportButton => 'Kurulum dosyalarım zaten var…';

  @override
  String get offlineImportTitle => 'Çevrimdışı kurulum dosyası';

  @override
  String offlineImportFound(String count) {
    return 'Kurulum dosyasının yanında $count .bin dosyası bulundu. Yalın bu klasörden Wine ile kurulumu başlatacak.';
  }

  @override
  String get offlineImportNoBin =>
      'Kurulum dosyasının yanında .bin dosyası bulunamadı. Bu normal ise devam et (örneğin bir .msi için).';

  @override
  String get offlineMenuOption => 'Çevrimdışı kurulum dosyası (GOG…)';

  @override
  String get offlineMenuSubtitle =>
      'Zaten indirilmiş .exe ve .bin dosyalarıyla kur';

  @override
  String gogPlatformTitle(String name) {
    return '$name sürümünü seç';
  }

  @override
  String get gogPlatformLinux => 'Linux yerel sürümü';

  @override
  String get gogPlatformLinuxHint =>
      'Linux için indirilir, Wine olmadan doğrudan başlatılır.';

  @override
  String get gogPlatformWindows => 'Windows sürümü (Wine)';

  @override
  String get gogPlatformWindowsHint =>
      'Windows için indirilir, Wine ile başlatılır.';

  @override
  String gogNoLinuxExe(String path) {
    return 'Oyun $path klasörüne indirildi, ancak çalıştırılabilir Linux programı bulunamadı.';
  }

  @override
  String get bannerFromFolder => 'Klasörden seç…';

  @override
  String get bannerFromFolderTitle => 'Klasörde bulunan resimler';

  @override
  String get optRunInDir => 'Uygulamanın klasöründe çalıştır';

  @override
  String get searchImagesLabel => 'Klasörde resim ara';

  @override
  String get labelFileType => 'Dosya türü';

  @override
  String get labelOrigin => 'Kaynak';

  @override
  String get typeShellScript => 'Kabuk betiği (.sh)';

  @override
  String get typeFlashSwf => 'Flash animasyonu (.swf)';

  @override
  String get typeAppImage => 'AppImage uygulaması (.AppImage)';

  @override
  String get typeWindowsExe => 'Windows programı (.exe)';

  @override
  String get typeDosProgram => 'MS-DOS programı';

  @override
  String get typeQBasic => 'QBasic programı (.bas)';

  @override
  String get typeLinuxBinary => 'Linux ikili dosyası';

  @override
  String get typeLutrisGame => 'Lutris oyunu';

  @override
  String get typeScummVmGame => 'ScummVM oyunu';

  @override
  String get typeDesktopApp => 'Linux uygulaması (.desktop)';

  @override
  String get typeUnknown => 'Dosya';

  @override
  String get originLocalFile => 'Yerel dosya';

  @override
  String get originLinux => 'Linux';

  @override
  String get originWindows => 'Windows';

  @override
  String get originWine => 'Wine';

  @override
  String get originDos => 'MS-DOS';

  @override
  String get originGogLinux => 'GOG · yerel Linux';

  @override
  String get originGogWindows => 'GOG · Windows (Wine)';

  @override
  String get originUnknown => 'Bilinmiyor';

  @override
  String get launchTooltip => 'Başlat';

  @override
  String get steamMenuOption => 'Steam oyunu';

  @override
  String get steamMenuSubtitle => 'Yüklü bir Steam oyunu ekle';

  @override
  String get steamGamesTitle => 'Yüklü Steam oyunları';

  @override
  String get steamGamesEmpty =>
      'Yüklü Steam oyunu bulunamadı. Steam\'in yüklü olduğunu kontrol et.';

  @override
  String get steamGamesLoading => 'Steam oyunları aranıyor…';

  @override
  String get typeSteamGame => 'Steam oyunu';

  @override
  String get battlenetMenuOption => 'Battle.net (Blizzard)';

  @override
  String get battlenetMenuSubtitle =>
      'Battle.net başlatıcısını yükle veya ekle';

  @override
  String get battlenetDownloadTitle => 'Battle.net kurulumu';

  @override
  String get battlenetDownloading => 'Battle.net yükleyicisi indiriliyor…';

  @override
  String get battlenetDownloadFailed => 'Battle.net indirilemedi.';

  @override
  String get battlenetInstallTitle => 'Battle.net kurulumu';

  @override
  String get battlenetInstalling =>
      'Battle.net başlatıcısı Wine ile kuruluyor…';

  @override
  String get battlenetInstallFailed =>
      'Battle.net kurulamadı (başlatıcı bulunamadı).';

  @override
  String get typeBattleNet => 'Battle.net başlatıcısı';

  @override
  String get originBattleNet => 'Blizzard · Battle.net (Wine)';

  @override
  String get gogToolDownloading => 'gogdl indiriliyor…';

  @override
  String get gogInstallFolderLabel => 'Kurulum klasörü';

  @override
  String get gogInstallDlcs => 'DLC\'leri de kur';

  @override
  String get gogInstallLanguage => 'Oyun dili';

  @override
  String get gogViewStore => 'GOG sayfasını gör (videolar, resimler)';

  @override
  String get archiveMenuOption => 'Sıkıştırılmış arşivi içe aktar';

  @override
  String get archiveMenuSubtitle =>
      'ZIP, 7Z, RAR, TAR…: oyunu veya aracı çıkar ve ekle';

  @override
  String archiveDetected(String name) {
    return 'Arşiv algılandı: $name';
  }

  @override
  String get archiveBody =>
      'Yalın arşivi bu klasöre çıkarır, sonra kitaplığa eklenecek programı arar.';

  @override
  String get archiveFolderLabel => 'Kurulum klasörü';

  @override
  String get archiveExtract => 'Çıkar';

  @override
  String archiveExtracting(String name) {
    return '$name çıkarılıyor…';
  }

  @override
  String get archiveExtractFailed => 'Arşiv çıkarılamadı.';

  @override
  String get archiveMissingTool =>
      'Bir çıkarma aracı kur (unzip, 7zip/7z veya unrar), sonra tekrar dene.';

  @override
  String archiveNoProgram(String folder) {
    return 'Arşiv $folder klasörüne çıkarıldı, ancak başlatılacak bir program bulunamadı.';
  }

  @override
  String get archiveChooseTitle => 'Eklenecek programı seç';

  @override
  String get binaryDetected => 'Linux ikilisi algılandı';

  @override
  String get settingsSectionExport => 'Dışa ve içe aktar';

  @override
  String get exportHint =>
      'Uygulamalarını ve Yalın yapılandırmasını Linux dosya sistemiyle (ext4, ext3, btrfs, xfs…) biçimlendirilmiş harici bir diske aktar. NTFS, exFAT ve FAT diskler kabul edilmez.';

  @override
  String get exportAppsTitle =>
      'Uygulamaları dışa aktar (oyunlar ve yardımcı programlar)';

  @override
  String get exportAppsSubtitle =>
      'Uygulama dosyalarını, kitaplığı ve kapak görsellerini harici bir Linux diskine kopyalar.';

  @override
  String get exportAppsButton => 'Uygulamaları dışa aktar…';

  @override
  String get exportConfigTitle => 'Yalın yapılandırmasını dışa aktar';

  @override
  String get exportConfigSubtitle =>
      'Ayarları, kitaplığı, kapak görsellerini, betikleri ve GOG oturumunu kopyalar.';

  @override
  String get exportConfigButton => 'Yapılandırmayı dışa aktar…';

  @override
  String get exportConfigNote =>
      'Oyunlar ve araçlar (Wine, Ruffle, GOG) yapılandırmaya dahil değildir: bunları «Uygulamaları dışa aktar» ile dışa aktar.';

  @override
  String get exportLinuxOnlyTitle => 'Linux diski gerekli';

  @override
  String get exportLinuxOnlyBody =>
      'Seçilen klasör bir Linux diskinde değil (ext4, ext3, btrfs, xfs…).\n\nLinux dosya sistemiyle biçimlendirilmiş harici bir diskte bir klasör seç. NTFS, exFAT ve FAT diskler kabul edilmez.';

  @override
  String get exportEmptyLibrary =>
      'Kitaplığın boş: dışa aktarılacak uygulama yok.';

  @override
  String exportAppsProgress(String name) {
    return '$name dışa aktarılıyor…';
  }

  @override
  String exportAppsDone(int count, String folder) {
    return '$count uygulama $folder klasörüne dışa aktarıldı.';
  }

  @override
  String exportAppsDoneMissing(int count, String folder, int missing) {
    return '$count uygulama $folder klasörüne dışa aktarıldı.\n$missing uygulamanın dosyası yok (sistem uygulaması veya dosya bulunamadı): yalnızca kaydı dışa aktarıldı.';
  }

  @override
  String get exportConfigProgress => 'Yapılandırma dışa aktarılıyor…';

  @override
  String exportConfigDone(String folder) {
    return 'Yapılandırma $folder klasörüne dışa aktarıldı.';
  }

  @override
  String exportFailed(String error) {
    return 'Dışa aktarma başarısız: $error';
  }

  @override
  String get settingsSectionAppearance => 'Görünüm';

  @override
  String get appearanceHint =>
      'Yalın\'ın görünümünü kişiselleştir. Seçilen tema kaydedilir ve sonraki açılışta yeniden uygulanır.';

  @override
  String get themeSectionPresets => 'YERLEŞİK TEMALAR';

  @override
  String get themeSectionCustom => 'TEMALARIM';

  @override
  String get themeCustomEmpty =>
      'Henüz özel tema yok. Kendi renklerinle bir tane oluştur.';

  @override
  String get themeCreateButton => 'Özel tema oluştur…';

  @override
  String get themeEditButton => 'Düzenle';

  @override
  String get themeDeleteButton => 'Sil';

  @override
  String get themeEditorTitleNew => 'Yeni özel tema';

  @override
  String get themeEditorTitleEdit => 'Temayı düzenle';

  @override
  String get themeNameLabel => 'Tema adı';

  @override
  String get themeNameRequired => 'Temaya bir ad ver.';

  @override
  String get themeColorBackground => 'Arka plan';

  @override
  String get themeColorContainer => 'Paneller';

  @override
  String get themeColorAccent => 'Vurgu rengi';

  @override
  String get themeColorText => 'Metin';

  @override
  String get themePreview => 'Önizleme';

  @override
  String get themeHue => 'Ton';

  @override
  String get themeSaturation => 'Doygunluk';

  @override
  String get themeBrightness => 'Parlaklık';

  @override
  String get themeHexLabel => 'Renk kodu (#RRGGBB)';

  @override
  String themeSaved(String name) {
    return '«$name» teması kaydedildi.';
  }

  @override
  String get themeDeleted => 'Tema silindi.';

  @override
  String get themeDeleteConfirmTitle => 'Bu tema silinsin mi?';

  @override
  String themeDeleteConfirmBody(String name) {
    return '«$name» teması özel temalarından kaldırılacak.';
  }

  @override
  String get clearSearch => 'Aramayı temizle';

  @override
  String get themeNameTurquoise => 'Turkuaz';

  @override
  String get themeNameAquamarine => 'Akuamarin';

  @override
  String get themeNameBlack => 'Siyah';

  @override
  String get themeNameDark => 'Koyu';

  @override
  String get themeNameOcean => 'Okyanus';

  @override
  String get themeNameEmerald => 'Zümrüt';

  @override
  String get themeNameAmethyst => 'Ametist';

  @override
  String get themeNameAmber => 'Kehribar';

  @override
  String get themeNameRuby => 'Yakut';

  @override
  String get themeNameRose => 'Pembe';

  @override
  String get retry => 'Tekrar dene';

  @override
  String get settingsSectionSteam => 'Steam';

  @override
  String get settingsSectionEpic => 'Epic Games';

  @override
  String get settingsSectionEa => 'EA';

  @override
  String get typeEpicGame => 'Epic Games oyunu';

  @override
  String get typeEaApp => 'EA App';

  @override
  String get originEpic => 'Epic Games';

  @override
  String get originEa => 'EA';

  @override
  String get steamAccountMenuOption => 'Steam hesabımdaki oyunlar';

  @override
  String get steamAccountMenuSubtitle =>
      'Steam hesabındaki oyunları gör ve ekle';

  @override
  String get steamAccountHint =>
      'Hesabındaki oyunları yüklemek için Steam API anahtarını ve Steam kimliğini (SteamID64, profil bağlantısı veya özel ad) gir.';

  @override
  String get steamApiKeyLabel => 'Steam API anahtarı';

  @override
  String get steamIdLabel => 'Steam kimliği (SteamID64 veya profil bağlantısı)';

  @override
  String get steamOpenApiKey => 'Steam API anahtarı al';

  @override
  String get steamProfilePublicHint =>
      'Yalın\'ın oyun listeni okuyabilmesi için Steam profilin herkese açık olmalı (Gizlilik → Oyun ayrıntıları: Herkese açık).';

  @override
  String get steamConnectButton => 'Steam hesabını bağla';

  @override
  String get steamDisconnectButton => 'Bağlantıyı kes';

  @override
  String steamAccountConnected(String name) {
    return 'Steam hesabı bağlı: $name';
  }

  @override
  String get steamConnectedToast => 'Steam hesabı bağlandı.';

  @override
  String get steamNotConnected => 'Bağlı Steam hesabı yok.';

  @override
  String get steamAccountConnectFailed =>
      'Steam\'e bağlanılamadı. API anahtarını ve kimliği kontrol et.';

  @override
  String get steamAccountEmptyFields =>
      'API anahtarını ve Steam kimliğini gir.';

  @override
  String get steamAccountPrivate =>
      'Oyun listesi gizli: Steam profilini herkese açık yap (Oyun ayrıntıları: Herkese açık).';

  @override
  String get steamAccountGamesTitle => 'Steam hesabımdaki oyunlar';

  @override
  String get steamAccountGamesEmpty => 'Bu Steam hesabında oyun bulunamadı.';

  @override
  String get steamGamesSearchHint => 'Oyun ara';

  @override
  String steamInstallOpened(String name) {
    return '\"$name\" kurulumu Steam\'de açıldı.';
  }

  @override
  String get steamMenuInAddHint =>
      'Bu hesapları kütüphanedeki + menüsünde de bulabilirsin.';

  @override
  String get epicMenuOption => 'Epic Games hesabı';

  @override
  String get epicMenuSubtitle => 'Epic Games hesabına bağlan ve oyun kur';

  @override
  String get epicAccountHint =>
      'Epic Games hesabını Legendary (açık kaynak araç) ile bağla. Yalın, Legendary\'yi otomatik indirir ve oyunları Wine ile kurar.';

  @override
  String epicConnected(String name) {
    return 'Epic hesabı bağlı: $name';
  }

  @override
  String get epicConnectedToast => 'Epic Games hesabı bağlandı.';

  @override
  String get epicNotConnected => 'Bağlı Epic Games hesabı yok.';

  @override
  String get epicLoginTitle => 'Epic Games hesabı';

  @override
  String get epicLoginBody =>
      'Epic giriş sayfasını aç, giriş yap, ardından gösterilen \"authorizationCode\" değerini kopyalayıp buraya yapıştır (tam JSON da kabul edilir).';

  @override
  String get epicLoginOpenPage => 'Epic giriş sayfasını aç';

  @override
  String get epicLoginFieldLabel => 'Epic yetkilendirme kodu';

  @override
  String get epicLoginAction => 'Bağlan';

  @override
  String get epicLoginFailed =>
      'Epic\'e bağlanılamadı. Yapıştırılan kodu kontrol et.';

  @override
  String get epicLogout => 'Bağlantıyı kes';

  @override
  String get epicPreparing => 'Legendary hazırlanıyor…';

  @override
  String get epicLegendaryDownloading => 'Legendary (Epic Games) indiriliyor…';

  @override
  String get epicLegendaryFailed => 'Epic Games için Legendary indirilemedi.';

  @override
  String get epicLoggingIn => 'Epic hesabına giriş yapılıyor…';

  @override
  String get epicGamesTitle => 'Epic hesabımdaki oyunlar';

  @override
  String get epicGamesLoading => 'Epic oyunları yükleniyor…';

  @override
  String get epicGamesLoadFailed =>
      'Epic oyunları yüklenemedi. Bağlantını kontrol et.';

  @override
  String get epicGamesEmpty => 'Bu Epic hesabında oyun bulunamadı.';

  @override
  String get epicInstalled => 'Kurulu';

  @override
  String get epicNotInstalled => 'Kurulu değil';

  @override
  String epicDownloading(String name) {
    return '$name indiriliyor…';
  }

  @override
  String epicInstallTitle(String name) {
    return '$name kuruluyor';
  }

  @override
  String get epicInstallFailed => 'Epic oyunu kurulamadı.';

  @override
  String epicInstalledMessage(String name) {
    return 'Epic oyunu kuruldu: $name';
  }

  @override
  String get epicGamesButton => 'Epic oyunlarımı gör';

  @override
  String get eaMenuOption => 'EA App (EA)';

  @override
  String get eaMenuSubtitle => 'EA App başlatıcısını kur veya ekle';

  @override
  String get eaInfoHint =>
      'EA hesabına giriş EA App içinde yapılır. Yalın resmi kurulum dosyasını indirir, Wine ile kurar ve başlatıcıyı kütüphaneye ekler.';

  @override
  String get eaInstalledStatus => 'EA App kurulu.';

  @override
  String get eaNotInstalledStatus => 'EA App kurulu değil.';

  @override
  String get eaInstallButton => 'EA App kur';

  @override
  String get eaAddButton => 'EA App\'i kütüphaneye ekle';

  @override
  String get eaWebsiteButton => 'Resmi EA sitesi';

  @override
  String get eaDownloadTitle => 'EA App indiriliyor';

  @override
  String get eaDownloading => 'EA App kurulum dosyası indiriliyor…';

  @override
  String get eaDownloadFailed => 'EA App indirilemedi.';

  @override
  String get eaInstallTitle => 'EA App kuruluyor';

  @override
  String get eaInstalling => 'EA App Wine ile kuruluyor…';

  @override
  String get eaInstallFailed => 'EA App kurulamadı.';

  @override
  String get eaAddedToLibrary => 'EA App kütüphaneye eklendi.';

  @override
  String get deleteForeverButton => 'Kalıcı olarak sil';

  @override
  String get deleteForeverTitle => 'Kalıcı olarak silinsin mi?';

  @override
  String deleteForeverBody(String name) {
    return '«$name» ve dosyaları diskten silinecek. Bu işlem geri alınamaz.';
  }

  @override
  String deleteForeverBodyCount(int count) {
    return '$count öğe ve dosyaları diskten silinecek. Bu işlem geri alınamaz.';
  }

  @override
  String get deleteForeverTargetsLabel => 'Silinecekler:';

  @override
  String get deleteForeverKindGame => 'Oyun / uygulama klasörü';

  @override
  String get deleteForeverKindPrefix => 'Wine öneki';

  @override
  String get deleteForeverKindData => 'Veri klasörü';

  @override
  String get deleteForeverKindFile => 'Dosya';

  @override
  String get deleteForeverNoTargets =>
      'Oyun klasörü veya Wine öneki bulunamadı: yalnızca kitaplık girdisi ve başlık görseli silinecek.';

  @override
  String get deleteForeverFailedTitle => 'Silme tamamlanmadı';

  @override
  String deleteForeverFailedBody(String paths) {
    return 'Silinemedi:\n$paths\nGirdi kitaplıkta korunuyor.';
  }

  @override
  String get deleteForeverKindLauncher => '.desktop kısayolu';

  @override
  String get deleteForeverCheckTitle => 'Silme sonrası kontrol';

  @override
  String get deleteForeverCheckBody =>
      'Girdiyle bağlantılı şu dosyalar veya önekler hâlâ mevcut:';

  @override
  String get deleteForeverCheckHint =>
      'Otomatik olarak silinmediler (paylaşılan klasör, kişisel klasörün dışında veya Yalın tarafından yönetilmeyen öğe). Artık ihtiyacın yoksa bunları elle silebilirsin.';

  @override
  String get deleteForeverCleanButton => 'Kalanları sil';

  @override
  String get deleteForeverCleanTitle => 'Kalanlar silinsin mi?';

  @override
  String deleteForeverCleanBody(int count) {
    return '$count kalan öğe kalıcı olarak silinecek. Bu işlem geri alınamaz.';
  }

  @override
  String get deleteForeverCleanDone => 'Silinen kalanlar temizlendi.';

  @override
  String get deleteForeverCheckSafeHint =>
      'Yalnızca risksiz olarak silinebilen kalanlar aşağıdaki düğmeyle silinebilir; diğerlerini artık ihtiyacın yoksa elle sil.';

  @override
  String get lutrisChooseVersionTitle => 'Bir sürüm seç';

  @override
  String get lutrisNoVersionFound => 'Sürüm bulunamadı';

  @override
  String get lutrisUseDefaultVersion => 'Varsayılan sürümü kullan';

  @override
  String get settingsSectionItch => 'itch.io';

  @override
  String get itchHint =>
      'Satın aldığın oyunları görmek ve kurmak için itch.io hesabını API anahtarıyla bağla.';

  @override
  String get itchApiKeyLabel => 'itch.io API anahtarı';

  @override
  String get itchOpenApiKey => 'itch.io API anahtarları sayfasını aç';

  @override
  String get itchConnectButton => 'itch.io\'ya bağlan';

  @override
  String get itchConnectTitle => 'itch.io bağlantısı';

  @override
  String get itchConnectFailed =>
      'itch.io bağlantısı başarısız. API anahtarını kontrol et.';

  @override
  String itchConnected(String name) {
    return 'itch.io\'ya bağlı: $name';
  }

  @override
  String get itchNotConnected => 'itch.io\'ya bağlı değil';

  @override
  String get itchLogoutButton => 'Bağlantıyı kes';

  @override
  String get itchGamesButton => 'itch.io oyunlarım';

  @override
  String get itchGamesTitle => 'itch.io oyunlarım';

  @override
  String get itchGamesLoading => 'itch.io oyunların yükleniyor…';

  @override
  String get itchGamesEmpty => 'Bu itch.io hesabında oyun bulunamadı.';

  @override
  String get itchGamesError =>
      'itch.io oyun listesi alınamadı (anahtar veya ağ).';

  @override
  String get itchConnectedToast => 'itch.io\'ya bağlandı';

  @override
  String get itchMenuOption => 'itch.io oyunu';

  @override
  String get itchMenuSubtitle => 'itch.io hesabından bir oyun indir ve kur';

  @override
  String get itchChooseUploadTitle => 'Bir dosya seç';

  @override
  String get itchNoUploads => 'Bu oyun için indirilebilir dosya yok.';

  @override
  String get itchUploadsError => 'Oyun dosyaları alınamadı.';

  @override
  String itchDownloading(String name) {
    return '$name indiriliyor…';
  }

  @override
  String itchDownloadFailed(String name) {
    return '$name indirilemedi.';
  }

  @override
  String itchExtracting(String name) {
    return '$name kuruluyor…';
  }

  @override
  String get itchExtractFailed => 'Çıkarma başarısız.';

  @override
  String get itchMissingTool =>
      'Çıkarma aracı eksik (unzip, 7z veya bsdtar kur).';

  @override
  String get itchNoProgram => 'Dosyada çalıştırılabilir program bulunamadı.';

  @override
  String itchInstalled(String name) {
    return '$name kitaplığa eklendi.';
  }

  @override
  String get itchNoFileUrl => 'İndirme bağlantısı bulunamadı.';

  @override
  String get settingsSectionUbisoft => 'Ubisoft';

  @override
  String get ubisoftMenuOption => 'Ubisoft Connect';

  @override
  String get ubisoftMenuSubtitle =>
      'Ubisoft Connect başlatıcısını kur veya ekle';

  @override
  String get ubisoftInfoHint =>
      'Ubisoft hesabına giriş Ubisoft Connect içinde yapılır. Yalın resmî kurulum dosyasını indirir, Wine ile kurar ve başlatıcıyı kitaplığa ekler.';

  @override
  String get ubisoftInstalledStatus => 'Ubisoft Connect kurulu.';

  @override
  String get ubisoftNotInstalledStatus => 'Ubisoft Connect kurulu değil.';

  @override
  String get ubisoftInstallButton => 'Ubisoft Connect kur';

  @override
  String get ubisoftAddButton => 'Ubisoft Connect\'i kitaplığa ekle';

  @override
  String get ubisoftWebsiteButton => 'Ubisoft resmî sitesi';

  @override
  String get ubisoftDownloading => 'Ubisoft Connect indiriliyor…';

  @override
  String get ubisoftDownloadTitle => 'Ubisoft Connect indiriliyor';

  @override
  String get ubisoftInstalling => 'Ubisoft Connect kuruluyor…';

  @override
  String get ubisoftInstallTitle => 'Ubisoft Connect kuruluyor';

  @override
  String get ubisoftDownloadFailed => 'Ubisoft Connect indirilemedi.';

  @override
  String get ubisoftInstallFailed => 'Ubisoft Connect kurulamadı.';

  @override
  String get ubisoftAddedToLibrary => 'Ubisoft Connect kitaplığa eklendi.';

  @override
  String get typeUbisoft => 'Ubisoft Connect';

  @override
  String get originUbisoft => 'Ubisoft';

  @override
  String get settingsSectionExtras => 'Oyun özellikleri';

  @override
  String get extrasHint =>
      'Yalnızca kullanmak istediğin özellikleri aç. Varsayılan olarak kapalıdır.';

  @override
  String get featurePlaytimeTitle => 'Oyun süresi takibi';

  @override
  String get featurePlaytimeHint =>
      'Her oyunun süresini ve son başlatılma tarihini kaydeder.';

  @override
  String get featureSavesTitle => 'Kayıt yedekleri';

  @override
  String get featureSavesHint =>
      'Wine öneklerindeki kayıt klasörlerini yedekler ve geri yükler.';

  @override
  String get featureGamepadTitle => 'Oyun kolları';

  @override
  String get featureGamepadHint =>
      'Oyun kolu düğmelerini test et ve her oyun için profil seç.';

  @override
  String get featurePerformanceTitle => 'Performans';

  @override
  String get featurePerformanceHint =>
      'Her oyun için MangoHud ve GameMode seçeneklerini gösterir.';

  @override
  String get featureGameUpdatesTitle => 'Oyun güncellemeleri';

  @override
  String get featureGameUpdatesHint =>
      'Açılışta Steam ve Epic güncellemelerini denetler ve kitaplıkta gösterir.';

  @override
  String get featureSteamAutoTitle => 'Otomatik Steam oyunları';

  @override
  String get featureSteamAutoHint => 'Kurulu Steam oyunlarını kitaplığa ekler.';

  @override
  String get featureEpicAutoTitle => 'Otomatik Epic oyunları';

  @override
  String get featureEpicAutoHint => 'Kurulu Epic oyunlarını kitaplığa ekler.';

  @override
  String get featureSyncButton => 'Şimdi eşitle';

  @override
  String featureSyncDone(int count) {
    return '$count oyun kitaplığa eklendi.';
  }

  @override
  String get gameUpdateBadge => 'Güncelleme var';

  @override
  String get checkGameUpdatesButton => 'Oyun güncellemelerini denetle';

  @override
  String get gameUpdatesNone => 'Oyun güncellemesi bulunamadı.';

  @override
  String gameUpdatesFound(int count) {
    return '$count oyun için güncelleme var.';
  }

  @override
  String get playtimeLabel => 'Oyun süresi';

  @override
  String get playtimeNever => 'Hiç başlatılmadı';

  @override
  String playtimeDuration(int hours, int minutes) {
    return '$hours sa $minutes dk';
  }

  @override
  String playtimeLastLaunch(String date) {
    return 'Son başlatma: $date';
  }

  @override
  String get savesButton => 'Kayıtlar…';

  @override
  String savesTitle(String name) {
    return 'Kayıtlar — $name';
  }

  @override
  String get savesIntro =>
      'Yedeklenecek klasörleri seç ve yedek oluştur. Geri yükle, kayıtlı dosyaları yerine koyar.';

  @override
  String get savesNoPrefix => 'Bu oyun için Wine öneki bulunamadı.';

  @override
  String get savesNoCandidates => 'Bu önekte kayıt klasörü bulunamadı.';

  @override
  String get savesSelectFolders => 'Yedeklenecek klasörler';

  @override
  String get savesCreateBackup => 'Yedek oluştur';

  @override
  String get savesBackupCreated => 'Yedek oluşturuldu.';

  @override
  String get savesBackupFailed => 'Yedekleme başarısız.';

  @override
  String get savesRestore => 'Geri yükle';

  @override
  String get savesRestoreConfirmTitle => 'Yedek geri yüklensin mi?';

  @override
  String savesRestoreConfirmBody(String date) {
    return 'Bu oyunun mevcut dosyaları $date tarihli yedekle değiştirilecek.';
  }

  @override
  String get savesRestored => 'Yedek geri yüklendi.';

  @override
  String get savesRestoreFailed => 'Geri yükleme başarısız.';

  @override
  String get savesDelete => 'Sil';

  @override
  String get savesDeleteConfirm => 'Bu yedek silinsin mi?';

  @override
  String get savesNoBackups => 'Bu oyun için yedek yok.';

  @override
  String savesBackupLabel(String date) {
    return '$date';
  }

  @override
  String get gamepadTestButton => 'Oyun kolu test et';

  @override
  String get gamepadTestTitle => 'Oyun kolu testi';

  @override
  String get gamepadNoDevice =>
      'Oyun kolu bulunamadı. Bir oyun kolu tak ve tekrar dene.';

  @override
  String get gamepadPressButton => 'Düğmelere bas ve çubukları oynat.';

  @override
  String get gamepadButtons => 'Düğmeler';

  @override
  String get gamepadAxes => 'Eksenler';

  @override
  String get gamepadProfileSection => 'Oyun kolu profili';

  @override
  String get gamepadProfileAuto => 'Otomatik';

  @override
  String get gamepadProfileXbox => 'Xbox';

  @override
  String get gamepadProfilePlaystation => 'PlayStation';

  @override
  String get gamepadProfileNintendo => 'Nintendo';

  @override
  String get gamepadProfileHint =>
      'Nintendo profili A/B ve X/Y düğme adlarını değiştirir.';

  @override
  String get perfMangoHud => 'Performansı göster (MangoHud)';

  @override
  String get perfGameMode => 'GameMode etkinleştir';

  @override
  String get perfMissingTools =>
      'MangoHud veya GameMode kurulu değil. Seçeneğin işe yaraması için kur.';

  @override
  String get perfHint => 'Bu seçenekler oyun başlatılırken uygulanır.';

  @override
  String get themeNameLight => 'Açık';

  @override
  String get bannerSizeLabel => 'Afiş boyutu';

  @override
  String get bannerSizeSmall => 'Küçük';

  @override
  String get bannerSizeNormal => 'Normal';

  @override
  String get bannerSizeLarge => 'Büyük';

  @override
  String get quickAccentLabel => 'Vurgu rengi';

  @override
  String get quickAccentHint =>
      'Geçerli temadan bu vurgu rengiyle özel bir tema oluşturur.';

  @override
  String get globalShortcutTitle => 'Genel klavye kısayolu';

  @override
  String get globalShortcutHint =>
      'Başka bir pencere açıkken bile Yalın\'ı bir tuşla aç. GNOME, KDE, XFCE, Cinnamon, MATE ve LXQt üzerinde otomatik ayarlanır.';

  @override
  String get globalShortcutEnable => 'Genel klavye kısayolunu etkinleştir';

  @override
  String get globalShortcutKeyLabel => 'Tuş';

  @override
  String get globalShortcutSaved => 'Klavye kısayolu kaydedildi.';

  @override
  String get globalShortcutFailed =>
      'Kısayol otomatik kaydedilemedi. Masaüstü ayarlarından yalin için bir kısayol ekle.';

  @override
  String get importAppsTitle => 'Uygulama içe aktar';

  @override
  String get importAppsSubtitle =>
      'Başka bir PC\'de oluşturulmuş Yalin-Applications-… klasörünü içe aktar.';

  @override
  String get importAppsButton => 'Uygulama içe aktar';

  @override
  String importAppsDone(int count) {
    return '$count uygulama içe aktarıldı.';
  }

  @override
  String get importAppsNone => 'Bu klasörde içe aktarılacak uygulama yok.';

  @override
  String get importAppsFailed =>
      'İçe aktarma başarısız: geçersiz dışa aktarma klasörü.';

  @override
  String get importConfigTitle => 'Yapılandırma içe aktar';

  @override
  String get importConfigSubtitle =>
      'Yalin-Config-… klasörünü içe aktar (ayarlar, kitaplık).';

  @override
  String get importConfigButton => 'Yapılandırma içe aktar';

  @override
  String get importConfigConfirmTitle => 'Yapılandırma içe aktarılsın mı?';

  @override
  String get importConfigConfirmBody =>
      'Ayarlar ve kitaplıkta eksik olan girişler eklenecek. Mevcut girişlerin silinmez.';

  @override
  String importConfigDone(int count) {
    return 'Yapılandırma içe aktarıldı: $count giriş.';
  }

  @override
  String get importConfigFailed => 'Yapılandırma içe aktarılamadı.';

  @override
  String get featureGamepadNavTitle => 'Gamepad ile gezinme';

  @override
  String get featureGamepadNavHint =>
      'Hareket etmek için yön tuşlarını veya çubuğu, onaylamak için A, geri dönmek için B kullan.';

  @override
  String get dxvkSection => 'DXVK ve VKD3D';

  @override
  String get dxvkHint =>
      'DXVK Direct3D 9, 10 ve 11 oyunlarını iyileştirir. VKD3D Direct3D 12 oyunlarını iyileştirir. Bu oyunun Wine önekine kopyalanır.';

  @override
  String get dxvkName => 'DXVK';

  @override
  String get vkd3dName => 'VKD3D';

  @override
  String dxvkInstalled(String version) {
    return 'Kurulu: $version';
  }

  @override
  String get dxvkNotInstalled => 'Kurulu değil';

  @override
  String get dxvkInstall => 'Kur';

  @override
  String get dxvkUpdate => 'Güncelle';

  @override
  String get dxvkRemove => 'Kaldır';

  @override
  String get dxvkWorking => 'Kuruluyor…';

  @override
  String get dxvkFailed =>
      'Kurulum başarısız. İnternet bağlantısını ve Wine önekini denetle.';

  @override
  String get dxvkRemoved => 'DXVK ve VKD3D önekten kaldırıldı.';

  @override
  String get dxvkNoPrefix => 'Bu oyun için Wine öneki bulunamadı.';

  @override
  String get gameUpdatesInstallButton => 'Güncellemeleri kur';

  @override
  String get gameUpdatesNoneFound => 'Bekleyen güncelleme yok.';

  @override
  String get gameUpdatesAll => 'Tümünü güncelle';

  @override
  String gameUpdateDone(String name) {
    return '$name güncel.';
  }

  @override
  String gameUpdateFailed(String name) {
    return '$name güncellenemedi.';
  }

  @override
  String gameUpdateNotSupported(String name) {
    return '$name otomatik güncellenemiyor.';
  }

  @override
  String get gameUpdateSteam => 'Steam güncellemeyi sonraki başlatmada kurar.';

  @override
  String gameUpdateWorking(String name) {
    return '$name güncelleniyor…';
  }

  @override
  String get settingsSectionEmulators => 'Emülatörler';

  @override
  String get emulatorsHint =>
      'Yalın kurulu emülatörleri algılar. Kitaplık girdileri oluşturmak için bir oyun klasörü ekle.';

  @override
  String get emulatorsDetected => 'Algılanan emülatörler';

  @override
  String get emulatorsNone => 'Emülatör algılanmadı.';

  @override
  String get emulatorsAddFolder => 'Oyun klasörü ekle';

  @override
  String emulatorsScanDone(int count) {
    return '$count oyun eklendi.';
  }

  @override
  String get emulatorsScanNone => 'Uyumlu oyun bulunamadı.';

  @override
  String get emulatorNotInstalledTitle => 'Emülatör kurulu değil';

  @override
  String emulatorNotInstalledBody(String ext) {
    return '.$ext dosyaları için dağıtımının paket yöneticisiyle bir emülatör kur, sonra yeniden dene.';
  }

  @override
  String get originEmulator => 'Emülatör';

  @override
  String get diagnosticsButton => 'Önkoşulları denetle';

  @override
  String get diagnosticsTitle => 'Önkoşul tanılaması';

  @override
  String get diagnosticsHint =>
      'Yalın ve oyunlar için gerekli araçları denetler.';

  @override
  String get diagnosticsOk => 'Hazır';

  @override
  String get diagnosticsMissing => 'Eksik';

  @override
  String get diagnosticsCheckGtk => 'GTK 3';

  @override
  String get diagnosticsCheckSqlite => 'SQLite';

  @override
  String get diagnosticsCheckXdg => 'xdg-open';

  @override
  String get diagnosticsCheckTerminal => 'Uçbirim';

  @override
  String get diagnosticsCheckWine => 'Wine';

  @override
  String get diagnosticsCheckVulkan => 'Vulkan';

  @override
  String get diagnosticsCheckGpu => 'Ekran kartı';

  @override
  String get diagnosticsInstallHint => 'Dağıtımının paket yöneticisiyle kur.';

  @override
  String get diagnosticsVulkanHint => 'DXVK ve VKD3D için Vulkan gerekir.';

  @override
  String get diagnosticsAllOk => 'Tüm ana önkoşullar mevcut.';

  @override
  String get dxvkInvalidPrefix =>
      'Geçersiz Wine öneki: user.reg yok. Öneki oluşturmak için oyunu bir kez başlat.';

  @override
  String get dxvkZstdMissing =>
      'VKD3D kurmak için zstd gerekli. Dağıtımının paket yöneticisiyle kur.';

  @override
  String get uiSoundsTitle => 'Arayüz sesleri';

  @override
  String get uiSoundsHint =>
      'Tıklamalar, gezinme, anahtarlar ve onaylar için kısa, nötr sesler. Oyun sesi yok.';
}
