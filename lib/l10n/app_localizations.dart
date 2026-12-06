import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';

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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
    Locale('en'),
    Locale('es'),
    Locale('fr'),
  ];

  /// Label for amounts shown in the UI
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amount;

  /// Generic OK/confirmation label
  ///
  /// In en, this message translates to:
  /// **'Okay'**
  String get okay;

  /// Label for the debit account field
  ///
  /// In en, this message translates to:
  /// **'Debit Account'**
  String get debitAccount;

  /// Label for the credit account field
  ///
  /// In en, this message translates to:
  /// **'Credit Account'**
  String get creditAccount;

  /// Label for free-text remarks
  ///
  /// In en, this message translates to:
  /// **'Remarks'**
  String get remarks;

  /// Label for the start date in a date range
  ///
  /// In en, this message translates to:
  /// **'From Date'**
  String get fromDate;

  /// Hint text shown when the from-date is not selected
  ///
  /// In en, this message translates to:
  /// **'Select From Date'**
  String get selectFromDate;

  /// Label for the end date in a date range
  ///
  /// In en, this message translates to:
  /// **'To Date'**
  String get toDate;

  /// Hint text shown when the to-date is not selected
  ///
  /// In en, this message translates to:
  /// **'Select To Date'**
  String get selectToDate;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get signIn;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get welcome;

  /// No description provided for @forgetPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password'**
  String get forgetPassword;

  /// No description provided for @userId.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get userId;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @invalidUserNameOrPassword.
  ///
  /// In en, this message translates to:
  /// **'Invalid username or password'**
  String get invalidUserNameOrPassword;

  /// No description provided for @chatbotName.
  ///
  /// In en, this message translates to:
  /// **'Document Assistant'**
  String get chatbotName;

  /// No description provided for @chatbotSubtitle.
  ///
  /// In en, this message translates to:
  /// **'On-Device AI Assistant'**
  String get chatbotSubtitle;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @appLocale.
  ///
  /// In en, this message translates to:
  /// **'App Locale'**
  String get appLocale;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @typeOrSpeakHere.
  ///
  /// In en, this message translates to:
  /// **'Type or speak here'**
  String get typeOrSpeakHere;

  /// No description provided for @swipeToCancel.
  ///
  /// In en, this message translates to:
  /// **'Swipe left to cancel'**
  String get swipeToCancel;

  /// No description provided for @holdToRecord.
  ///
  /// In en, this message translates to:
  /// **'Hold to record, release to send'**
  String get holdToRecord;

  /// No description provided for @whoAreYou.
  ///
  /// In en, this message translates to:
  /// **'Who are you?'**
  String get whoAreYou;

  /// No description provided for @whatCanYouDo.
  ///
  /// In en, this message translates to:
  /// **'What can you do?'**
  String get whatCanYouDo;

  /// No description provided for @welcomeText.
  ///
  /// In en, this message translates to:
  /// **'Welcome to the Digital Assistant. How can I help you today?'**
  String get welcomeText;

  /// No description provided for @welcomeHintOne.
  ///
  /// In en, this message translates to:
  /// **'To know who I am, ask or write: \"Who are you?\"'**
  String get welcomeHintOne;

  /// No description provided for @welcomeHintTwo.
  ///
  /// In en, this message translates to:
  /// **'To see what I can do, ask or write: \"What can you do?\"'**
  String get welcomeHintTwo;

  /// No description provided for @welcomeHintThree.
  ///
  /// In en, this message translates to:
  /// **'Or tap the shortcut buttons below.'**
  String get welcomeHintThree;

  /// No description provided for @viewSource.
  ///
  /// In en, this message translates to:
  /// **'View Source'**
  String get viewSource;

  /// No description provided for @citations.
  ///
  /// In en, this message translates to:
  /// **'Citations'**
  String get citations;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @section.
  ///
  /// In en, this message translates to:
  /// **'Section'**
  String get section;

  /// No description provided for @score.
  ///
  /// In en, this message translates to:
  /// **'Score'**
  String get score;

  /// No description provided for @disputeInvoiceTitle.
  ///
  /// In en, this message translates to:
  /// **'Dispute Invoice'**
  String get disputeInvoiceTitle;

  /// No description provided for @referenceLabel.
  ///
  /// In en, this message translates to:
  /// **'Reference'**
  String get referenceLabel;

  /// No description provided for @serviceLabel.
  ///
  /// In en, this message translates to:
  /// **'Service'**
  String get serviceLabel;

  /// No description provided for @statusLabel.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get statusLabel;

  /// No description provided for @dateLabel.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get dateLabel;

  /// No description provided for @detailsLabel.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get detailsLabel;

  /// No description provided for @generatedOnLabel.
  ///
  /// In en, this message translates to:
  /// **'Generated on'**
  String get generatedOnLabel;

  /// No description provided for @downloadSuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Downloaded'**
  String get downloadSuccessTitle;

  /// No description provided for @downloadSuccessMessage.
  ///
  /// In en, this message translates to:
  /// **'Invoice saved to documents'**
  String get downloadSuccessMessage;

  /// No description provided for @downloadFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Download failed'**
  String get downloadFailedTitle;

  /// No description provided for @downloadInvoiceButton.
  ///
  /// In en, this message translates to:
  /// **'Download Invoice'**
  String get downloadInvoiceButton;

  /// Title used on transaction receipt PDFs
  ///
  /// In en, this message translates to:
  /// **'Transaction Receipt'**
  String get transactionReceiptTitle;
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
      <String>['en', 'es', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
