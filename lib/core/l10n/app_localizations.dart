import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_bn.dart';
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
    Locale('bn'),
    Locale('en'),
  ];

  /// No description provided for @shareLoanPack.
  ///
  /// In en, this message translates to:
  /// **'Export intake pack'**
  String get shareLoanPack;

  /// No description provided for @addNidOwner.
  ///
  /// In en, this message translates to:
  /// **'Add another owner’s NID'**
  String get addNidOwner;

  /// No description provided for @loanPackNote.
  ///
  /// In en, this message translates to:
  /// **'Includes the PDF, page images and extracted details. Share only with the intended recipient. Original images keep their full size and have no watermark.'**
  String get loanPackNote;

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Rosid'**
  String get appName;

  /// No description provided for @appWordmarkBn.
  ///
  /// In en, this message translates to:
  /// **'রসিদ'**
  String get appWordmarkBn;

  /// No description provided for @offlineTagline.
  ///
  /// In en, this message translates to:
  /// **'Private scanning, entirely on your device'**
  String get offlineTagline;

  /// No description provided for @worksOfflineStamp.
  ///
  /// In en, this message translates to:
  /// **'WORKS OFFLINE'**
  String get worksOfflineStamp;

  /// No description provided for @welcomeHeadlineBn.
  ///
  /// In en, this message translates to:
  /// **'যেকোনো কাগজ স্ক্যান করুন, পড়ুন, ইংরেজিতে নিন'**
  String get welcomeHeadlineBn;

  /// No description provided for @welcomeSublineEn.
  ///
  /// In en, this message translates to:
  /// **'Scan any Bangla paper. Read it, fix it, and get it in English.'**
  String get welcomeSublineEn;

  /// No description provided for @welcomeBanglaSubtitle.
  ///
  /// In en, this message translates to:
  /// **'অ্যাপ বাংলায় ব্যবহার করুন'**
  String get welcomeBanglaSubtitle;

  /// No description provided for @welcomeEnglishSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use the app in English'**
  String get welcomeEnglishSubtitle;

  /// No description provided for @welcomePrivacyLine.
  ///
  /// In en, this message translates to:
  /// **'No account. No internet. Your papers stay on this phone.'**
  String get welcomePrivacyLine;

  /// No description provided for @welcomePurposeTitle.
  ///
  /// In en, this message translates to:
  /// **'What do you need Rosid for?'**
  String get welcomePurposeTitle;

  /// No description provided for @welcomePurposeHelp.
  ///
  /// In en, this message translates to:
  /// **'Pick any. This only sets your home shortcuts, and you can change it later.'**
  String get welcomePurposeHelp;

  /// No description provided for @purposeVisaTitle.
  ///
  /// In en, this message translates to:
  /// **'Visa and abroad paperwork'**
  String get purposeVisaTitle;

  /// No description provided for @purposeVisaSub.
  ///
  /// In en, this message translates to:
  /// **'Translate papers to English and bundle them for an application'**
  String get purposeVisaSub;

  /// No description provided for @purposeLandTitle.
  ///
  /// In en, this message translates to:
  /// **'Land and property papers'**
  String get purposeLandTitle;

  /// No description provided for @purposeLandSub.
  ///
  /// In en, this message translates to:
  /// **'Deeds, khatian, mutation and land tax receipts'**
  String get purposeLandSub;

  /// No description provided for @purposeReceiptsTitle.
  ///
  /// In en, this message translates to:
  /// **'Receipts and spending'**
  String get purposeReceiptsTitle;

  /// No description provided for @purposeReceiptsSub.
  ///
  /// In en, this message translates to:
  /// **'Keep receipts and see what you spend each month'**
  String get purposeReceiptsSub;

  /// No description provided for @purposeStudyTitle.
  ///
  /// In en, this message translates to:
  /// **'Study notes and handouts'**
  String get purposeStudyTitle;

  /// No description provided for @purposeStudySub.
  ///
  /// In en, this message translates to:
  /// **'Turn pages into text you can edit'**
  String get purposeStudySub;

  /// No description provided for @purposeOfficeTitle.
  ///
  /// In en, this message translates to:
  /// **'Office and shop paperwork'**
  String get purposeOfficeTitle;

  /// No description provided for @purposeOfficeSub.
  ///
  /// In en, this message translates to:
  /// **'Invoices, licences and letters'**
  String get purposeOfficeSub;

  /// No description provided for @purposeFamilyTitle.
  ///
  /// In en, this message translates to:
  /// **'Family records'**
  String get purposeFamilyTitle;

  /// No description provided for @purposeFamilySub.
  ///
  /// In en, this message translates to:
  /// **'IDs, certificates, prescriptions and bills'**
  String get purposeFamilySub;

  /// No description provided for @welcomeCameraTitle.
  ///
  /// In en, this message translates to:
  /// **'Allow the camera to scan'**
  String get welcomeCameraTitle;

  /// No description provided for @welcomeCameraBody.
  ///
  /// In en, this message translates to:
  /// **'Rosid uses the camera only while you scan. Pictures are kept inside the app, not in your gallery.'**
  String get welcomeCameraBody;

  /// No description provided for @welcomeAssuranceOffline.
  ///
  /// In en, this message translates to:
  /// **'Rosid has no internet permission, so it cannot upload anything.'**
  String get welcomeAssuranceOffline;

  /// No description provided for @welcomeAssuranceLock.
  ///
  /// In en, this message translates to:
  /// **'Lock the app with your fingerprint or a PIN.'**
  String get welcomeAssuranceLock;

  /// No description provided for @welcomeAssuranceBackup.
  ///
  /// In en, this message translates to:
  /// **'Back up to a file you keep, such as a memory card or pen drive.'**
  String get welcomeAssuranceBackup;

  /// No description provided for @allowCamera.
  ///
  /// In en, this message translates to:
  /// **'Allow camera'**
  String get allowCamera;

  /// No description provided for @notNowImportPhotos.
  ///
  /// In en, this message translates to:
  /// **'Not now, import photos instead'**
  String get notNowImportPhotos;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @library.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get library;

  /// No description provided for @bundles.
  ///
  /// In en, this message translates to:
  /// **'Bundles'**
  String get bundles;

  /// No description provided for @expenses.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get expenses;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @scan.
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get scan;

  /// No description provided for @whatAreYouScanning.
  ///
  /// In en, this message translates to:
  /// **'What are you scanning?'**
  String get whatAreYouScanning;

  /// No description provided for @idCard.
  ///
  /// In en, this message translates to:
  /// **'ID card'**
  String get idCard;

  /// No description provided for @translate.
  ///
  /// In en, this message translates to:
  /// **'Translate'**
  String get translate;

  /// No description provided for @pickUpWhereYouLeftOff.
  ///
  /// In en, this message translates to:
  /// **'Pick up where you left off'**
  String get pickUpWhereYouLeftOff;

  /// No description provided for @checkWords.
  ///
  /// In en, this message translates to:
  /// **'Check words'**
  String get checkWords;

  /// No description provided for @wordsToCheckCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 word to check} other{{count} words to check}}'**
  String wordsToCheckCount(int count);

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @recent.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get recent;

  /// No description provided for @noPapersYet.
  ///
  /// In en, this message translates to:
  /// **'No papers yet'**
  String get noPapersYet;

  /// No description provided for @scanFirstPaperPrompt.
  ///
  /// In en, this message translates to:
  /// **'Scan a document, ID card or receipt to keep it on this phone.'**
  String get scanFirstPaperPrompt;

  /// No description provided for @noBundlesYet.
  ///
  /// In en, this message translates to:
  /// **'No bundles yet'**
  String get noBundlesYet;

  /// No description provided for @startBundlePrompt.
  ///
  /// In en, this message translates to:
  /// **'Collect papers against a checklist for a visa, land record or bank loan.'**
  String get startBundlePrompt;

  /// No description provided for @startFromChecklist.
  ///
  /// In en, this message translates to:
  /// **'Start from a checklist'**
  String get startFromChecklist;

  /// No description provided for @bundleProgress.
  ///
  /// In en, this message translates to:
  /// **'{ready} of {total} papers ready'**
  String bundleProgress(int ready, int total);

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search inside your papers'**
  String get search;

  /// No description provided for @documents.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get documents;

  /// No description provided for @ids.
  ///
  /// In en, this message translates to:
  /// **'IDs'**
  String get ids;

  /// No description provided for @receipts.
  ///
  /// In en, this message translates to:
  /// **'Receipts'**
  String get receipts;

  /// No description provided for @land.
  ///
  /// In en, this message translates to:
  /// **'Land'**
  String get land;

  /// No description provided for @recentDocuments.
  ///
  /// In en, this message translates to:
  /// **'Recent documents'**
  String get recentDocuments;

  /// No description provided for @pinnedDocuments.
  ///
  /// In en, this message translates to:
  /// **'Pinned documents'**
  String get pinnedDocuments;

  /// No description provided for @noDocuments.
  ///
  /// In en, this message translates to:
  /// **'No documents yet'**
  String get noDocuments;

  /// No description provided for @scanFirstDocument.
  ///
  /// In en, this message translates to:
  /// **'Scan your first document to make it searchable.'**
  String get scanFirstDocument;

  /// No description provided for @thisMonth.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get thisMonth;

  /// No description provided for @spentThisMonth.
  ///
  /// In en, this message translates to:
  /// **'Spent this month'**
  String get spentThisMonth;

  /// No description provided for @recentReceipts.
  ///
  /// In en, this message translates to:
  /// **'Recent receipts'**
  String get recentReceipts;

  /// No description provided for @noReceipts.
  ///
  /// In en, this message translates to:
  /// **'No receipts yet'**
  String get noReceipts;

  /// No description provided for @noReceiptsThisMonth.
  ///
  /// In en, this message translates to:
  /// **'No receipts this month'**
  String get noReceiptsThisMonth;

  /// No description provided for @expenseTracking.
  ///
  /// In en, this message translates to:
  /// **'Track spending from receipts'**
  String get expenseTracking;

  /// No description provided for @expenseTrackingDescription.
  ///
  /// In en, this message translates to:
  /// **'Show receipt scanning, month view, categories, and CSV export.'**
  String get expenseTrackingDescription;

  /// No description provided for @receipt.
  ///
  /// In en, this message translates to:
  /// **'Receipt'**
  String get receipt;

  /// No description provided for @document.
  ///
  /// In en, this message translates to:
  /// **'Document'**
  String get document;

  /// No description provided for @landRecord.
  ///
  /// In en, this message translates to:
  /// **'Land record'**
  String get landRecord;

  /// No description provided for @certificate.
  ///
  /// In en, this message translates to:
  /// **'Certificate'**
  String get certificate;

  /// No description provided for @capture.
  ///
  /// In en, this message translates to:
  /// **'Capture'**
  String get capture;

  /// No description provided for @gallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get gallery;

  /// No description provided for @importPhotos.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get importPhotos;

  /// No description provided for @flash.
  ///
  /// In en, this message translates to:
  /// **'Flash'**
  String get flash;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @retake.
  ///
  /// In en, this message translates to:
  /// **'Retake'**
  String get retake;

  /// No description provided for @cropEnhance.
  ///
  /// In en, this message translates to:
  /// **'Adjust page'**
  String get cropEnhance;

  /// No description provided for @original.
  ///
  /// In en, this message translates to:
  /// **'Original'**
  String get original;

  /// No description provided for @enhanced.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get enhanced;

  /// No description provided for @grey.
  ///
  /// In en, this message translates to:
  /// **'Grey'**
  String get grey;

  /// No description provided for @blackAndWhite.
  ///
  /// In en, this message translates to:
  /// **'Black and white'**
  String get blackAndWhite;

  /// No description provided for @rotate.
  ///
  /// In en, this message translates to:
  /// **'Rotate'**
  String get rotate;

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @reviewReceipt.
  ///
  /// In en, this message translates to:
  /// **'Check receipt'**
  String get reviewReceipt;

  /// No description provided for @reviewDocument.
  ///
  /// In en, this message translates to:
  /// **'Review document'**
  String get reviewDocument;

  /// No description provided for @merchant.
  ///
  /// In en, this message translates to:
  /// **'Shop'**
  String get merchant;

  /// No description provided for @purchaseDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get purchaseDate;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @tax.
  ///
  /// In en, this message translates to:
  /// **'VAT'**
  String get tax;

  /// No description provided for @paymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Paid with'**
  String get paymentMethod;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @lineItems.
  ///
  /// In en, this message translates to:
  /// **'Items'**
  String get lineItems;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notes;

  /// No description provided for @title.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get title;

  /// No description provided for @body.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get body;

  /// No description provided for @englishTab.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get englishTab;

  /// No description provided for @scanTab.
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get scanTab;

  /// No description provided for @tags.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get tags;

  /// No description provided for @rawOcrText.
  ///
  /// In en, this message translates to:
  /// **'Raw OCR text'**
  String get rawOcrText;

  /// No description provided for @verifyLowConfidence.
  ///
  /// In en, this message translates to:
  /// **'Please verify the highlighted fields.'**
  String get verifyLowConfidence;

  /// No description provided for @verifyHandwriting.
  ///
  /// In en, this message translates to:
  /// **'Part of this page is handwritten. Check uncertain words against the photo.'**
  String get verifyHandwriting;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Saved on this device'**
  String get saved;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @export.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get export;

  /// No description provided for @exportCsv.
  ///
  /// In en, this message translates to:
  /// **'Export CSV'**
  String get exportCsv;

  /// No description provided for @exportPdf.
  ///
  /// In en, this message translates to:
  /// **'Export PDF'**
  String get exportPdf;

  /// No description provided for @filter.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filter;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'App language'**
  String get language;

  /// No description provided for @languageAndReading.
  ///
  /// In en, this message translates to:
  /// **'Language and reading'**
  String get languageAndReading;

  /// No description provided for @whatYouUseRosidFor.
  ///
  /// In en, this message translates to:
  /// **'What you use Rosid for'**
  String get whatYouUseRosidFor;

  /// No description provided for @names.
  ///
  /// In en, this message translates to:
  /// **'Names'**
  String get names;

  /// No description provided for @namesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No saved names yet'**
  String get namesEmpty;

  /// No description provided for @wordChoices.
  ///
  /// In en, this message translates to:
  /// **'Word choices'**
  String get wordChoices;

  /// No description provided for @wordChoicesSub.
  ///
  /// In en, this message translates to:
  /// **'How legal and land terms appear in English'**
  String get wordChoicesSub;

  /// No description provided for @safety.
  ///
  /// In en, this message translates to:
  /// **'Safety'**
  String get safety;

  /// No description provided for @appLock.
  ///
  /// In en, this message translates to:
  /// **'App lock'**
  String get appLock;

  /// No description provided for @appLockSub.
  ///
  /// In en, this message translates to:
  /// **'Fingerprint or PIN each time you open Rosid'**
  String get appLockSub;

  /// No description provided for @backUpAndMove.
  ///
  /// In en, this message translates to:
  /// **'Back up and move'**
  String get backUpAndMove;

  /// No description provided for @backUpNeverSub.
  ///
  /// In en, this message translates to:
  /// **'No backup yet. Keep a locked copy you control.'**
  String get backUpNeverSub;

  /// No description provided for @worksOffline.
  ///
  /// In en, this message translates to:
  /// **'Works offline'**
  String get worksOffline;

  /// No description provided for @worksOfflineSub.
  ///
  /// In en, this message translates to:
  /// **'No internet permission. Check under Android settings, Apps, Rosid'**
  String get worksOfflineSub;

  /// No description provided for @currency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get currency;

  /// No description provided for @currencyTaka.
  ///
  /// In en, this message translates to:
  /// **'৳ Bangladeshi taka'**
  String get currencyTaka;

  /// No description provided for @thisPhone.
  ///
  /// In en, this message translates to:
  /// **'This phone'**
  String get thisPhone;

  /// No description provided for @storage.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get storage;

  /// No description provided for @storageOnDevice.
  ///
  /// In en, this message translates to:
  /// **'Stored privately on this phone'**
  String get storageOnDevice;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @bangla.
  ///
  /// In en, this message translates to:
  /// **'বাংলা'**
  String get bangla;

  /// No description provided for @defaultCurrency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get defaultCurrency;

  /// No description provided for @categories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categories;

  /// No description provided for @deleteAllData.
  ///
  /// In en, this message translates to:
  /// **'Delete everything'**
  String get deleteAllData;

  /// No description provided for @deleteAllDataDescription.
  ///
  /// In en, this message translates to:
  /// **'Permanently removes every paper, image and bundle from this phone.'**
  String get deleteAllDataDescription;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @confirmDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete everything'**
  String get confirmDelete;

  /// No description provided for @privacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Works offline'**
  String get privacyTitle;

  /// No description provided for @privacyDescription.
  ///
  /// In en, this message translates to:
  /// **'No internet permission. Your papers stay on this phone.'**
  String get privacyDescription;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get version;

  /// No description provided for @versionUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Version unavailable'**
  String get versionUnavailable;

  /// No description provided for @releasesAndUpdates.
  ///
  /// In en, this message translates to:
  /// **'Releases and updates'**
  String get releasesAndUpdates;

  /// No description provided for @cameraUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Camera is unavailable. Import a photo from your phone instead.'**
  String get cameraUnavailable;

  /// No description provided for @cameraPermission.
  ///
  /// In en, this message translates to:
  /// **'Camera access is needed to scan. You can also import photos.'**
  String get cameraPermission;

  /// No description provided for @processing.
  ///
  /// In en, this message translates to:
  /// **'Reading your paper on this phone…'**
  String get processing;

  /// No description provided for @addPage.
  ///
  /// In en, this message translates to:
  /// **'Add page'**
  String get addPage;

  /// No description provided for @pagesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No pages} =1{1 page} other{{count} pages}}'**
  String pagesCount(int count);

  /// No description provided for @pin.
  ///
  /// In en, this message translates to:
  /// **'Pin'**
  String get pin;

  /// No description provided for @unpin.
  ///
  /// In en, this message translates to:
  /// **'Unpin'**
  String get unpin;

  /// No description provided for @noResults.
  ///
  /// In en, this message translates to:
  /// **'No matching papers'**
  String get noResults;

  /// No description provided for @currencyBdt.
  ///
  /// In en, this message translates to:
  /// **'৳ BDT'**
  String get currencyBdt;

  /// No description provided for @scanMode.
  ///
  /// In en, this message translates to:
  /// **'Scan mode'**
  String get scanMode;

  /// No description provided for @languageHint.
  ///
  /// In en, this message translates to:
  /// **'Text language'**
  String get languageHint;

  /// No description provided for @automatic.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get automatic;

  /// No description provided for @mixedBanglaEnglish.
  ///
  /// In en, this message translates to:
  /// **'Bangla + English'**
  String get mixedBanglaEnglish;

  /// No description provided for @confidence.
  ///
  /// In en, this message translates to:
  /// **'Confidence'**
  String get confidence;

  /// No description provided for @monthlySpend.
  ///
  /// In en, this message translates to:
  /// **'Spent this month'**
  String get monthlySpend;

  /// No description provided for @spendByCategory.
  ///
  /// In en, this message translates to:
  /// **'Spending by category'**
  String get spendByCategory;

  /// No description provided for @untitledDocument.
  ///
  /// In en, this message translates to:
  /// **'Untitled paper'**
  String get untitledDocument;

  /// No description provided for @documentTitleRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a title for this paper.'**
  String get documentTitleRequired;

  /// No description provided for @receiptFieldsRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter the shop name, date and total.'**
  String get receiptFieldsRequired;

  /// No description provided for @validTotalAndTaxRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter valid non-negative total and VAT amounts.'**
  String get validTotalAndTaxRequired;

  /// No description provided for @validTaxRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid VAT amount.'**
  String get validTaxRequired;

  /// No description provided for @validLineItemRequired.
  ///
  /// In en, this message translates to:
  /// **'Each item needs a name, quantity and amount.'**
  String get validLineItemRequired;

  /// No description provided for @quantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get quantity;

  /// No description provided for @unitPrice.
  ///
  /// In en, this message translates to:
  /// **'Unit price'**
  String get unitPrice;

  /// No description provided for @lowOcrConfidence.
  ///
  /// In en, this message translates to:
  /// **'Check this word'**
  String get lowOcrConfidence;

  /// No description provided for @loadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open your saved papers. Try again.'**
  String get loadFailed;

  /// No description provided for @saveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save your changes. Check free storage and try again.'**
  String get saveFailed;

  /// No description provided for @processingFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not read this page. Try a clearer photo or adjust the corners.'**
  String get processingFailed;

  /// No description provided for @captureFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not take or import the photo. Try again.'**
  String get captureFailed;

  /// No description provided for @exportFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not create the file. Check free storage and try again.'**
  String get exportFailed;

  /// No description provided for @deleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not delete the data. Close other screens and try again.'**
  String get deleteFailed;

  /// No description provided for @offline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get offline;

  /// No description provided for @scannedToday.
  ///
  /// In en, this message translates to:
  /// **'scanned today'**
  String get scannedToday;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'today'**
  String get today;

  /// No description provided for @themeLabel.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get themeLabel;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'Follow phone'**
  String get themeSystem;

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

  /// No description provided for @englishDraftPending.
  ///
  /// In en, this message translates to:
  /// **'English draft will appear here once generated for this paper.'**
  String get englishDraftPending;

  /// No description provided for @bundleChecklistComing.
  ///
  /// In en, this message translates to:
  /// **'Add papers from your library or scan new ones into this bundle.'**
  String get bundleChecklistComing;

  /// No description provided for @backupPageTitle.
  ///
  /// In en, this message translates to:
  /// **'Your papers live only on this phone'**
  String get backupPageTitle;

  /// No description provided for @backupPageBody.
  ///
  /// In en, this message translates to:
  /// **'Because Rosid never goes online, your papers are not copied to any server. Make a password-locked backup file whenever you want to keep a copy or move phones.'**
  String get backupPageBody;

  /// No description provided for @makeBackupFile.
  ///
  /// In en, this message translates to:
  /// **'Make a backup file'**
  String get makeBackupFile;

  /// No description provided for @restoreBackupFile.
  ///
  /// In en, this message translates to:
  /// **'Bring papers from a backup file'**
  String get restoreBackupFile;

  /// No description provided for @checkWordsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No words need checking on this paper.'**
  String get checkWordsEmpty;

  /// No description provided for @readingOnPhone.
  ///
  /// In en, this message translates to:
  /// **'Reading your paper'**
  String get readingOnPhone;

  /// No description provided for @happensOnPhone.
  ///
  /// In en, this message translates to:
  /// **'This happens on your phone. Nothing is uploaded.'**
  String get happensOnPhone;

  /// No description provided for @coverDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Cover a detail'**
  String get coverDetailTitle;

  /// No description provided for @coverDetailHint.
  ///
  /// In en, this message translates to:
  /// **'Drag over anything you want to hide.'**
  String get coverDetailHint;

  /// No description provided for @scriptGlyphBn.
  ///
  /// In en, this message translates to:
  /// **'অ'**
  String get scriptGlyphBn;

  /// No description provided for @scriptGlyphEn.
  ///
  /// In en, this message translates to:
  /// **'A'**
  String get scriptGlyphEn;

  /// No description provided for @autoCapture.
  ///
  /// In en, this message translates to:
  /// **'Auto capture'**
  String get autoCapture;

  /// No description provided for @hintNoPaper.
  ///
  /// In en, this message translates to:
  /// **'Place paper inside the frame'**
  String get hintNoPaper;

  /// No description provided for @hintMoveCloser.
  ///
  /// In en, this message translates to:
  /// **'Move closer'**
  String get hintMoveCloser;

  /// No description provided for @hintTooDark.
  ///
  /// In en, this message translates to:
  /// **'Too dark. Add light or turn on flash'**
  String get hintTooDark;

  /// No description provided for @hintGlare.
  ///
  /// In en, this message translates to:
  /// **'Too much glare. Tilt the paper slightly'**
  String get hintGlare;

  /// No description provided for @hintHoldSteady.
  ///
  /// In en, this message translates to:
  /// **'Hold steady'**
  String get hintHoldSteady;

  /// No description provided for @hintEdgesFound.
  ///
  /// In en, this message translates to:
  /// **'Edges found. Hold steady'**
  String get hintEdgesFound;

  /// No description provided for @donePages.
  ///
  /// In en, this message translates to:
  /// **'Done, {count, plural, =1{1 page} other{{count} pages}}'**
  String donePages(int count);

  /// No description provided for @idFront.
  ///
  /// In en, this message translates to:
  /// **'Front'**
  String get idFront;

  /// No description provided for @idBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get idBack;

  /// No description provided for @turnCardOver.
  ///
  /// In en, this message translates to:
  /// **'Turn the card over'**
  String get turnCardOver;

  /// No description provided for @idBothSidesNote.
  ///
  /// In en, this message translates to:
  /// **'Front and back will be placed together on one page, ready to print or send.'**
  String get idBothSidesNote;

  /// No description provided for @pageOfTotal.
  ///
  /// In en, this message translates to:
  /// **'Page {current} of {total}'**
  String pageOfTotal(int current, int total);

  /// No description provided for @holdAndDragReorder.
  ///
  /// In en, this message translates to:
  /// **'Hold and drag to reorder'**
  String get holdAndDragReorder;

  /// No description provided for @readText.
  ///
  /// In en, this message translates to:
  /// **'Read text'**
  String get readText;

  /// No description provided for @stepPageCleaned.
  ///
  /// In en, this message translates to:
  /// **'Page straightened and cleaned'**
  String get stepPageCleaned;

  /// No description provided for @stepTextFound.
  ///
  /// In en, this message translates to:
  /// **'Bangla and English text found'**
  String get stepTextFound;

  /// No description provided for @stepReadingText.
  ///
  /// In en, this message translates to:
  /// **'Reading the text'**
  String get stepReadingText;

  /// No description provided for @stepLineProgress.
  ///
  /// In en, this message translates to:
  /// **'Line {current} of {total}'**
  String stepLineProgress(int current, int total);

  /// No description provided for @stepFindingDetails.
  ///
  /// In en, this message translates to:
  /// **'Finding names, dates and numbers'**
  String get stepFindingDetails;

  /// No description provided for @handwritingNote.
  ///
  /// In en, this message translates to:
  /// **'Part of this page is handwritten. Handwriting is harder to read, so check those words on the next screen.'**
  String get handwritingNote;

  /// No description provided for @wordsNeedALook.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 word needs a look} other{{count} words need a look}}'**
  String wordsNeedALook(int count);

  /// No description provided for @checkThem.
  ///
  /// In en, this message translates to:
  /// **'Check them'**
  String get checkThem;

  /// No description provided for @keyDetails.
  ///
  /// In en, this message translates to:
  /// **'Key details'**
  String get keyDetails;

  /// No description provided for @khatianNo.
  ///
  /// In en, this message translates to:
  /// **'Khatian no.'**
  String get khatianNo;

  /// No description provided for @plotDagNo.
  ///
  /// In en, this message translates to:
  /// **'Plot (dag) no.'**
  String get plotDagNo;

  /// No description provided for @ownerLabel.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get ownerLabel;

  /// No description provided for @fatherLabel.
  ///
  /// In en, this message translates to:
  /// **'Father'**
  String get fatherLabel;

  /// No description provided for @mouzaLabel.
  ///
  /// In en, this message translates to:
  /// **'Mouza'**
  String get mouzaLabel;

  /// No description provided for @jlNoLabel.
  ///
  /// In en, this message translates to:
  /// **'J.L. no.'**
  String get jlNoLabel;

  /// No description provided for @areaLabel.
  ///
  /// In en, this message translates to:
  /// **'Area'**
  String get areaLabel;

  /// No description provided for @wordProgress.
  ///
  /// In en, this message translates to:
  /// **'Word {current} of {total}'**
  String wordProgress(int current, int total);

  /// No description provided for @fromYourScan.
  ///
  /// In en, this message translates to:
  /// **'From your scan'**
  String get fromYourScan;

  /// No description provided for @rosidReadThisAs.
  ///
  /// In en, this message translates to:
  /// **'Rosid read this as'**
  String get rosidReadThisAs;

  /// No description provided for @pickAnotherReading.
  ///
  /// In en, this message translates to:
  /// **'Or pick another reading'**
  String get pickAnotherReading;

  /// No description provided for @rememberNamesNote.
  ///
  /// In en, this message translates to:
  /// **'Rosid remembers names and places you correct, and reads them right next time.'**
  String get rememberNamesNote;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @looksRight.
  ///
  /// In en, this message translates to:
  /// **'Looks right'**
  String get looksRight;

  /// No description provided for @areaOfLand.
  ///
  /// In en, this message translates to:
  /// **'Area of land'**
  String get areaOfLand;

  /// No description provided for @sameAreaOtherUnits.
  ///
  /// In en, this message translates to:
  /// **'The same area in other units'**
  String get sameAreaOtherUnits;

  /// No description provided for @fixText.
  ///
  /// In en, this message translates to:
  /// **'Fix text'**
  String get fixText;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @copied.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get copied;

  /// No description provided for @listen.
  ///
  /// In en, this message translates to:
  /// **'Listen'**
  String get listen;

  /// No description provided for @addToNamesBook.
  ///
  /// In en, this message translates to:
  /// **'Also save to Names book'**
  String get addToNamesBook;

  /// No description provided for @changePaperKind.
  ///
  /// In en, this message translates to:
  /// **'Kind of paper'**
  String get changePaperKind;

  /// No description provided for @paperKindDeed.
  ///
  /// In en, this message translates to:
  /// **'Deed'**
  String get paperKindDeed;

  /// No description provided for @paperKindLicence.
  ///
  /// In en, this message translates to:
  /// **'Licence'**
  String get paperKindLicence;

  /// No description provided for @paperKindBill.
  ///
  /// In en, this message translates to:
  /// **'Bill'**
  String get paperKindBill;

  /// No description provided for @paperKindLetter.
  ///
  /// In en, this message translates to:
  /// **'Letter'**
  String get paperKindLetter;

  /// No description provided for @paperKindNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get paperKindNotes;

  /// No description provided for @editFullText.
  ///
  /// In en, this message translates to:
  /// **'Edit text'**
  String get editFullText;

  /// No description provided for @originalTextKept.
  ///
  /// In en, this message translates to:
  /// **'Your original reading is kept safely.'**
  String get originalTextKept;

  /// No description provided for @tapALineHint.
  ///
  /// In en, this message translates to:
  /// **'Tap any highlighted line on the scan to inspect or fix it.'**
  String get tapALineHint;

  /// No description provided for @makeEnglishDraft.
  ///
  /// In en, this message translates to:
  /// **'Make an English draft'**
  String get makeEnglishDraft;

  /// No description provided for @draftStamp.
  ///
  /// In en, this message translates to:
  /// **'DRAFT'**
  String get draftStamp;

  /// No description provided for @englishDraftBanner.
  ///
  /// In en, this message translates to:
  /// **'This draft was made on your phone. Check names and numbers before you use it.'**
  String get englishDraftBanner;

  /// No description provided for @spellingFromNameBook.
  ///
  /// In en, this message translates to:
  /// **'Spelling from your name book'**
  String get spellingFromNameBook;

  /// No description provided for @newNameCheckSpelling.
  ///
  /// In en, this message translates to:
  /// **'New name. Check the spelling'**
  String get newNameCheckSpelling;

  /// No description provided for @terms.
  ///
  /// In en, this message translates to:
  /// **'Terms'**
  String get terms;

  /// No description provided for @howShouldTermAppear.
  ///
  /// In en, this message translates to:
  /// **'How should it appear in English?'**
  String get howShouldTermAppear;

  /// No description provided for @termBothDesc.
  ///
  /// In en, this message translates to:
  /// **'Keeps the Bangla word and explains it once'**
  String get termBothDesc;

  /// No description provided for @termEnglishOnlyDesc.
  ///
  /// In en, this message translates to:
  /// **'Plain English only'**
  String get termEnglishOnlyDesc;

  /// No description provided for @termBanglaOnlyDesc.
  ///
  /// In en, this message translates to:
  /// **'Bangla word only'**
  String get termBanglaOnlyDesc;

  /// No description provided for @termChoiceAppliesAll.
  ///
  /// In en, this message translates to:
  /// **'Your choice is used for every land paper you translate.'**
  String get termChoiceAppliesAll;

  /// No description provided for @useThis.
  ///
  /// In en, this message translates to:
  /// **'Use this'**
  String get useThis;

  /// No description provided for @namesIntro.
  ///
  /// In en, this message translates to:
  /// **'Spellings you set here are used in every translation, so your papers match your passport.'**
  String get namesIntro;

  /// No description provided for @people.
  ///
  /// In en, this message translates to:
  /// **'People'**
  String get people;

  /// No description provided for @places.
  ///
  /// In en, this message translates to:
  /// **'Places'**
  String get places;

  /// No description provided for @asInPassport.
  ///
  /// In en, this message translates to:
  /// **'As in passport'**
  String get asInPassport;

  /// No description provided for @asInNid.
  ///
  /// In en, this message translates to:
  /// **'As in NID'**
  String get asInNid;

  /// No description provided for @suggestedCheck.
  ///
  /// In en, this message translates to:
  /// **'Suggested, check'**
  String get suggestedCheck;

  /// No description provided for @confirmedSpelling.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get confirmedSpelling;

  /// No description provided for @namesFooterNote.
  ///
  /// In en, this message translates to:
  /// **'Rosid suggests a spelling the first time it sees a name. You decide the final one.'**
  String get namesFooterNote;

  /// No description provided for @addName.
  ///
  /// In en, this message translates to:
  /// **'Add name'**
  String get addName;

  /// No description provided for @editName.
  ///
  /// In en, this message translates to:
  /// **'Edit name'**
  String get editName;

  /// No description provided for @banglaSpelling.
  ///
  /// In en, this message translates to:
  /// **'Bangla spelling'**
  String get banglaSpelling;

  /// No description provided for @englishSpelling.
  ///
  /// In en, this message translates to:
  /// **'English spelling'**
  String get englishSpelling;

  /// No description provided for @whereSpellingFrom.
  ///
  /// In en, this message translates to:
  /// **'Where this spelling comes from'**
  String get whereSpellingFrom;

  /// No description provided for @makingEnglishDraft.
  ///
  /// In en, this message translates to:
  /// **'Making English draft on this phone…'**
  String get makingEnglishDraft;

  /// No description provided for @editEnglishDraft.
  ///
  /// In en, this message translates to:
  /// **'Edit English draft'**
  String get editEnglishDraft;

  /// No description provided for @editEnglishLineHint.
  ///
  /// In en, this message translates to:
  /// **'Your edits are kept even if you remake the draft, unless the Bangla line changes.'**
  String get editEnglishLineHint;

  /// No description provided for @remakeDraft.
  ///
  /// In en, this message translates to:
  /// **'Remake draft'**
  String get remakeDraft;

  /// No description provided for @editedLabel.
  ///
  /// In en, this message translates to:
  /// **'Edited'**
  String get editedLabel;

  /// No description provided for @whatGoesIn.
  ///
  /// In en, this message translates to:
  /// **'What goes in'**
  String get whatGoesIn;

  /// No description provided for @englishDraftLabel.
  ///
  /// In en, this message translates to:
  /// **'English draft'**
  String get englishDraftLabel;

  /// No description provided for @banglaTextLabel.
  ///
  /// In en, this message translates to:
  /// **'Bangla text'**
  String get banglaTextLabel;

  /// No description provided for @fileType.
  ///
  /// In en, this message translates to:
  /// **'File type'**
  String get fileType;

  /// No description provided for @fileTypePdf.
  ///
  /// In en, this message translates to:
  /// **'PDF'**
  String get fileTypePdf;

  /// No description provided for @fileTypePdfDesc.
  ///
  /// In en, this message translates to:
  /// **'Looks like the paper. Best for printing and uploading'**
  String get fileTypePdfDesc;

  /// No description provided for @fileTypeDocx.
  ///
  /// In en, this message translates to:
  /// **'Word (.docx)'**
  String get fileTypeDocx;

  /// No description provided for @fileTypeDocxDesc.
  ///
  /// In en, this message translates to:
  /// **'Text you can edit and lay out again'**
  String get fileTypeDocxDesc;

  /// No description provided for @fileTypeDocxFontNote.
  ///
  /// In en, this message translates to:
  /// **'Word needs a Bangla font to show Bangla text.'**
  String get fileTypeDocxFontNote;

  /// No description provided for @fileTypeTxt.
  ///
  /// In en, this message translates to:
  /// **'Plain text (.txt)'**
  String get fileTypeTxt;

  /// No description provided for @fileTypeTxtDesc.
  ///
  /// In en, this message translates to:
  /// **'Only the words'**
  String get fileTypeTxtDesc;

  /// No description provided for @fileTypeJpg.
  ///
  /// In en, this message translates to:
  /// **'Pictures (.jpg)'**
  String get fileTypeJpg;

  /// No description provided for @fileTypeJpgDesc.
  ///
  /// In en, this message translates to:
  /// **'One picture for each page'**
  String get fileTypeJpgDesc;

  /// No description provided for @fileTypeCsv.
  ///
  /// In en, this message translates to:
  /// **'Spreadsheet (.csv)'**
  String get fileTypeCsv;

  /// No description provided for @fileTypeCsvDesc.
  ///
  /// In en, this message translates to:
  /// **'Receipt totals, VAT and payment details'**
  String get fileTypeCsvDesc;

  /// No description provided for @options.
  ///
  /// In en, this message translates to:
  /// **'Options'**
  String get options;

  /// No description provided for @pageSize.
  ///
  /// In en, this message translates to:
  /// **'Page size'**
  String get pageSize;

  /// No description provided for @pageSizeA4.
  ///
  /// In en, this message translates to:
  /// **'A4'**
  String get pageSizeA4;

  /// No description provided for @pageSizeLetter.
  ///
  /// In en, this message translates to:
  /// **'Letter'**
  String get pageSizeLetter;

  /// No description provided for @pageSizeAsScanned.
  ///
  /// In en, this message translates to:
  /// **'As scanned'**
  String get pageSizeAsScanned;

  /// No description provided for @keepFileUnder.
  ///
  /// In en, this message translates to:
  /// **'Keep the file under'**
  String get keepFileUnder;

  /// No description provided for @keepFileUnderSub.
  ///
  /// In en, this message translates to:
  /// **'Upload forms often set a limit'**
  String get keepFileUnderSub;

  /// No description provided for @noSizeLimit.
  ///
  /// In en, this message translates to:
  /// **'No limit'**
  String get noSizeLimit;

  /// No description provided for @sizeLimitMb.
  ///
  /// In en, this message translates to:
  /// **'{mb} MB'**
  String sizeLimitMb(int mb);

  /// No description provided for @sizeLimitCannotFit.
  ///
  /// In en, this message translates to:
  /// **'This paper cannot fit under that limit at readable quality.'**
  String get sizeLimitCannotFit;

  /// No description provided for @watermark.
  ///
  /// In en, this message translates to:
  /// **'Watermark'**
  String get watermark;

  /// No description provided for @watermarkDefaultPurpose.
  ///
  /// In en, this message translates to:
  /// **'For visa application only'**
  String get watermarkDefaultPurpose;

  /// No description provided for @watermarkPurposeHint.
  ///
  /// In en, this message translates to:
  /// **'Watermark text'**
  String get watermarkPurposeHint;

  /// No description provided for @translatorSignPage.
  ///
  /// In en, this message translates to:
  /// **'Page for the translator to sign'**
  String get translatorSignPage;

  /// No description provided for @translatorSignPageSub.
  ///
  /// In en, this message translates to:
  /// **'Name, signature, date and seal'**
  String get translatorSignPageSub;

  /// No description provided for @preview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get preview;

  /// No description provided for @saveToPhone.
  ///
  /// In en, this message translates to:
  /// **'Save to phone'**
  String get saveToPhone;

  /// No description provided for @print.
  ///
  /// In en, this message translates to:
  /// **'Print'**
  String get print;

  /// No description provided for @draftTranslationStamp.
  ///
  /// In en, this message translates to:
  /// **'DRAFT TRANSLATION'**
  String get draftTranslationStamp;

  /// No description provided for @draftTranslationFooter.
  ///
  /// In en, this message translates to:
  /// **'Draft translation from Bangla'**
  String get draftTranslationFooter;

  /// No description provided for @toSignTab.
  ///
  /// In en, this message translates to:
  /// **'To sign'**
  String get toSignTab;

  /// No description provided for @nextGetCertified.
  ///
  /// In en, this message translates to:
  /// **'Next, get it certified'**
  String get nextGetCertified;

  /// No description provided for @nextGetCertifiedBody.
  ///
  /// In en, this message translates to:
  /// **'A translator or notary checks this draft, then signs and seals the last page. Most embassies and offices only accept a certified translation.'**
  String get nextGetCertifiedBody;

  /// No description provided for @idBothSidesTitle.
  ///
  /// In en, this message translates to:
  /// **'National ID, both sides'**
  String get idBothSidesTitle;

  /// No description provided for @coverDetailSub.
  ///
  /// In en, this message translates to:
  /// **'Hide a number or address before you share'**
  String get coverDetailSub;

  /// No description provided for @blackAndWhiteCopy.
  ///
  /// In en, this message translates to:
  /// **'Black and white copy'**
  String get blackAndWhiteCopy;

  /// No description provided for @copyMadeOn.
  ///
  /// In en, this message translates to:
  /// **'Copy made {date}'**
  String copyMadeOn(String date);

  /// No description provided for @savedStamp.
  ///
  /// In en, this message translates to:
  /// **'SAVED'**
  String get savedStamp;

  /// No description provided for @savedToYourPhone.
  ///
  /// In en, this message translates to:
  /// **'Saved to your phone'**
  String get savedToYourPhone;

  /// No description provided for @shareSub.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp, email, Bluetooth and more'**
  String get shareSub;

  /// No description provided for @addToABundle.
  ///
  /// In en, this message translates to:
  /// **'Add to a bundle'**
  String get addToABundle;

  /// No description provided for @openTheFolder.
  ///
  /// In en, this message translates to:
  /// **'Open the folder'**
  String get openTheFolder;

  /// No description provided for @coverToolBlackBar.
  ///
  /// In en, this message translates to:
  /// **'Black bar'**
  String get coverToolBlackBar;

  /// No description provided for @coverToolBlur.
  ///
  /// In en, this message translates to:
  /// **'Blur'**
  String get coverToolBlur;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @coverDetailSafeNote.
  ///
  /// In en, this message translates to:
  /// **'The covered part is removed from the copy you export. Your saved scan stays whole.'**
  String get coverDetailSafeNote;

  /// No description provided for @translatorCertTitle.
  ///
  /// In en, this message translates to:
  /// **'Translator\'s Certification'**
  String get translatorCertTitle;

  /// No description provided for @translatorCertBody.
  ///
  /// In en, this message translates to:
  /// **'I certify that I am competent in Bangla and English, and that this is a true and accurate translation of the attached document.'**
  String get translatorCertBody;

  /// No description provided for @foundInPapers.
  ///
  /// In en, this message translates to:
  /// **'Found in {count, plural, =1{1 paper} other{{count} papers}}. Names in your name book match in both languages.'**
  String foundInPapers(int count);

  /// No description provided for @pageBanglaText.
  ///
  /// In en, this message translates to:
  /// **'Page {page}, Bangla text'**
  String pageBanglaText(int page);

  /// No description provided for @renewByDate.
  ///
  /// In en, this message translates to:
  /// **'Renew by {date}'**
  String renewByDate(String date);

  /// No description provided for @setRenewByDate.
  ///
  /// In en, this message translates to:
  /// **'Set renewal date'**
  String get setRenewByDate;

  /// No description provided for @clearRenewByDate.
  ///
  /// In en, this message translates to:
  /// **'Clear renewal date'**
  String get clearRenewByDate;

  /// No description provided for @bundlesIntro.
  ///
  /// In en, this message translates to:
  /// **'Keep the papers for one purpose together, then export them in one go.'**
  String get bundlesIntro;

  /// No description provided for @neededByDate.
  ///
  /// In en, this message translates to:
  /// **'Needed by {date}'**
  String neededByDate(String date);

  /// No description provided for @byDueDate.
  ///
  /// In en, this message translates to:
  /// **'By {date}'**
  String byDueDate(String date);

  /// No description provided for @setDueDate.
  ///
  /// In en, this message translates to:
  /// **'Set due date'**
  String get setDueDate;

  /// No description provided for @itemIsMissing.
  ///
  /// In en, this message translates to:
  /// **'{item} is missing'**
  String itemIsMissing(String item);

  /// No description provided for @bundleChecklistSummary.
  ///
  /// In en, this message translates to:
  /// **'{ready} ready, {needsWork} need work, {missing} missing'**
  String bundleChecklistSummary(int ready, int needsWork, int missing);

  /// No description provided for @checklistDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Check the official list for your application.'**
  String get checklistDisclaimer;

  /// No description provided for @notScannedYet.
  ///
  /// In en, this message translates to:
  /// **'Not scanned yet'**
  String get notScannedYet;

  /// No description provided for @scannedPagesCount.
  ///
  /// In en, this message translates to:
  /// **'Scanned, {count, plural, =1{1 page} other{{count} pages}}'**
  String scannedPagesCount(int count);

  /// No description provided for @draftNeedsCertifying.
  ///
  /// In en, this message translates to:
  /// **'English draft still needs certifying'**
  String get draftNeedsCertifying;

  /// No description provided for @wordsToCheckBeforeTranslating.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 word to check before translating} other{{count} words to check before translating}}'**
  String wordsToCheckBeforeTranslating(int count);

  /// No description provided for @openAction.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get openAction;

  /// No description provided for @checkAction.
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get checkAction;

  /// No description provided for @addAction.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get addAction;

  /// No description provided for @exportBundle.
  ///
  /// In en, this message translates to:
  /// **'Export bundle'**
  String get exportBundle;

  /// No description provided for @linkExistingPaper.
  ///
  /// In en, this message translates to:
  /// **'Link an existing paper'**
  String get linkExistingPaper;

  /// No description provided for @scanNewPaper.
  ///
  /// In en, this message translates to:
  /// **'Scan a new paper'**
  String get scanNewPaper;

  /// No description provided for @addChecklistItem.
  ///
  /// In en, this message translates to:
  /// **'Add checklist item'**
  String get addChecklistItem;

  /// No description provided for @itemNameHint.
  ///
  /// In en, this message translates to:
  /// **'Paper name'**
  String get itemNameHint;

  /// No description provided for @bundleTitleHint.
  ///
  /// In en, this message translates to:
  /// **'Bundle name'**
  String get bundleTitleHint;

  /// No description provided for @createBundle.
  ///
  /// In en, this message translates to:
  /// **'Create bundle'**
  String get createBundle;

  /// No description provided for @howToPackIt.
  ///
  /// In en, this message translates to:
  /// **'How to pack it'**
  String get howToPackIt;

  /// No description provided for @onePdfWithContents.
  ///
  /// In en, this message translates to:
  /// **'One PDF with a contents page'**
  String get onePdfWithContents;

  /// No description provided for @onePdfWithContentsSub.
  ///
  /// In en, this message translates to:
  /// **'Papers in checklist order, with page numbers'**
  String get onePdfWithContentsSub;

  /// No description provided for @separateFiles.
  ///
  /// In en, this message translates to:
  /// **'Separate files'**
  String get separateFiles;

  /// No description provided for @separateFilesSub.
  ///
  /// In en, this message translates to:
  /// **'Named 01-Passport.pdf, 02-National-ID.pdf and so on'**
  String get separateFilesSub;

  /// No description provided for @orderHeading.
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get orderHeading;

  /// No description provided for @readyPapersCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 ready paper} other{{count} ready papers}}'**
  String readyPapersCount(int count);

  /// No description provided for @bundleDraftWarning.
  ///
  /// In en, this message translates to:
  /// **'The {title} translation is still a draft. Add the certified copy when you have it.'**
  String bundleDraftWarning(String title);

  /// No description provided for @keepEachFileUnder.
  ///
  /// In en, this message translates to:
  /// **'Keep each file under'**
  String get keepEachFileUnder;

  /// No description provided for @watermarkEveryPage.
  ///
  /// In en, this message translates to:
  /// **'Watermark every page'**
  String get watermarkEveryPage;

  /// No description provided for @lessThanMonth.
  ///
  /// In en, this message translates to:
  /// **'{amount} less than {month}'**
  String lessThanMonth(String amount, String month);

  /// No description provided for @moreThanMonth.
  ///
  /// In en, this message translates to:
  /// **'{amount} more than {month}'**
  String moreThanMonth(String amount, String month);

  /// No description provided for @sameAsMonth.
  ///
  /// In en, this message translates to:
  /// **'Same as {month}'**
  String sameAsMonth(String month);

  /// No description provided for @receiptsThisMonth.
  ///
  /// In en, this message translates to:
  /// **'Receipts this month'**
  String get receiptsThisMonth;

  /// No description provided for @exportCsvAction.
  ///
  /// In en, this message translates to:
  /// **'Export CSV'**
  String get exportCsvAction;

  /// No description provided for @noReceiptsThisMonthSub.
  ///
  /// In en, this message translates to:
  /// **'Scan a receipt to track monthly spending.'**
  String get noReceiptsThisMonthSub;

  /// No description provided for @checkReceiptTitle.
  ///
  /// In en, this message translates to:
  /// **'Check receipt'**
  String get checkReceiptTitle;

  /// No description provided for @itemsAddUpToTotal.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item adds up to the total} other{{count} items add up to the total}}'**
  String itemsAddUpToTotal(int count);

  /// No description provided for @itemsDoNotAddUp.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item adds up to {sum}, not the total} other{{count} items add up to {sum}, not the total}}'**
  String itemsDoNotAddUp(int count, String sum);

  /// No description provided for @tapFieldToSeeSource.
  ///
  /// In en, this message translates to:
  /// **'Tap a field to see where it was read on the receipt.'**
  String get tapFieldToSeeSource;

  /// No description provided for @shopLabel.
  ///
  /// In en, this message translates to:
  /// **'Shop'**
  String get shopLabel;

  /// No description provided for @dateFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get dateFieldLabel;

  /// No description provided for @vatLabel.
  ///
  /// In en, this message translates to:
  /// **'VAT'**
  String get vatLabel;

  /// No description provided for @paidWithLabel.
  ///
  /// In en, this message translates to:
  /// **'Paid with'**
  String get paidWithLabel;

  /// No description provided for @paidCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get paidCash;

  /// No description provided for @paidCard.
  ///
  /// In en, this message translates to:
  /// **'Card'**
  String get paidCard;

  /// No description provided for @paidBkash.
  ///
  /// In en, this message translates to:
  /// **'bKash'**
  String get paidBkash;

  /// No description provided for @paidNagad.
  ///
  /// In en, this message translates to:
  /// **'Nagad'**
  String get paidNagad;

  /// No description provided for @paidRocket.
  ///
  /// In en, this message translates to:
  /// **'Rocket'**
  String get paidRocket;

  /// No description provided for @itemsCountLabel.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item} other{{count} items}}'**
  String itemsCountLabel(int count);

  /// No description provided for @andMoreItems.
  ///
  /// In en, this message translates to:
  /// **'{preview} and {count} more'**
  String andMoreItems(String preview, int count);

  /// No description provided for @saveReceiptAction.
  ///
  /// In en, this message translates to:
  /// **'Save receipt'**
  String get saveReceiptAction;

  /// No description provided for @csvExported.
  ///
  /// In en, this message translates to:
  /// **'CSV exported: {fileName}'**
  String csvExported(String fileName);

  /// No description provided for @categoriesLabel.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categoriesLabel;

  /// No description provided for @categoriesSub.
  ///
  /// In en, this message translates to:
  /// **'Edit receipt categories'**
  String get categoriesSub;

  /// No description provided for @addCategoryAction.
  ///
  /// In en, this message translates to:
  /// **'Add category'**
  String get addCategoryAction;

  /// No description provided for @categoryNameEnHint.
  ///
  /// In en, this message translates to:
  /// **'Category name (English)'**
  String get categoryNameEnHint;

  /// No description provided for @categoryNameBnHint.
  ///
  /// In en, this message translates to:
  /// **'Category name (Bangla)'**
  String get categoryNameBnHint;

  /// No description provided for @backupHeroTitle.
  ///
  /// In en, this message translates to:
  /// **'Your papers live only on this phone'**
  String get backupHeroTitle;

  /// No description provided for @backupHeroBody.
  ///
  /// In en, this message translates to:
  /// **'A backup is one locked file with all your papers, their text and your settings. Keep it on a memory card, a pen drive or another phone.'**
  String get backupHeroBody;

  /// No description provided for @lastBackupLabel.
  ///
  /// In en, this message translates to:
  /// **'Last backup'**
  String get lastBackupLabel;

  /// No description provided for @lastBackupNever.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get lastBackupNever;

  /// No description provided for @lastBackupSummary.
  ///
  /// In en, this message translates to:
  /// **'{date}, {count, plural, =1{1 paper} other{{count} papers}}'**
  String lastBackupSummary(String date, int count);

  /// No description provided for @papersNotBackedUp.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 paper is not backed up yet} other{{count} papers are not backed up yet}}'**
  String papersNotBackedUp(int count);

  /// No description provided for @allPapersBackedUp.
  ///
  /// In en, this message translates to:
  /// **'All papers are backed up'**
  String get allPapersBackedUp;

  /// No description provided for @lastBackupShortSub.
  ///
  /// In en, this message translates to:
  /// **'Last backup {date}. {count} papers not backed up'**
  String lastBackupShortSub(String date, int count);

  /// No description provided for @remindMeEveryMonth.
  ///
  /// In en, this message translates to:
  /// **'Remind me every month'**
  String get remindMeEveryMonth;

  /// No description provided for @backupPasswordWarning.
  ///
  /// In en, this message translates to:
  /// **'You choose a password for the file. Without it nobody can open the backup, and Rosid cannot recover it for you.'**
  String get backupPasswordWarning;

  /// No description provided for @bringFromBackupFile.
  ///
  /// In en, this message translates to:
  /// **'Bring papers from a backup file'**
  String get bringFromBackupFile;

  /// No description provided for @backupReminderBanner.
  ///
  /// In en, this message translates to:
  /// **'Time for a monthly backup. Your papers live only on this phone.'**
  String get backupReminderBanner;

  /// No description provided for @chooseBackupPassword.
  ///
  /// In en, this message translates to:
  /// **'Choose a backup password'**
  String get chooseBackupPassword;

  /// No description provided for @enterBackupPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter backup password'**
  String get enterBackupPassword;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @confirmPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPasswordLabel;

  /// No description provided for @passwordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Use at least 4 characters'**
  String get passwordTooShort;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsDoNotMatch;

  /// No description provided for @backupCreated.
  ///
  /// In en, this message translates to:
  /// **'Backup saved'**
  String get backupCreated;

  /// No description provided for @backupRestored.
  ///
  /// In en, this message translates to:
  /// **'Papers restored from backup'**
  String get backupRestored;

  /// No description provided for @backupWrongPassword.
  ///
  /// In en, this message translates to:
  /// **'Wrong password. Your current papers were not changed.'**
  String get backupWrongPassword;

  /// No description provided for @backupDamagedFile.
  ///
  /// In en, this message translates to:
  /// **'This backup file is damaged or not from Rosid. Your current papers were not changed.'**
  String get backupDamagedFile;

  /// No description provided for @backupFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not complete backup'**
  String get backupFailed;

  /// No description provided for @appLockTitle.
  ///
  /// In en, this message translates to:
  /// **'Unlock Rosid'**
  String get appLockTitle;

  /// No description provided for @appLockEnterPin.
  ///
  /// In en, this message translates to:
  /// **'Enter your PIN'**
  String get appLockEnterPin;

  /// No description provided for @appLockWrongPin.
  ///
  /// In en, this message translates to:
  /// **'Wrong PIN. Try again.'**
  String get appLockWrongPin;

  /// No description provided for @appLockUseFingerprint.
  ///
  /// In en, this message translates to:
  /// **'Use fingerprint'**
  String get appLockUseFingerprint;

  /// No description provided for @appLockSetPinTitle.
  ///
  /// In en, this message translates to:
  /// **'Set a PIN'**
  String get appLockSetPinTitle;

  /// No description provided for @appLockConfirmPinTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm your PIN'**
  String get appLockConfirmPinTitle;

  /// No description provided for @appLockPinMismatch.
  ///
  /// In en, this message translates to:
  /// **'PINs did not match. Try again.'**
  String get appLockPinMismatch;

  /// No description provided for @appLockPinHint.
  ///
  /// In en, this message translates to:
  /// **'4 to 6 digits'**
  String get appLockPinHint;

  /// No description provided for @appLockChangePin.
  ///
  /// In en, this message translates to:
  /// **'Change PIN'**
  String get appLockChangePin;

  /// No description provided for @appLockEnabledSub.
  ///
  /// In en, this message translates to:
  /// **'Locked with fingerprint or PIN'**
  String get appLockEnabledSub;

  /// No description provided for @storageUsedMb.
  ///
  /// In en, this message translates to:
  /// **'{size} on this phone'**
  String storageUsedMb(String size);

  /// No description provided for @namesPeoplePlacesCount.
  ///
  /// In en, this message translates to:
  /// **'{people, plural, =1{1 person} other{{people} people}}, {places, plural, =1{1 place} other{{places} places}}'**
  String namesPeoplePlacesCount(int people, int places);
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
      <String>['bn', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'bn':
      return AppLocalizationsBn();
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
