import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_tr.dart';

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
    Locale('de'),
    Locale('pt'),
    Locale('tr')
  ];

  /// No description provided for @auftragNowText.
  ///
  /// In en, this message translates to:
  /// **'Auftrag Now'**
  String get auftragNowText;

  /// No description provided for @auftragText.
  ///
  /// In en, this message translates to:
  /// **'Auftrag'**
  String get auftragText;

  /// No description provided for @yesText.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yesText;

  /// No description provided for @noText.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get noText;

  /// No description provided for @continueText.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueText;

  /// No description provided for @letsStartText.
  ///
  /// In en, this message translates to:
  /// **'Let\'s Start'**
  String get letsStartText;

  /// No description provided for @select_languageText.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get select_languageText;

  /// No description provided for @noInternetText.
  ///
  /// In en, this message translates to:
  /// **'No internet'**
  String get noInternetText;

  /// No description provided for @onlineText.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get onlineText;

  /// No description provided for @englishText.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get englishText;

  /// No description provided for @jobPostText.
  ///
  /// In en, this message translates to:
  /// **'Job Post'**
  String get jobPostText;

  /// No description provided for @myJobsText.
  ///
  /// In en, this message translates to:
  /// **'My Jobs'**
  String get myJobsText;

  /// No description provided for @germanText.
  ///
  /// In en, this message translates to:
  /// **'German'**
  String get germanText;

  /// No description provided for @portugueseText.
  ///
  /// In en, this message translates to:
  /// **'Portuguese'**
  String get portugueseText;

  /// No description provided for @turkishText.
  ///
  /// In en, this message translates to:
  /// **'Turkish'**
  String get turkishText;

  /// No description provided for @cancelText.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancelText;

  /// No description provided for @cancelledText.
  ///
  /// In en, this message translates to:
  /// **'CANCELLED'**
  String get cancelledText;

  /// No description provided for @lightText.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get lightText;

  /// No description provided for @darkText.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get darkText;

  /// No description provided for @selectThemeText.
  ///
  /// In en, this message translates to:
  /// **'Select Theme'**
  String get selectThemeText;

  /// No description provided for @loginText.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get loginText;

  /// No description provided for @leftText.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get leftText;

  /// No description provided for @logoutText.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logoutText;

  /// No description provided for @registerText.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get registerText;

  /// No description provided for @themeText.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get themeText;

  /// No description provided for @agreeText.
  ///
  /// In en, this message translates to:
  /// **'Agree'**
  String get agreeText;

  /// No description provided for @dated.
  ///
  /// In en, this message translates to:
  /// **'Dated'**
  String get dated;

  /// No description provided for @phoneText.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phoneText;

  /// No description provided for @skipText.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skipText;

  /// No description provided for @allText.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get allText;

  /// No description provided for @chatText.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get chatText;

  /// No description provided for @settingsText.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsText;

  /// No description provided for @languageText.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageText;

  /// No description provided for @inprogressText.
  ///
  /// In en, this message translates to:
  /// **'IN PROGRESS'**
  String get inprogressText;

  /// No description provided for @changeLanguageText.
  ///
  /// In en, this message translates to:
  /// **'Change Language'**
  String get changeLanguageText;

  /// No description provided for @contractCompleted.
  ///
  /// In en, this message translates to:
  /// **'Contract Completed'**
  String get contractCompleted;

  /// No description provided for @contractInProgress.
  ///
  /// In en, this message translates to:
  /// **'Contract in Progress'**
  String get contractInProgress;

  /// No description provided for @createText.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get createText;

  /// No description provided for @signupText.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get signupText;

  /// No description provided for @signInText.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get signInText;

  /// No description provided for @totalJobText.
  ///
  /// In en, this message translates to:
  /// **'Total jobs'**
  String get totalJobText;

  /// No description provided for @loginDesc.
  ///
  /// In en, this message translates to:
  /// **'Please Sign in to Continue'**
  String get loginDesc;

  /// No description provided for @forgotPasswordText.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password'**
  String get forgotPasswordText;

  /// No description provided for @rememberPasswordText.
  ///
  /// In en, this message translates to:
  /// **'Remember Password'**
  String get rememberPasswordText;

  /// No description provided for @incorrectPasswordText.
  ///
  /// In en, this message translates to:
  /// **'Incorrect password'**
  String get incorrectPasswordText;

  /// No description provided for @fullNameAddressText.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullNameAddressText;

  /// No description provided for @emailAddressText.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get emailAddressText;

  /// No description provided for @emailAddressNotFoundText.
  ///
  /// In en, this message translates to:
  /// **'Email address not found'**
  String get emailAddressNotFoundText;

  /// No description provided for @chatBoxIsEmptyText.
  ///
  /// In en, this message translates to:
  /// **'Chat Box is empty'**
  String get chatBoxIsEmptyText;

  /// No description provided for @notificationIsEmptyDesc.
  ///
  /// In en, this message translates to:
  /// **'Please login to see your notifications'**
  String get notificationIsEmptyDesc;

  /// No description provided for @notificationListEmptyText.
  ///
  /// In en, this message translates to:
  /// **'Notification list is empty'**
  String get notificationListEmptyText;

  /// No description provided for @chatBoxIsEmptyDesc.
  ///
  /// In en, this message translates to:
  /// **'You have not started chatting with tradesman yet. Start a chat to get you job done soon.'**
  String get chatBoxIsEmptyDesc;

  /// No description provided for @passwordText.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordText;

  /// No description provided for @currentPasswordText.
  ///
  /// In en, this message translates to:
  /// **'Current Password'**
  String get currentPasswordText;

  /// No description provided for @newPasswordText.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get newPasswordText;

  /// No description provided for @confirmPasswordErrorText.
  ///
  /// In en, this message translates to:
  /// **'Both passwords did not match'**
  String get confirmPasswordErrorText;

  /// No description provided for @successText.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get successText;

  /// No description provided for @updateText.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get updateText;

  /// No description provided for @confirmPasswordText.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPasswordText;

  /// No description provided for @createNewPasswordText.
  ///
  /// In en, this message translates to:
  /// **'Create a new password'**
  String get createNewPasswordText;

  /// No description provided for @passwordUpdatedText.
  ///
  /// In en, this message translates to:
  /// **'Password updated'**
  String get passwordUpdatedText;

  /// No description provided for @manageAccountText.
  ///
  /// In en, this message translates to:
  /// **'Manage account'**
  String get manageAccountText;

  /// No description provided for @managePaswordText.
  ///
  /// In en, this message translates to:
  /// **'Manage password'**
  String get managePaswordText;

  /// No description provided for @deleteAccountText.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get deleteAccountText;

  /// No description provided for @deleteMyAaccountText.
  ///
  /// In en, this message translates to:
  /// **'Delete my account'**
  String get deleteMyAaccountText;

  /// No description provided for @updatePasswordText.
  ///
  /// In en, this message translates to:
  /// **'Update password'**
  String get updatePasswordText;

  /// No description provided for @congratulationsText.
  ///
  /// In en, this message translates to:
  /// **'Congratulations'**
  String get congratulationsText;

  /// No description provided for @painterText.
  ///
  /// In en, this message translates to:
  /// **'Painter'**
  String get painterText;

  /// No description provided for @completedText.
  ///
  /// In en, this message translates to:
  /// **'COMPLETED'**
  String get completedText;

  /// No description provided for @servicesText.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get servicesText;

  /// No description provided for @youGotText.
  ///
  /// In en, this message translates to:
  /// **'You got'**
  String get youGotText;

  /// No description provided for @postaJobText.
  ///
  /// In en, this message translates to:
  /// **'Post a Job'**
  String get postaJobText;

  /// No description provided for @hireNowText.
  ///
  /// In en, this message translates to:
  /// **'Hire Now'**
  String get hireNowText;

  /// No description provided for @acceptedText.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get acceptedText;

  /// No description provided for @rejectedText.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get rejectedText;

  /// No description provided for @acceptText.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get acceptText;

  /// No description provided for @rejectText.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get rejectText;

  /// No description provided for @activeText.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get activeText;

  /// No description provided for @accountText.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get accountText;

  /// No description provided for @galleryText.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get galleryText;

  /// No description provided for @cameraText.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get cameraText;

  /// No description provided for @helpText.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get helpText;

  /// No description provided for @postJobText.
  ///
  /// In en, this message translates to:
  /// **'Post Job'**
  String get postJobText;

  /// No description provided for @noJobsText.
  ///
  /// In en, this message translates to:
  /// **'No Jobs'**
  String get noJobsText;

  /// No description provided for @todayText.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get todayText;

  /// No description provided for @yesterdayText.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterdayText;

  /// No description provided for @postedAtText.
  ///
  /// In en, this message translates to:
  /// **'Posted at'**
  String get postedAtText;

  /// No description provided for @passwodisWrongText.
  ///
  /// In en, this message translates to:
  /// **'Password is wrong'**
  String get passwodisWrongText;

  /// No description provided for @generateStrongPasswordText.
  ///
  /// In en, this message translates to:
  /// **'Generate strong password'**
  String get generateStrongPasswordText;

  /// No description provided for @noActiveJobsText.
  ///
  /// In en, this message translates to:
  /// **'No Active Jobs yet'**
  String get noActiveJobsText;

  /// No description provided for @noMaybeLaterText.
  ///
  /// In en, this message translates to:
  /// **'No, Maybe Later'**
  String get noMaybeLaterText;

  /// No description provided for @noInProcessJobsText.
  ///
  /// In en, this message translates to:
  /// **'No In-Process Job yet'**
  String get noInProcessJobsText;

  /// No description provided for @noOpenJobsText.
  ///
  /// In en, this message translates to:
  /// **'No Open Job yet'**
  String get noOpenJobsText;

  /// No description provided for @noCompleteJobsText.
  ///
  /// In en, this message translates to:
  /// **'No Completed Jobs yet'**
  String get noCompleteJobsText;

  /// No description provided for @jobCompletedText.
  ///
  /// In en, this message translates to:
  /// **'Job Completed'**
  String get jobCompletedText;

  /// No description provided for @noCancelJobsText.
  ///
  /// In en, this message translates to:
  /// **'No Cancelled Jobs yet'**
  String get noCancelJobsText;

  /// No description provided for @showMoreText.
  ///
  /// In en, this message translates to:
  /// **'Show More'**
  String get showMoreText;

  /// No description provided for @showLessText.
  ///
  /// In en, this message translates to:
  /// **'Show Less'**
  String get showLessText;

  /// No description provided for @noPortfolioFoundText.
  ///
  /// In en, this message translates to:
  /// **'No Portfolio Found!'**
  String get noPortfolioFoundText;

  /// No description provided for @noReviewFoundText.
  ///
  /// In en, this message translates to:
  /// **'No Review Found!'**
  String get noReviewFoundText;

  /// No description provided for @noRequestsFoundText.
  ///
  /// In en, this message translates to:
  /// **'No Requests Found!'**
  String get noRequestsFoundText;

  /// No description provided for @noDataFoundText.
  ///
  /// In en, this message translates to:
  /// **'No Data Found!'**
  String get noDataFoundText;

  /// No description provided for @noTradesmenText.
  ///
  /// In en, this message translates to:
  /// **'No Tradesmen Found!'**
  String get noTradesmenText;

  /// No description provided for @profileText.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileText;

  /// No description provided for @recommendationsText.
  ///
  /// In en, this message translates to:
  /// **'Recommendations'**
  String get recommendationsText;

  /// No description provided for @assignmentText.
  ///
  /// In en, this message translates to:
  /// **'Assignment'**
  String get assignmentText;

  /// No description provided for @recommendedCraftsmenText.
  ///
  /// In en, this message translates to:
  /// **'Recommended Craftsmen/Agencies'**
  String get recommendedCraftsmenText;

  /// No description provided for @getAnswersText.
  ///
  /// In en, this message translates to:
  /// **'Get Answers'**
  String get getAnswersText;

  /// No description provided for @startConversationText.
  ///
  /// In en, this message translates to:
  /// **'Start\nConversation'**
  String get startConversationText;

  /// No description provided for @sendRequestText.
  ///
  /// In en, this message translates to:
  /// **'Send Request'**
  String get sendRequestText;

  /// No description provided for @requestRejectedText.
  ///
  /// In en, this message translates to:
  /// **'Request Rejected'**
  String get requestRejectedText;

  /// No description provided for @moreCraftmenText.
  ///
  /// In en, this message translates to:
  /// **'more craftsmen.'**
  String get moreCraftmenText;

  /// No description provided for @backText.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get backText;

  /// No description provided for @aboutText.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get aboutText;

  /// No description provided for @photosText.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get photosText;

  /// No description provided for @notificationSetupErrorText.
  ///
  /// In en, this message translates to:
  /// **'Notification Setup Error'**
  String get notificationSetupErrorText;

  /// No description provided for @enterCodeText.
  ///
  /// In en, this message translates to:
  /// **'Enter Code'**
  String get enterCodeText;

  /// No description provided for @pleaseVerifyText.
  ///
  /// In en, this message translates to:
  /// **'Please verify'**
  String get pleaseVerifyText;

  /// No description provided for @failedText.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get failedText;

  /// No description provided for @tryAgainText.
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get tryAgainText;

  /// No description provided for @cancelJobText.
  ///
  /// In en, this message translates to:
  /// **'Cancel Job'**
  String get cancelJobText;

  /// No description provided for @removeJobText.
  ///
  /// In en, this message translates to:
  /// **'Remove Job'**
  String get removeJobText;

  /// No description provided for @agencyText.
  ///
  /// In en, this message translates to:
  /// **'Agency'**
  String get agencyText;

  /// No description provided for @profileImageUpdatedText.
  ///
  /// In en, this message translates to:
  /// **'Profile image has been updated'**
  String get profileImageUpdatedText;

  /// No description provided for @pleaseEnterValidEmailText.
  ///
  /// In en, this message translates to:
  /// **'Please enter valid email!'**
  String get pleaseEnterValidEmailText;

  /// No description provided for @pleaseSelectSeviceText.
  ///
  /// In en, this message translates to:
  /// **'Please select service!'**
  String get pleaseSelectSeviceText;

  /// No description provided for @pleaseEntercurrentPasswordText.
  ///
  /// In en, this message translates to:
  /// **'Please enter current password'**
  String get pleaseEntercurrentPasswordText;

  /// No description provided for @overviewText.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get overviewText;

  /// No description provided for @detailsText.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get detailsText;

  /// No description provided for @saveText.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get saveText;

  /// No description provided for @tradesman.
  ///
  /// In en, this message translates to:
  /// **'Tradesman'**
  String get tradesman;

  /// No description provided for @restartText.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get restartText;

  /// No description provided for @jobDetailText.
  ///
  /// In en, this message translates to:
  /// **'Job Detail'**
  String get jobDetailText;

  /// No description provided for @resultsFoundText.
  ///
  /// In en, this message translates to:
  /// **'results found'**
  String get resultsFoundText;

  /// No description provided for @unFinishedJobText.
  ///
  /// In en, this message translates to:
  /// **'Unfinished Job'**
  String get unFinishedJobText;

  /// No description provided for @searchYourLocationText.
  ///
  /// In en, this message translates to:
  /// **'Search your location'**
  String get searchYourLocationText;

  /// No description provided for @pleaseVerifyYourEmailText.
  ///
  /// In en, this message translates to:
  /// **'Please verify your email'**
  String get pleaseVerifyYourEmailText;

  /// No description provided for @requestUpto10TradesmenText.
  ///
  /// In en, this message translates to:
  /// **'Request upto 10 Tradesmen'**
  String get requestUpto10TradesmenText;

  /// No description provided for @dataNotFoundText.
  ///
  /// In en, this message translates to:
  /// **'Data Not Found'**
  String get dataNotFoundText;

  /// No description provided for @photosNotFoundText.
  ///
  /// In en, this message translates to:
  /// **'Photos Not Found'**
  String get photosNotFoundText;

  /// No description provided for @sendARequestText.
  ///
  /// In en, this message translates to:
  /// **'Send requests to more tradesman'**
  String get sendARequestText;

  /// No description provided for @noPhotosWereUploadText.
  ///
  /// In en, this message translates to:
  /// **'No photos were uploaded!'**
  String get noPhotosWereUploadText;

  /// No description provided for @pleaseLoginToSeeJobsText.
  ///
  /// In en, this message translates to:
  /// **'Please login to see your jobs'**
  String get pleaseLoginToSeeJobsText;

  /// No description provided for @startPostingYourJobsText.
  ///
  /// In en, this message translates to:
  /// **'Start posting your jobs to see them here'**
  String get startPostingYourJobsText;

  /// No description provided for @goodToknowText.
  ///
  /// In en, this message translates to:
  /// **'Good to know'**
  String get goodToknowText;

  /// No description provided for @workForceText.
  ///
  /// In en, this message translates to:
  /// **'WorkForce'**
  String get workForceText;

  /// No description provided for @professionsText.
  ///
  /// In en, this message translates to:
  /// **'Professions'**
  String get professionsText;

  /// No description provided for @portfolioText.
  ///
  /// In en, this message translates to:
  /// **'Portfolio'**
  String get portfolioText;

  /// No description provided for @portfoliosText.
  ///
  /// In en, this message translates to:
  /// **'Portfolios'**
  String get portfoliosText;

  /// No description provided for @descriptionText.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get descriptionText;

  /// No description provided for @blockText.
  ///
  /// In en, this message translates to:
  /// **'Block'**
  String get blockText;

  /// No description provided for @submitText.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submitText;

  /// No description provided for @unblockText.
  ///
  /// In en, this message translates to:
  /// **'Unblock'**
  String get unblockText;

  /// No description provided for @jobPostedat.
  ///
  /// In en, this message translates to:
  /// **'Job posted at'**
  String get jobPostedat;

  /// No description provided for @jobDescriptionText.
  ///
  /// In en, this message translates to:
  /// **'Job Description'**
  String get jobDescriptionText;

  /// No description provided for @accountSuspendedMessage.
  ///
  /// In en, this message translates to:
  /// **'Account Suspended'**
  String get accountSuspendedMessage;

  /// No description provided for @jobTitleHintText.
  ///
  /// In en, this message translates to:
  /// **'I need...'**
  String get jobTitleHintText;

  /// No description provided for @accountBlockedMessage.
  ///
  /// In en, this message translates to:
  /// **'Your account has been blocked by admin'**
  String get accountBlockedMessage;

  /// No description provided for @accountBlockedDesc.
  ///
  /// In en, this message translates to:
  /// **'Your account has been suspended due to a violation of our terms of service. If you believe this is a mistake, please contact our support team.'**
  String get accountBlockedDesc;

  /// No description provided for @jobTitleDescText.
  ///
  /// In en, this message translates to:
  /// **'Mention your work briefly, so that may help us find the best matched opportunities for you.'**
  String get jobTitleDescText;

  /// No description provided for @itSeemsYouAreNotLoginText.
  ///
  /// In en, this message translates to:
  /// **'It seems you\'re not logged in. Log in to post a job.'**
  String get itSeemsYouAreNotLoginText;

  /// No description provided for @nextText.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get nextText;

  /// No description provided for @exploreRecommendedTradesmenText.
  ///
  /// In en, this message translates to:
  /// **'Explore Recommended Tradesmen'**
  String get exploreRecommendedTradesmenText;

  /// No description provided for @pleaseLoginToSeeChatsText.
  ///
  /// In en, this message translates to:
  /// **'Please login to see your chats'**
  String get pleaseLoginToSeeChatsText;

  /// No description provided for @viewPostedJobsText.
  ///
  /// In en, this message translates to:
  /// **'View Posted Jobs'**
  String get viewPostedJobsText;

  /// No description provided for @leaveJobText.
  ///
  /// In en, this message translates to:
  /// **'Leave job'**
  String get leaveJobText;

  /// No description provided for @jobTitleText.
  ///
  /// In en, this message translates to:
  /// **'Job Title'**
  String get jobTitleText;

  /// No description provided for @aboutThisCompanyText.
  ///
  /// In en, this message translates to:
  /// **'About this Company'**
  String get aboutThisCompanyText;

  /// No description provided for @termsAndConditionText.
  ///
  /// In en, this message translates to:
  /// **'Terms And Conditions'**
  String get termsAndConditionText;

  /// No description provided for @infoText.
  ///
  /// In en, this message translates to:
  /// **'Info'**
  String get infoText;

  /// No description provided for @inProcessText.
  ///
  /// In en, this message translates to:
  /// **'In Process'**
  String get inProcessText;

  /// No description provided for @openText.
  ///
  /// In en, this message translates to:
  /// **'OPEN'**
  String get openText;

  /// No description provided for @notificationsText.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsText;

  /// No description provided for @notificationText.
  ///
  /// In en, this message translates to:
  /// **'Notification'**
  String get notificationText;

  /// No description provided for @contactInformationText.
  ///
  /// In en, this message translates to:
  /// **'Contact Information'**
  String get contactInformationText;

  /// No description provided for @legalGuidelinesText.
  ///
  /// In en, this message translates to:
  /// **'Legal Guidelines'**
  String get legalGuidelinesText;

  /// No description provided for @dataSafeguardsText.
  ///
  /// In en, this message translates to:
  /// **'Data Safeguards'**
  String get dataSafeguardsText;

  /// No description provided for @cookieManagementText.
  ///
  /// In en, this message translates to:
  /// **'Cookie Management'**
  String get cookieManagementText;

  /// No description provided for @supportCenterText.
  ///
  /// In en, this message translates to:
  /// **'Support Center'**
  String get supportCenterText;

  /// No description provided for @contactText.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get contactText;

  /// No description provided for @memberSinceText.
  ///
  /// In en, this message translates to:
  /// **'Member Since'**
  String get memberSinceText;

  /// No description provided for @endingOrderPageHeadText.
  ///
  /// In en, this message translates to:
  /// **'Why are you canceling this job?'**
  String get endingOrderPageHeadText;

  /// No description provided for @endingOrderPageDescText.
  ///
  /// In en, this message translates to:
  /// **'You will no longer receive applications from tradesmen on this job'**
  String get endingOrderPageDescText;

  /// No description provided for @jobhasRemovedText.
  ///
  /// In en, this message translates to:
  /// **'Your job has been removed successfully'**
  String get jobhasRemovedText;

  /// No description provided for @jobhasRemovedandNoActiveText.
  ///
  /// In en, this message translates to:
  /// **'This job has been cancelled and no longer active.'**
  String get jobhasRemovedandNoActiveText;

  /// No description provided for @somethingWentWrongText.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong!'**
  String get somethingWentWrongText;

  /// No description provided for @messageFailedToSendText.
  ///
  /// In en, this message translates to:
  /// **'Message failed to send'**
  String get messageFailedToSendText;

  /// No description provided for @youHaveReachedtoLlimitText.
  ///
  /// In en, this message translates to:
  /// **'You have reached to limit!'**
  String get youHaveReachedtoLlimitText;

  /// No description provided for @somethingWentWrongWhileRemovingJobText.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong while removing job!'**
  String get somethingWentWrongWhileRemovingJobText;

  /// No description provided for @somethingWentWrongGettingResultsText.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong while getting results!'**
  String get somethingWentWrongGettingResultsText;

  /// No description provided for @somethingWentWrongwhilePickImagesText.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong while picking images!'**
  String get somethingWentWrongwhilePickImagesText;

  /// No description provided for @somethingWentWrongwhilePickImageText.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong while picking image!'**
  String get somethingWentWrongwhilePickImageText;

  /// No description provided for @somethingWentWrongwhileLoadingPortfolio.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong while loading portfolio!'**
  String get somethingWentWrongwhileLoadingPortfolio;

  /// No description provided for @somethingWentWrongwhileLoadingReviews.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong while loading reviews!'**
  String get somethingWentWrongwhileLoadingReviews;

  /// No description provided for @pickTheBestAndStartWorkText.
  ///
  /// In en, this message translates to:
  /// **'tradesman requests! Let’s pick the best and start work'**
  String get pickTheBestAndStartWorkText;

  /// No description provided for @wrongPinText.
  ///
  /// In en, this message translates to:
  /// **'You entered the wrong PIN code!'**
  String get wrongPinText;

  /// No description provided for @endOrderReason1.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t find any suitable tradesman.'**
  String get endOrderReason1;

  /// No description provided for @endOrderReason2.
  ///
  /// In en, this message translates to:
  /// **'Found someone outside the platform.'**
  String get endOrderReason2;

  /// No description provided for @endOrderReason3.
  ///
  /// In en, this message translates to:
  /// **'Job is no longer needed.'**
  String get endOrderReason3;

  /// No description provided for @endOrderReason4.
  ///
  /// In en, this message translates to:
  /// **'Posted the job by mistake.'**
  String get endOrderReason4;

  /// No description provided for @endOrderReason5.
  ///
  /// In en, this message translates to:
  /// **'Changed the job requirements.'**
  String get endOrderReason5;

  /// No description provided for @endOrderReason6.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get endOrderReason6;

  /// No description provided for @otherReasonHintText.
  ///
  /// In en, this message translates to:
  /// **'Please describe your reason'**
  String get otherReasonHintText;

  /// No description provided for @otherReasonRequiredText.
  ///
  /// In en, this message translates to:
  /// **'Please write your reason'**
  String get otherReasonRequiredText;

  /// No description provided for @nameMustbeAtleastText.
  ///
  /// In en, this message translates to:
  /// **'Name must be at least 4 characters'**
  String get nameMustbeAtleastText;

  /// No description provided for @passwordhasbeenupdatedText.
  ///
  /// In en, this message translates to:
  /// **'Your password has been updated.'**
  String get passwordhasbeenupdatedText;

  /// No description provided for @selectServiceHeadingText.
  ///
  /// In en, this message translates to:
  /// **'What kind of job is it?'**
  String get selectServiceHeadingText;

  /// No description provided for @selectServiceDescText.
  ///
  /// In en, this message translates to:
  /// **'Find and hire certified tradesmen in your area for the services your need.'**
  String get selectServiceDescText;

  /// No description provided for @moreThanText.
  ///
  /// In en, this message translates to:
  /// **'More than'**
  String get moreThanText;

  /// No description provided for @independentReviewsText.
  ///
  /// In en, this message translates to:
  /// **'independent reviews.'**
  String get independentReviewsText;

  /// No description provided for @findYourAddressText.
  ///
  /// In en, this message translates to:
  /// **'Find your address'**
  String get findYourAddressText;

  /// No description provided for @reviewsText.
  ///
  /// In en, this message translates to:
  /// **'Reviews'**
  String get reviewsText;

  /// No description provided for @yourAddressText.
  ///
  /// In en, this message translates to:
  /// **'Your Address'**
  String get yourAddressText;

  /// No description provided for @viewOnMapText.
  ///
  /// In en, this message translates to:
  /// **'View on Map'**
  String get viewOnMapText;

  /// No description provided for @cannotBeEmptyText.
  ///
  /// In en, this message translates to:
  /// **'Cannot be empty'**
  String get cannotBeEmptyText;

  /// No description provided for @recommendationScreenHeadingText.
  ///
  /// In en, this message translates to:
  /// **'Discover the top tradesmen near you!'**
  String get recommendationScreenHeadingText;

  /// No description provided for @recommendationScreenDescText.
  ///
  /// In en, this message translates to:
  /// **'Send requests to more tradesman and interested ones will get in touch with you directly.'**
  String get recommendationScreenDescText;

  /// No description provided for @interestedTradesmanText.
  ///
  /// In en, this message translates to:
  /// **'Interested Tradesman'**
  String get interestedTradesmanText;

  /// No description provided for @nointerestedTradesmanText.
  ///
  /// In en, this message translates to:
  /// **'No Interested Tradesman'**
  String get nointerestedTradesmanText;

  /// No description provided for @interestedText.
  ///
  /// In en, this message translates to:
  /// **'Interested'**
  String get interestedText;

  /// No description provided for @writeJobDescriptionText.
  ///
  /// In en, this message translates to:
  /// **'Please write job description!'**
  String get writeJobDescriptionText;

  /// No description provided for @writeJobTitleText.
  ///
  /// In en, this message translates to:
  /// **'Please write job title!'**
  String get writeJobTitleText;

  /// No description provided for @photoShareAgreeText.
  ///
  /// In en, this message translates to:
  /// **'I agree to share my provided images to tradesmen!'**
  String get photoShareAgreeText;

  /// No description provided for @peaseAgreetoSharePhotoText.
  ///
  /// In en, this message translates to:
  /// **'Please confirm to share the images'**
  String get peaseAgreetoSharePhotoText;

  /// No description provided for @recommendationScreenBubbleInfoText1.
  ///
  /// In en, this message translates to:
  /// **'Send your request to 10 tradesmen. If they\naccept it, they will contact you to discuss the\njob.'**
  String get recommendationScreenBubbleInfoText1;

  /// No description provided for @recommendationScreenBubbleInfoText2.
  ///
  /// In en, this message translates to:
  /// **'Let’s find the best craftsmen\nin your area'**
  String get recommendationScreenBubbleInfoText2;

  /// No description provided for @recommendationScreenBubbleInfoText3.
  ///
  /// In en, this message translates to:
  /// **'Let’s find the best craftsmen\nin your area'**
  String get recommendationScreenBubbleInfoText3;

  /// No description provided for @addingPicturesHelpsBetterQuotesText.
  ///
  /// In en, this message translates to:
  /// **'Adding pictures helps tradesmen give better quotes'**
  String get addingPicturesHelpsBetterQuotesText;

  /// No description provided for @howwouldYourateTradesmenText.
  ///
  /// In en, this message translates to:
  /// **'How would you rate the overall experience of tradesman?'**
  String get howwouldYourateTradesmenText;

  /// No description provided for @otpVerificationText.
  ///
  /// In en, this message translates to:
  /// **'OTP Verification'**
  String get otpVerificationText;

  /// No description provided for @resendText.
  ///
  /// In en, this message translates to:
  /// **'Resend'**
  String get resendText;

  /// No description provided for @reportText.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get reportText;

  /// No description provided for @verifytext.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verifytext;

  /// No description provided for @did_not_recieve_codeText.
  ///
  /// In en, this message translates to:
  /// **'I did\'nt recieve a code.'**
  String get did_not_recieve_codeText;

  /// No description provided for @otpVerificationScreentext.
  ///
  /// In en, this message translates to:
  /// **'Enter a verification code we just sent on your email address.'**
  String get otpVerificationScreentext;

  /// No description provided for @createNewPasswordDescText.
  ///
  /// In en, this message translates to:
  /// **'Your new password must be different from previous used password '**
  String get createNewPasswordDescText;

  /// No description provided for @forgotPasswordDescText.
  ///
  /// In en, this message translates to:
  /// **'Don\'t worry! it occurs, Please enter the email address linked with your account.'**
  String get forgotPasswordDescText;

  /// No description provided for @sendCodeText.
  ///
  /// In en, this message translates to:
  /// **'Send Code'**
  String get sendCodeText;

  /// No description provided for @reportSubmittedText.
  ///
  /// In en, this message translates to:
  /// **'Report Submitted'**
  String get reportSubmittedText;

  /// No description provided for @onBoardScreen1Heading.
  ///
  /// In en, this message translates to:
  /// **'Find the Right Help, Fast'**
  String get onBoardScreen1Heading;

  /// No description provided for @onBoardScreen2Heading.
  ///
  /// In en, this message translates to:
  /// **'Your Task, Our Experts'**
  String get onBoardScreen2Heading;

  /// No description provided for @onBoardScreen3Heading.
  ///
  /// In en, this message translates to:
  /// **'Get Your Tasks Done with \nEase'**
  String get onBoardScreen3Heading;

  /// No description provided for @onBoardScreen1Description.
  ///
  /// In en, this message translates to:
  /// **'Post your task and connect with skilled \nprofessionals nearby'**
  String get onBoardScreen1Description;

  /// No description provided for @onBoardScreen2Description.
  ///
  /// In en, this message translates to:
  /// **'From plumbing to painting, find trusted \ncraftsmen for every job'**
  String get onBoardScreen2Description;

  /// No description provided for @onBoardScreen3Description.
  ///
  /// In en, this message translates to:
  /// **'Simply upload, and let skilled professionals \nhandle the rest'**
  String get onBoardScreen3Description;

  /// No description provided for @signupSuccessDialogText.
  ///
  /// In en, this message translates to:
  /// **'You have succesfully registered \nand login.'**
  String get signupSuccessDialogText;

  /// No description provided for @tradesmenJobrequestMessageText.
  ///
  /// In en, this message translates to:
  /// **'I saw your profile and was impressed with your previous work. Would you be interested in helping with my kitchen renovation project?'**
  String get tradesmenJobrequestMessageText;

  /// No description provided for @deleteAccountDescText.
  ///
  /// In en, this message translates to:
  /// **'Deleting your profile will erase all account details, and you won’t be able to log in again.'**
  String get deleteAccountDescText;

  /// No description provided for @orderCompletedDescText.
  ///
  /// In en, this message translates to:
  /// **'Your job is complete, and you’ve done an absolutely fantastic job keep up the amazing work!'**
  String get orderCompletedDescText;

  /// No description provided for @eULAText.
  ///
  /// In en, this message translates to:
  /// **'This Agreement governs the use by the licensee (you) of the AuftragNow application (the Application), which is provided to the users by DMN Technology (hereafter DMN Technology or we). By using this Application, you assert that you have read and agree to this End User License Agreement (hereafter EULA or the Agreement). This EULA forms a legally binding agreement between you and DMN Technology. Please refrain from using this Application if you do not agree with this EULA'**
  String get eULAText;

  /// No description provided for @lisenceText.
  ///
  /// In en, this message translates to:
  /// **'LICENSE DMN Technology grants you a non-exclusive, limited, personal, revocable (in whole or in part) license to use the Application on a single Device, pursuant to this Agreement. You agree not to install, use or run the Application on any device other than a Device, or to enable others to do so. Subject to the limited rights expressly granted herein, DMN Technology reserves all its rights, titles, and interests in and to the Application, including all of its related intellectual property rights. No rights are granted to the User hereunder other than as expressly set forth herein. Although the Application is intended for your personal use only, you are responsible for anyone using the Application through your Device (whether you gave them permission or not), and for ensuring they understand and agree to this Agreement. This Agreement does not allow the Application to exist on more than one Device at a time, and you may not make the Application available over a network where it could be used by multiple Devices or multiple computers at the same time. This Agreement does not grant you any rights to use DMN Technology proprietary interfaces and other intellectual property rights in the design, development, manufacture, licensing or distribution of third-party devices and accessories, or third-party software Applications for use with the Device. The Application and/or Device may not be used for commercial or illegal purposes, in a way that may harm other people, companies, or their properties, or in any unauthorised or improper manner as might be specified from time to time in this Agreement or otherwise. You shall not (enable others to) modify, copy, decompile, reverse engineer, disassemble, attempt to derive the source code of, decrypt, or create derivative works based on the Application, including in particular its source and/or object code, or any part, feature, function, or user interface thereof, without DMN Technology\'s prior written consent (except as and only to the extent any foregoing restriction is prohibited by applicable law or to the extent as may be permitted by licensing terms governing use of open-source components that may be included with the Application). Similarly, you may not host, intercept or emulate any part of the Device or of the Application; You shall not (enable others to) use the Application to store, transmit, access or otherwise use any infringing, libellous, or otherwise unlawful or tortious materials, or to store, transmit, access or otherwise use any materials in violation of third-party rights, in particular privacy and/or intellectual property rights; you recognise that DMN Technology is not in any way responsible for any such use by (others enabled by) you, nor for any harassing, threatening, defamatory, offensive, infringing, or illegal messages or transmissions that you may receive as a result of using the Application and/or the Device; You shall not (enable others to) exploit the Application and/or the Device in any unauthorised way whatsoever or in any way harmful to you, the Application and/or Device or others, including but not limited to, using it to store, transmit, access or otherwise use any viruses, adware, spyware, worms, trojan horses or any other malware or harmful or malicious code, or by trespass or burdening network capacity; You shall not (enable others to) interfere with or disrupt the integrity or performance of the Application, its source and/or object code, or Third-Party Data contained therein; You shall not (enable others to) attempt to gain unauthorised access to the Application, its source and/or object code or its related systems or networks; You shall not remove, circumvent, disable, damage, or otherwise interfere with security-related features of the Device or Application, features that prevent or restrict use or copying of any Content accessible through the Application, features that enforce limitations on the use of the Application, or delete the copyright or other IP rights notices on the Application or Content, or attempt to circumvent any Content filtering techniques we employ, or attempt to access any Content or features of the Application that you are not authorised to access; You shall not (enable others to) modify, rent, lend, lease, sell, resell, license, sublicense, (re)distribute, make available, or create derivative works based on the Application and/or the Device or any part thereof, in any manner; You are solely responsible for the Content accessed through the Application and the consequences thereof. You recognise and agree that any Content is accessed at your own risk. You declare, represent, and warrant that your use of the Application is in compliance with the requirements of any applicable laws and regulations and does not infringe any third-party right, in particular intellectual property rights of third parties, including, but not limited to, copyright and related rights, trademark, patent, trade secret, moral right, privacy right, right of publicity, or any other intellectual property or proprietary right.\n\nUSER-GENERATED CONTENT AND ZERO-TOLERANCE POLICY. The Application may allow Users to post, send, or share Content, including messages, job postings, cover letters, and other communications (\"User-Generated Content\"). DMN Technology has zero tolerance for objectionable Content and abusive behaviour by Users. Objectionable Content includes, without limitation, content that is harassing, threatening, hateful, discriminatory, sexually explicit, illegal, or otherwise abusive. You agree not to post, send, or share any such Content through the Application. Users may report objectionable Content or abusive Users directly within the Application, and may block other Users, which will immediately remove that User\'s Content from your view and notify DMN Technology. DMN Technology will review reports of objectionable Content and act upon such reports, including removing the Content and, where appropriate, ejecting the offending User from the Application, within twenty-four (24) hours of receiving the report. DMN Technology reserves the right, but does not assume the obligation, to review, monitor, remove, or restrict access to any User-Generated Content at its sole discretion, at any time, and for any reason, without notice.\n\nAny Content data file, text, software, music phonographs, audio files, photos, videos, or any other form of audiovisual data displayed by, stored on, accessed, or otherwise used through the Application belongs to the respective Content owners. Such Content may be protected by copyright or other intellectual property laws and treaties and may be subject to terms and conditions of the third party providing such Content. The Application may be used to play back Content so long as such use is limited to the playback of non-copyrighted Content, Content in which the User owns the copyright, or Content that the User is authorised or legally permitted to playback or otherwise use. You must clear all Content or other Third-Party Data, and any other sensitive and/or personal information stored on your Device prior to selling or otherwise transferring your Device. You shall not use the Application and/or Device to engage in or to facilitate any activity that, directly or indirectly, (threatens to) exploit(s) or harm(s) children, nor to facilitate or engage in activity that is fraudulent, false, or misleading. DMN Technology reserves all rights and remedies against any Users who breach these representations and warranties. The Application is licensed to you for use on your Device only in the Designated Countries. At its sole discretion, DMN Technology may make available future updates and/or upgrades to the Application for your Device. The terms and conditions set out in this Agreement shall apply to any software updates and/or upgrades provided by DMN Technology that replace and/or supplement the original Application on your Device, unless such update and/or upgrade is accompanied by a separate license stipulating that its terms will apply, to the extent set out therein. By using the Application, you agree that DMN Technology may automatically download and install updates or upgrades to the Application onto your Device. Except for Essential Updates, you can turn off such automatic updates and/or upgrades in the settings, if applicable.'**
  String get lisenceText;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @submitReportText.
  ///
  /// In en, this message translates to:
  /// **'Submit Report'**
  String get submitReportText;

  /// No description provided for @reviewApplicantsText.
  ///
  /// In en, this message translates to:
  /// **'Review Applicants'**
  String get reviewApplicantsText;

  /// No description provided for @pleaseselectareason.
  ///
  /// In en, this message translates to:
  /// **'Please select a reason'**
  String get pleaseselectareason;

  /// No description provided for @pleasedescribetheissue.
  ///
  /// In en, this message translates to:
  /// **'Please describe the issue'**
  String get pleasedescribetheissue;

  /// No description provided for @chatAndAssignText.
  ///
  /// In en, this message translates to:
  /// **'Chat & Assign'**
  String get chatAndAssignText;

  /// No description provided for @privacyPolicyText.
  ///
  /// In en, this message translates to:
  /// **'This page outlines our policies regarding the collection, use, and disclosure of Personal Information. By choosing to use our Service, you acknowledge that no personal information is collected or saved by us. This Privacy Policy explains our commitment to not collecting or storing your information. The terms used in this Privacy Policy have the same meanings as those in our Terms and Conditions, available through the AuftragNow App unless otherwise defined here.'**
  String get privacyPolicyText;

  /// No description provided for @privacyPolicyHeading1Text.
  ///
  /// In en, this message translates to:
  /// **'Information Collection and Use'**
  String get privacyPolicyHeading1Text;

  /// No description provided for @privacyPolicyHeading2Text.
  ///
  /// In en, this message translates to:
  /// **'Log Data'**
  String get privacyPolicyHeading2Text;

  /// No description provided for @privacyPolicyHeading3Text.
  ///
  /// In en, this message translates to:
  /// **'Cookies'**
  String get privacyPolicyHeading3Text;

  /// No description provided for @privacyPolicyHeading4Text.
  ///
  /// In en, this message translates to:
  /// **'Service Providers'**
  String get privacyPolicyHeading4Text;

  /// No description provided for @privacyPolicyHeading5Text.
  ///
  /// In en, this message translates to:
  /// **'E-mail Contact'**
  String get privacyPolicyHeading5Text;

  /// No description provided for @privacyPolicyHeading6Text.
  ///
  /// In en, this message translates to:
  /// **'Security of Data'**
  String get privacyPolicyHeading6Text;

  /// No description provided for @privacyPolicyHeading7Text.
  ///
  /// In en, this message translates to:
  /// **'Links to Other Sites'**
  String get privacyPolicyHeading7Text;

  /// No description provided for @privacyPolicyHeading8Text.
  ///
  /// In en, this message translates to:
  /// **'Children\'s Privacy'**
  String get privacyPolicyHeading8Text;

  /// No description provided for @privacyPolicyHeading9Text.
  ///
  /// In en, this message translates to:
  /// **'Updating This Privacy Policy'**
  String get privacyPolicyHeading9Text;

  /// No description provided for @privacyPolicyHeading10Text.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get privacyPolicyHeading10Text;

  /// No description provided for @privacyPolicyPoint1Text.
  ///
  /// In en, this message translates to:
  /// **'Our Service does not collect any personal information from its users. Therefore, we do not use or require any personal information for the use of our Service.'**
  String get privacyPolicyPoint1Text;

  /// No description provided for @privacyPolicyPoint2Text.
  ///
  /// In en, this message translates to:
  /// **'We do not collect Log Data. Users can access and use our Service without concerns of their data being logged or stored.'**
  String get privacyPolicyPoint2Text;

  /// No description provided for @privacyPolicyPoint3Text.
  ///
  /// In en, this message translates to:
  /// **'Our app does not use cookies directly. Since no personal information is collected, there are no cookies sent or stored on your device related to our Service.'**
  String get privacyPolicyPoint3Text;

  /// No description provided for @privacyPolicyPoint4Text.
  ///
  /// In en, this message translates to:
  /// **'We do not employ third-party companies or individuals for our Service. Therefore, there is no sharing, accessing, or use of your personal information by any third parties.'**
  String get privacyPolicyPoint4Text;

  /// No description provided for @privacyPolicyPoint5Text.
  ///
  /// In en, this message translates to:
  /// **'If you contact us via e-mail, we do not retain any personal data provided in your emails. Communication is solely for addressing your inquiries or feedback.'**
  String get privacyPolicyPoint5Text;

  /// No description provided for @privacyPolicyPoint6Text.
  ///
  /// In en, this message translates to:
  /// **'Since we do not collect any personal information, there are no risks associated with the security of your data in relation to our Service.'**
  String get privacyPolicyPoint6Text;

  /// No description provided for @privacyPolicyPoint7Text.
  ///
  /// In en, this message translates to:
  /// **'Our Service may contain links to other sites that are not operated by us. We advise you to review the Privacy Policy of these websites as we do not control and are not responsible for any content, privacy policies, or practices of any third-party sites or services.'**
  String get privacyPolicyPoint7Text;

  /// No description provided for @privacyPolicyPoint8Text.
  ///
  /// In en, this message translates to:
  /// **'Our Service does not target or collect information from anyone under the age of 15, as no personal information is collected from any user.'**
  String get privacyPolicyPoint8Text;

  /// No description provided for @privacyPolicyPoint9Text.
  ///
  /// In en, this message translates to:
  /// **'This Privacy Policy may be updated periodically to reflect any changes to our practices concerning the non-collection of personal information. We encourage you to review this page periodically for any updates.'**
  String get privacyPolicyPoint9Text;

  /// No description provided for @privacyPolicyPoint10Text.
  ///
  /// In en, this message translates to:
  /// **'If you have any questions or suggestions about our Privacy Policy, please do not hesitate to contact us at info@auftragnow.com'**
  String get privacyPolicyPoint10Text;

  /// No description provided for @thisQuestionIsCompulsToAnsText.
  ///
  /// In en, this message translates to:
  /// **'This question is compulsory to answer'**
  String get thisQuestionIsCompulsToAnsText;

  /// No description provided for @toMore10TradesmenText.
  ///
  /// In en, this message translates to:
  /// **'to more 10 tradesmen to get additional answers'**
  String get toMore10TradesmenText;

  /// No description provided for @toMore9TradesmenText.
  ///
  /// In en, this message translates to:
  /// **'to more 9 tradesmen to get additional answers'**
  String get toMore9TradesmenText;

  /// No description provided for @toMore8TradesmenText.
  ///
  /// In en, this message translates to:
  /// **'to more 8 tradesmen to get additional answers'**
  String get toMore8TradesmenText;

  /// No description provided for @toMore7TradesmenText.
  ///
  /// In en, this message translates to:
  /// **'to more 7 tradesmen to get additional answers'**
  String get toMore7TradesmenText;

  /// No description provided for @toMore6TradesmenText.
  ///
  /// In en, this message translates to:
  /// **'to more 6 tradesmen to get additional answers'**
  String get toMore6TradesmenText;

  /// No description provided for @toMore5TradesmenText.
  ///
  /// In en, this message translates to:
  /// **'to more 5 tradesmen to get additional answers'**
  String get toMore5TradesmenText;

  /// No description provided for @toMore4TradesmenText.
  ///
  /// In en, this message translates to:
  /// **'to more 4 tradesmen to get additional answers'**
  String get toMore4TradesmenText;

  /// No description provided for @toMore3TradesmenText.
  ///
  /// In en, this message translates to:
  /// **'to more 3 tradesmen to get additional answers'**
  String get toMore3TradesmenText;

  /// No description provided for @toMore2TradesmenText.
  ///
  /// In en, this message translates to:
  /// **'to more 2 tradesmen to get additional answers'**
  String get toMore2TradesmenText;

  /// No description provided for @toMore1TradesmenText.
  ///
  /// In en, this message translates to:
  /// **'to more 1 tradesmen to get additional answers'**
  String get toMore1TradesmenText;

  /// No description provided for @toMore0TradesmenText.
  ///
  /// In en, this message translates to:
  /// **'to more 0 tradesmen to get additional answers'**
  String get toMore0TradesmenText;

  /// No description provided for @mapPermissionDeniedDesc.
  ///
  /// In en, this message translates to:
  /// **'Please enable the location service for AuftragNow app in your phone settings'**
  String get mapPermissionDeniedDesc;

  /// No description provided for @messageNotSentText.
  ///
  /// In en, this message translates to:
  /// **'Message not sent'**
  String get messageNotSentText;

  /// No description provided for @eulaHeading.
  ///
  /// In en, this message translates to:
  /// **'End User License Agreement'**
  String get eulaHeading;

  /// No description provided for @loadMoreText.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get loadMoreText;

  /// No description provided for @permissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Permission Denied'**
  String get permissionDenied;

  /// No description provided for @nowText.
  ///
  /// In en, this message translates to:
  /// **'now'**
  String get nowText;

  /// No description provided for @noteText.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get noteText;

  /// No description provided for @recentlyUpdated.
  ///
  /// In en, this message translates to:
  /// **'Recently updated'**
  String get recentlyUpdated;

  /// No description provided for @newest.
  ///
  /// In en, this message translates to:
  /// **'Newest'**
  String get newest;

  /// No description provided for @oldest.
  ///
  /// In en, this message translates to:
  /// **'Oldest'**
  String get oldest;

  /// No description provided for @startContractNowText.
  ///
  /// In en, this message translates to:
  /// **'Start Contract Now'**
  String get startContractNowText;

  /// No description provided for @markAsCompleteText.
  ///
  /// In en, this message translates to:
  /// **'Mark as Complete'**
  String get markAsCompleteText;

  /// No description provided for @jobHasBeenDoneText.
  ///
  /// In en, this message translates to:
  /// **'Job has been done'**
  String get jobHasBeenDoneText;

  /// No description provided for @jobText.
  ///
  /// In en, this message translates to:
  /// **'Job'**
  String get jobText;

  /// No description provided for @areYouSureToCompleteThisContractText.
  ///
  /// In en, this message translates to:
  /// **'Are you sure to complete this contract?'**
  String get areYouSureToCompleteThisContractText;

  /// No description provided for @areYouSureToStartThisContractText.
  ///
  /// In en, this message translates to:
  /// **'Are you sure to Start this contract?'**
  String get areYouSureToStartThisContractText;

  /// No description provided for @jobhasbeenCompletedText.
  ///
  /// In en, this message translates to:
  /// **'Job has been completed!'**
  String get jobhasbeenCompletedText;

  /// No description provided for @yourJobstartedActiveNowActiveText.
  ///
  /// In en, this message translates to:
  /// **'Your job is started and active now'**
  String get yourJobstartedActiveNowActiveText;

  /// No description provided for @chatIsClosedText.
  ///
  /// In en, this message translates to:
  /// **'Chat is closed'**
  String get chatIsClosedText;

  /// No description provided for @taptoStartConversationText.
  ///
  /// In en, this message translates to:
  /// **'Tap to start conversation'**
  String get taptoStartConversationText;

  /// No description provided for @jobTitleMustBeAtLeast.
  ///
  /// In en, this message translates to:
  /// **'Job title must be atleast 4 characters'**
  String get jobTitleMustBeAtLeast;

  /// No description provided for @goBackText.
  ///
  /// In en, this message translates to:
  /// **'Go Back'**
  String get goBackText;

  /// No description provided for @goToSettingsText.
  ///
  /// In en, this message translates to:
  /// **'Go to settings'**
  String get goToSettingsText;

  /// No description provided for @emailUsText.
  ///
  /// In en, this message translates to:
  /// **'Email us'**
  String get emailUsText;

  /// No description provided for @needHelpText.
  ///
  /// In en, this message translates to:
  /// **'Need Help'**
  String get needHelpText;

  /// No description provided for @notNowText.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get notNowText;

  /// No description provided for @checkAgainText.
  ///
  /// In en, this message translates to:
  /// **'Check again'**
  String get checkAgainText;

  /// No description provided for @blockedonText.
  ///
  /// In en, this message translates to:
  /// **'Blocked on'**
  String get blockedonText;

  /// No description provided for @taptounblock.
  ///
  /// In en, this message translates to:
  /// **'Tap to unblock'**
  String get taptounblock;

  /// No description provided for @enable2FAText.
  ///
  /// In en, this message translates to:
  /// **'Enable 2FA Verification'**
  String get enable2FAText;

  /// No description provided for @disable2FAText.
  ///
  /// In en, this message translates to:
  /// **'Disable 2FA Verification'**
  String get disable2FAText;

  /// No description provided for @youareuptodateText.
  ///
  /// In en, this message translates to:
  /// **'You are up to date'**
  String get youareuptodateText;

  /// No description provided for @updateAvailableText.
  ///
  /// In en, this message translates to:
  /// **'Update Available!'**
  String get updateAvailableText;

  /// No description provided for @checkingForUpdates.
  ///
  /// In en, this message translates to:
  /// **'Checking for updates...'**
  String get checkingForUpdates;

  /// No description provided for @alreadyHaveAnAccountText.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get alreadyHaveAnAccountText;

  /// No description provided for @userUnblockedText.
  ///
  /// In en, this message translates to:
  /// **'User unblocked'**
  String get userUnblockedText;

  /// No description provided for @tellUsMore.
  ///
  /// In en, this message translates to:
  /// **'Tell us more...'**
  String get tellUsMore;

  /// No description provided for @expiresInText.
  ///
  /// In en, this message translates to:
  /// **'Expires in'**
  String get expiresInText;

  /// No description provided for @updateNowText.
  ///
  /// In en, this message translates to:
  /// **'Update Now'**
  String get updateNowText;

  /// No description provided for @disclaimerInPickImageText.
  ///
  /// In en, this message translates to:
  /// **'Disclaimer: any legal action can be taken against the user if the photos uploaded are against our terms of service.'**
  String get disclaimerInPickImageText;

  /// No description provided for @updateAppDesc1.
  ///
  /// In en, this message translates to:
  /// **'A new version of AuftragNow is available. Update now to enjoy the latest features and improvements.'**
  String get updateAppDesc1;

  /// No description provided for @updateAppDesc2.
  ///
  /// In en, this message translates to:
  /// **'You are using the latest version of AuftragNow. No update is required at this time.'**
  String get updateAppDesc2;

  /// No description provided for @pleaseagreeToOurTermsAndConditionsText.
  ///
  /// In en, this message translates to:
  /// **'Please agree to our terms and conditions'**
  String get pleaseagreeToOurTermsAndConditionsText;

  /// No description provided for @atLeast8CharactersText.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters'**
  String get atLeast8CharactersText;

  /// No description provided for @whyareyoublockinghim.
  ///
  /// In en, this message translates to:
  /// **'Why are you blocking him?'**
  String get whyareyoublockinghim;

  /// No description provided for @whyareyoureportinghim.
  ///
  /// In en, this message translates to:
  /// **'Why are you reporting him?'**
  String get whyareyoureportinghim;

  /// No description provided for @lowercaseText.
  ///
  /// In en, this message translates to:
  /// **'lowercase'**
  String get lowercaseText;

  /// No description provided for @uppercaseText.
  ///
  /// In en, this message translates to:
  /// **'uppercase'**
  String get uppercaseText;

  /// No description provided for @specialSymbolsText.
  ///
  /// In en, this message translates to:
  /// **'special symbols'**
  String get specialSymbolsText;

  /// No description provided for @numbersText.
  ///
  /// In en, this message translates to:
  /// **'Numbers'**
  String get numbersText;

  /// No description provided for @pleaseEnterYourEmailText.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email'**
  String get pleaseEnterYourEmailText;

  /// No description provided for @reachOutToUsText.
  ///
  /// In en, this message translates to:
  /// **'Reach out to us'**
  String get reachOutToUsText;

  /// No description provided for @reachOutToUsdesc.
  ///
  /// In en, this message translates to:
  /// **'We\'re available to answer your questions and support you'**
  String get reachOutToUsdesc;

  /// No description provided for @emailCannotBeEmptyText.
  ///
  /// In en, this message translates to:
  /// **'Email cannot be empty'**
  String get emailCannotBeEmptyText;

  /// No description provided for @newUserText.
  ///
  /// In en, this message translates to:
  /// **'New user'**
  String get newUserText;

  /// No description provided for @userText.
  ///
  /// In en, this message translates to:
  /// **'user'**
  String get userText;

  /// No description provided for @blockusersText.
  ///
  /// In en, this message translates to:
  /// **'Blocked Users'**
  String get blockusersText;

  /// No description provided for @unBlockMsg.
  ///
  /// In en, this message translates to:
  /// **'They will be able to message you and see your content again.'**
  String get unBlockMsg;

  /// No description provided for @blocktradesmanwouldnotbeableto.
  ///
  /// In en, this message translates to:
  /// **'Blocked tradesman would not be able to see your posted content.'**
  String get blocktradesmanwouldnotbeableto;

  /// No description provided for @blockedbyUser.
  ///
  /// In en, this message translates to:
  /// **'You have been blocked by the tradesman.'**
  String get blockedbyUser;

  /// No description provided for @youCanNowLoginText.
  ///
  /// In en, this message translates to:
  /// **'You can now login!'**
  String get youCanNowLoginText;

  /// No description provided for @bycreatingaccountyouAgreetoourText.
  ///
  /// In en, this message translates to:
  /// **'By creating an account, you agree to our'**
  String get bycreatingaccountyouAgreetoourText;

  /// No description provided for @youhavebeenblockedbyUser.
  ///
  /// In en, this message translates to:
  /// **'You have been blocked by user'**
  String get youhavebeenblockedbyUser;

  /// No description provided for @youhaveBlockedTheUser.
  ///
  /// In en, this message translates to:
  /// **'You have blocked this user'**
  String get youhaveBlockedTheUser;

  /// No description provided for @tapToUnblock.
  ///
  /// In en, this message translates to:
  /// **'Tap to Unblock'**
  String get tapToUnblock;

  /// No description provided for @andText.
  ///
  /// In en, this message translates to:
  /// **'and'**
  String get andText;

  /// No description provided for @passwordCannotBeLessthan8charactersText.
  ///
  /// In en, this message translates to:
  /// **'Password cannot be less than 8 characters'**
  String get passwordCannotBeLessthan8charactersText;

  /// No description provided for @nameCannotBeEmptyText.
  ///
  /// In en, this message translates to:
  /// **'Name cannot be empty'**
  String get nameCannotBeEmptyText;

  /// No description provided for @phoneCannotBeEmptyText.
  ///
  /// In en, this message translates to:
  /// **'Phone cannot be empty'**
  String get phoneCannotBeEmptyText;

  /// No description provided for @passwordCannotBeEmptyText.
  ///
  /// In en, this message translates to:
  /// **'Password cannot be empty'**
  String get passwordCannotBeEmptyText;

  /// No description provided for @youhavenotblockeduser.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t blocked any users yet.'**
  String get youhavenotblockeduser;

  /// No description provided for @confirmPasswordCannotBeEmptyText.
  ///
  /// In en, this message translates to:
  /// **'Confirm password cannot be empty'**
  String get confirmPasswordCannotBeEmptyText;

  /// No description provided for @pleaseEnterValidPhoneText.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid phone'**
  String get pleaseEnterValidPhoneText;

  /// No description provided for @pleaseFollowPasswordRulesText.
  ///
  /// In en, this message translates to:
  /// **'Please follow password rules'**
  String get pleaseFollowPasswordRulesText;

  /// No description provided for @passwordDoNotMatchText.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordDoNotMatchText;

  /// No description provided for @typeaMessageText.
  ///
  /// In en, this message translates to:
  /// **'Type a message...'**
  String get typeaMessageText;

  /// No description provided for @howyourExperiencewithtradesman.
  ///
  /// In en, this message translates to:
  /// **'How has your experience been with the tradesman?'**
  String get howyourExperiencewithtradesman;

  /// No description provided for @canYoutellusMore.
  ///
  /// In en, this message translates to:
  /// **'Can you tell us more?'**
  String get canYoutellusMore;

  /// No description provided for @pleaseExplaininyourownWordsText.
  ///
  /// In en, this message translates to:
  /// **'Please explain in your own words'**
  String get pleaseExplaininyourownWordsText;

  /// No description provided for @reviewCannotbeemptyText.
  ///
  /// In en, this message translates to:
  /// **'Review cannot be empty'**
  String get reviewCannotbeemptyText;

  /// No description provided for @pleaseGiveSomeRatingText.
  ///
  /// In en, this message translates to:
  /// **'Please give some rating'**
  String get pleaseGiveSomeRatingText;

  /// No description provided for @discardChangesText.
  ///
  /// In en, this message translates to:
  /// **'Discard changes!'**
  String get discardChangesText;

  /// No description provided for @areYouSureToEndJobPostingProcessText.
  ///
  /// In en, this message translates to:
  /// **'Are you sure to end job posting process?'**
  String get areYouSureToEndJobPostingProcessText;

  /// No description provided for @stepText.
  ///
  /// In en, this message translates to:
  /// **'Step'**
  String get stepText;

  /// No description provided for @emailText.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailText;

  /// No description provided for @legalText.
  ///
  /// In en, this message translates to:
  /// **'Legal'**
  String get legalText;

  /// No description provided for @retryText.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retryText;

  /// No description provided for @newText.
  ///
  /// In en, this message translates to:
  /// **'new'**
  String get newText;

  /// No description provided for @uploadPhotosText.
  ///
  /// In en, this message translates to:
  /// **'Upload Photos'**
  String get uploadPhotosText;

  /// No description provided for @newNotificationText.
  ///
  /// In en, this message translates to:
  /// **'New Notification'**
  String get newNotificationText;

  /// No description provided for @lastUsedLocationText.
  ///
  /// In en, this message translates to:
  /// **'Last used location'**
  String get lastUsedLocationText;

  /// No description provided for @useCurrentLocation.
  ///
  /// In en, this message translates to:
  /// **'Use current location'**
  String get useCurrentLocation;

  /// No description provided for @tellUsMoreAboutYourNeed.
  ///
  /// In en, this message translates to:
  /// **'Tell us more about your need'**
  String get tellUsMoreAboutYourNeed;

  /// No description provided for @jobhasbeenpostedsuccessfullyText.
  ///
  /// In en, this message translates to:
  /// **'Your job has been posted successfully!'**
  String get jobhasbeenpostedsuccessfullyText;

  /// No description provided for @jobisnowliveandreadyText.
  ///
  /// In en, this message translates to:
  /// **'Your job is now live and ready to attract skilled professionals.'**
  String get jobisnowliveandreadyText;

  /// No description provided for @postingyourJobText.
  ///
  /// In en, this message translates to:
  /// **'Posting your job...'**
  String get postingyourJobText;

  /// No description provided for @dragtomovePinText.
  ///
  /// In en, this message translates to:
  /// **'Drag to move pin to exact location'**
  String get dragtomovePinText;

  /// No description provided for @photosOfConstructionPlansOptional.
  ///
  /// In en, this message translates to:
  /// **'Photos of construction plans (optional)'**
  String get photosOfConstructionPlansOptional;

  /// No description provided for @max15MbFileText.
  ///
  /// In en, this message translates to:
  /// **'Max. 15 files'**
  String get max15MbFileText;

  /// No description provided for @uploadFilesFromGalleryText.
  ///
  /// In en, this message translates to:
  /// **'Upload files from gallery'**
  String get uploadFilesFromGalleryText;

  /// No description provided for @pleaseLoginToSeeprofileText.
  ///
  /// In en, this message translates to:
  /// **'Please login to see your profile'**
  String get pleaseLoginToSeeprofileText;

  /// No description provided for @selectText.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get selectText;

  /// No description provided for @onlyUsersAllowedToLoginText.
  ///
  /// In en, this message translates to:
  /// **'Only users allowed to login'**
  String get onlyUsersAllowedToLoginText;

  /// No description provided for @requestHasSentText.
  ///
  /// In en, this message translates to:
  /// **'Request has sent'**
  String get requestHasSentText;

  /// No description provided for @activeWithinText.
  ///
  /// In en, this message translates to:
  /// **'active within'**
  String get activeWithinText;

  /// No description provided for @activeWithinOfText.
  ///
  /// In en, this message translates to:
  /// **'of'**
  String get activeWithinOfText;

  /// No description provided for @reviewedOnText.
  ///
  /// In en, this message translates to:
  /// **'Reviewed on'**
  String get reviewedOnText;

  /// No description provided for @giveReviewText.
  ///
  /// In en, this message translates to:
  /// **'Give a review'**
  String get giveReviewText;

  /// No description provided for @hiredTradesmanText.
  ///
  /// In en, this message translates to:
  /// **'Hired Tradesman'**
  String get hiredTradesmanText;

  /// No description provided for @seeourPrivacyPlolicyText.
  ///
  /// In en, this message translates to:
  /// **'See our Privacy Policy'**
  String get seeourPrivacyPlolicyText;

  /// No description provided for @youCanAdjustYourNotificationSettingText.
  ///
  /// In en, this message translates to:
  /// **'You can adjust your notification settings anytime.'**
  String get youCanAdjustYourNotificationSettingText;

  /// No description provided for @updatesOnJobsText.
  ///
  /// In en, this message translates to:
  /// **'Updates on Jobs'**
  String get updatesOnJobsText;

  /// No description provided for @markAllAsReadText.
  ///
  /// In en, this message translates to:
  /// **'Mark all as read'**
  String get markAllAsReadText;

  /// No description provided for @nointerestedTradesmanDescriptionText.
  ///
  /// In en, this message translates to:
  /// **'No tradesman has expressed interest in your job yet. You can start a conversation once someone shows interest.'**
  String get nointerestedTradesmanDescriptionText;

  /// No description provided for @chatBoxIsEmptyDescription.
  ///
  /// In en, this message translates to:
  /// **'You have not started chatting with tradesman yet. Start a chat to get you job done soon.'**
  String get chatBoxIsEmptyDescription;

  /// No description provided for @noRecommendedText.
  ///
  /// In en, this message translates to:
  /// **'No recommended'**
  String get noRecommendedText;

  /// No description provided for @youSentRequesttothisTradesmanText.
  ///
  /// In en, this message translates to:
  /// **'You sent a request to this tradesman'**
  String get youSentRequesttothisTradesmanText;

  /// No description provided for @zeroAnswers.
  ///
  /// In en, this message translates to:
  /// **'0 Answers'**
  String get zeroAnswers;

  /// No description provided for @addressText.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get addressText;

  /// No description provided for @postcodeText.
  ///
  /// In en, this message translates to:
  /// **'Postcode'**
  String get postcodeText;

  /// No description provided for @cityText.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get cityText;

  /// No description provided for @okText.
  ///
  /// In en, this message translates to:
  /// **'Ok'**
  String get okText;

  /// No description provided for @countryText.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get countryText;

  /// No description provided for @appliedText.
  ///
  /// In en, this message translates to:
  /// **'Applied'**
  String get appliedText;

  /// No description provided for @therequesthasbeenapproved.
  ///
  /// In en, this message translates to:
  /// **'The request has been accepted, now you can start chat'**
  String get therequesthasbeenapproved;

  /// No description provided for @therequesthasbeendeclined.
  ///
  /// In en, this message translates to:
  /// **'The request has been declined'**
  String get therequesthasbeendeclined;

  /// No description provided for @weakText.
  ///
  /// In en, this message translates to:
  /// **'Weak'**
  String get weakText;

  /// No description provided for @moderateText.
  ///
  /// In en, this message translates to:
  /// **'Moderate'**
  String get moderateText;

  /// No description provided for @goodText.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get goodText;

  /// No description provided for @strongText.
  ///
  /// In en, this message translates to:
  /// **'Strong'**
  String get strongText;

  /// No description provided for @loginRequiredText.
  ///
  /// In en, this message translates to:
  /// **'Login Required'**
  String get loginRequiredText;

  /// No description provided for @pleaseLoginToPostJobDescText.
  ///
  /// In en, this message translates to:
  /// **'You are not logged in. Please log in to post your job. Once logged in, your post will be published.'**
  String get pleaseLoginToPostJobDescText;

  /// No description provided for @customRequestMessageText.
  ///
  /// In en, this message translates to:
  /// **'I saw your profile and was impressed with your previous work. Would you be interested doing this work?'**
  String get customRequestMessageText;

  /// No description provided for @allNotificationsMarkedAsReadText.
  ///
  /// In en, this message translates to:
  /// **'All notifications marked as read'**
  String get allNotificationsMarkedAsReadText;

  /// No description provided for @filesLargerThan2MBSkippedText.
  ///
  /// In en, this message translates to:
  /// **'Files more than 2MB are skipped'**
  String get filesLargerThan2MBSkippedText;

  /// No description provided for @youCanOnlyUploadUpTo.
  ///
  /// In en, this message translates to:
  /// **'you can only upload upto'**
  String get youCanOnlyUploadUpTo;

  /// No description provided for @ximages.
  ///
  /// In en, this message translates to:
  /// **'images'**
  String get ximages;

  /// No description provided for @onlyInfoText.
  ///
  /// In en, this message translates to:
  /// **'Only'**
  String get onlyInfoText;

  /// No description provided for @otpSentText.
  ///
  /// In en, this message translates to:
  /// **'OTP Sent'**
  String get otpSentText;

  /// No description provided for @otpFailedToSentText.
  ///
  /// In en, this message translates to:
  /// **'OTP failed to send'**
  String get otpFailedToSentText;

  /// No description provided for @onlineSnackbarDescText.
  ///
  /// In en, this message translates to:
  /// **'Internet is now back'**
  String get onlineSnackbarDescText;

  /// No description provided for @offlineSnackbarDescText.
  ///
  /// In en, this message translates to:
  /// **'Seems you are out of network connection'**
  String get offlineSnackbarDescText;

  /// No description provided for @imagesCanBeAddMoreText.
  ///
  /// In en, this message translates to:
  /// **'More images can be added'**
  String get imagesCanBeAddMoreText;

  /// No description provided for @searchForServicesText.
  ///
  /// In en, this message translates to:
  /// **'Search for services'**
  String get searchForServicesText;

  /// No description provided for @requestAlreadySentText.
  ///
  /// In en, this message translates to:
  /// **'Request already sent'**
  String get requestAlreadySentText;

  /// No description provided for @phoneNumberCannotbemorethan13digitText.
  ///
  /// In en, this message translates to:
  /// **'Phone number cannot be more than 13 digits'**
  String get phoneNumberCannotbemorethan13digitText;

  /// No description provided for @newUpdateAvailableText.
  ///
  /// In en, this message translates to:
  /// **'New update available'**
  String get newUpdateAvailableText;

  /// No description provided for @newUpdateAvailableDescriptionText.
  ///
  /// In en, this message translates to:
  /// **'A new version of the app is available. Update now to get the latest features and improvements.'**
  String get newUpdateAvailableDescriptionText;

  /// No description provided for @laterText.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get laterText;

  /// No description provided for @tradesmanAcceptedYourRequestText.
  ///
  /// In en, this message translates to:
  /// **'This tradesman accepted your request'**
  String get tradesmanAcceptedYourRequestText;

  /// No description provided for @tooManyAttemptsText.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts'**
  String get tooManyAttemptsText;

  /// No description provided for @tooManyAttemptsDescriptionText.
  ///
  /// In en, this message translates to:
  /// **'You have made too many attempts, Please wait before try again.'**
  String get tooManyAttemptsDescriptionText;

  /// No description provided for @youCanTryAgainNowText.
  ///
  /// In en, this message translates to:
  /// **'You can try again now.'**
  String get youCanTryAgainNowText;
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
      <String>['de', 'en', 'pt', 'tr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'pt':
      return AppLocalizationsPt();
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
