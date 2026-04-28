import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_zh.dart';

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
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ja'),
    Locale('zh')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'CarrotAI'**
  String get appTitle;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @lightMode.
  ///
  /// In en, this message translates to:
  /// **'Light Mode'**
  String get lightMode;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkMode;

  /// No description provided for @systemMode.
  ///
  /// In en, this message translates to:
  /// **'System Mode'**
  String get systemMode;

  /// No description provided for @colorTheme.
  ///
  /// In en, this message translates to:
  /// **'Color Theme'**
  String get colorTheme;

  /// No description provided for @defaultColor.
  ///
  /// In en, this message translates to:
  /// **'Default Color'**
  String get defaultColor;

  /// No description provided for @systemColor.
  ///
  /// In en, this message translates to:
  /// **'System Color'**
  String get systemColor;

  /// No description provided for @customColor.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get customColor;

  /// No description provided for @fontSize.
  ///
  /// In en, this message translates to:
  /// **'Font Size'**
  String get fontSize;

  /// No description provided for @small.
  ///
  /// In en, this message translates to:
  /// **'S'**
  String get small;

  /// No description provided for @medium.
  ///
  /// In en, this message translates to:
  /// **'M'**
  String get medium;

  /// No description provided for @large.
  ///
  /// In en, this message translates to:
  /// **'L'**
  String get large;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @chinese.
  ///
  /// In en, this message translates to:
  /// **'Chinese'**
  String get chinese;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @japanese.
  ///
  /// In en, this message translates to:
  /// **'Japanese'**
  String get japanese;

  /// No description provided for @followSystem.
  ///
  /// In en, this message translates to:
  /// **'Follow System'**
  String get followSystem;

  /// No description provided for @useSystemDefaultTheme.
  ///
  /// In en, this message translates to:
  /// **'Use system default theme setting'**
  String get useSystemDefaultTheme;

  /// No description provided for @useSystemDefaultLanguage.
  ///
  /// In en, this message translates to:
  /// **'Use system default language'**
  String get useSystemDefaultLanguage;

  /// No description provided for @useSystemDefaultColor.
  ///
  /// In en, this message translates to:
  /// **'Use system default theme color'**
  String get useSystemDefaultColor;

  /// No description provided for @useAppDefaultColor.
  ///
  /// In en, this message translates to:
  /// **'Use app default theme color'**
  String get useAppDefaultColor;

  /// No description provided for @userInfo.
  ///
  /// In en, this message translates to:
  /// **'User Information'**
  String get userInfo;

  /// No description provided for @tokenUsage.
  ///
  /// In en, this message translates to:
  /// **'Token Usage'**
  String get tokenUsage;

  /// No description provided for @usedTokens.
  ///
  /// In en, this message translates to:
  /// **'Used Tokens'**
  String get usedTokens;

  /// No description provided for @remainingTokens.
  ///
  /// In en, this message translates to:
  /// **'Remaining Tokens'**
  String get remainingTokens;

  /// No description provided for @totalTokens.
  ///
  /// In en, this message translates to:
  /// **'Total Tokens'**
  String get totalTokens;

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

  /// No description provided for @checkUpdate.
  ///
  /// In en, this message translates to:
  /// **'Check for Updates'**
  String get checkUpdate;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @mcpServerConfig.
  ///
  /// In en, this message translates to:
  /// **'MCP Server Configuration (JSON)'**
  String get mcpServerConfig;

  /// No description provided for @enterMcpServerConfig.
  ///
  /// In en, this message translates to:
  /// **'Enter MCP server JSON configuration'**
  String get enterMcpServerConfig;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @noInstalledApps.
  ///
  /// In en, this message translates to:
  /// **'No installed apps'**
  String get noInstalledApps;

  /// No description provided for @scientificCalculation.
  ///
  /// In en, this message translates to:
  /// **'Scientific Calculation'**
  String get scientificCalculation;

  /// No description provided for @practicalTools.
  ///
  /// In en, this message translates to:
  /// **'Practical Tools'**
  String get practicalTools;

  /// No description provided for @documentProcessing.
  ///
  /// In en, this message translates to:
  /// **'Document Processing'**
  String get documentProcessing;

  /// No description provided for @dataProcessing.
  ///
  /// In en, this message translates to:
  /// **'Data Processing'**
  String get dataProcessing;

  /// No description provided for @serviceIntegration.
  ///
  /// In en, this message translates to:
  /// **'Service Integration'**
  String get serviceIntegration;

  /// No description provided for @consultingAdvisor.
  ///
  /// In en, this message translates to:
  /// **'Consulting Advisor'**
  String get consultingAdvisor;

  /// No description provided for @unknownTool.
  ///
  /// In en, this message translates to:
  /// **'Unknown Tool'**
  String get unknownTool;

  /// No description provided for @usingTool.
  ///
  /// In en, this message translates to:
  /// **'Using tool'**
  String get usingTool;

  /// No description provided for @andOtherTools.
  ///
  /// In en, this message translates to:
  /// **'and {count} other tools'**
  String andOtherTools(Object count);

  /// No description provided for @copied.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get copied;

  /// No description provided for @copyCode.
  ///
  /// In en, this message translates to:
  /// **'Copy code'**
  String get copyCode;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// No description provided for @success.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get success;

  /// No description provided for @warning.
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get warning;

  /// No description provided for @info.
  ///
  /// In en, this message translates to:
  /// **'Information'**
  String get info;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @regenerate.
  ///
  /// In en, this message translates to:
  /// **'Regenerate'**
  String get regenerate;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @deepThinking.
  ///
  /// In en, this message translates to:
  /// **'Deep Thinking'**
  String get deepThinking;

  /// No description provided for @mcpServices.
  ///
  /// In en, this message translates to:
  /// **'MCP Services'**
  String get mcpServices;

  /// No description provided for @baseTools.
  ///
  /// In en, this message translates to:
  /// **'Base Tools'**
  String get baseTools;

  /// No description provided for @temperature.
  ///
  /// In en, this message translates to:
  /// **'Temperature'**
  String get temperature;

  /// No description provided for @contextLength.
  ///
  /// In en, this message translates to:
  /// **'Context Length'**
  String get contextLength;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password'**
  String get forgotPassword;

  /// No description provided for @resetPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get resetPassword;

  /// No description provided for @verificationCode.
  ///
  /// In en, this message translates to:
  /// **'Verification Code'**
  String get verificationCode;

  /// No description provided for @sendCode.
  ///
  /// In en, this message translates to:
  /// **'Send Code'**
  String get sendCode;

  /// No description provided for @resendCode.
  ///
  /// In en, this message translates to:
  /// **'Resend Code'**
  String get resendCode;

  /// No description provided for @noAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get noAccount;

  /// No description provided for @hasAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get hasAccount;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back'**
  String get welcomeBack;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccount;

  /// No description provided for @welcomeMessage.
  ///
  /// In en, this message translates to:
  /// **'Welcome to CarrotAI'**
  String get welcomeMessage;

  /// No description provided for @startChat.
  ///
  /// In en, this message translates to:
  /// **'Start a new chat'**
  String get startChat;

  /// No description provided for @recentChats.
  ///
  /// In en, this message translates to:
  /// **'Recent Chats'**
  String get recentChats;

  /// No description provided for @noChats.
  ///
  /// In en, this message translates to:
  /// **'No chats yet'**
  String get noChats;

  /// No description provided for @newChat.
  ///
  /// In en, this message translates to:
  /// **'New Chat'**
  String get newChat;

  /// No description provided for @deleteChat.
  ///
  /// In en, this message translates to:
  /// **'Delete Chat'**
  String get deleteChat;

  /// No description provided for @renameChat.
  ///
  /// In en, this message translates to:
  /// **'Rename Chat'**
  String get renameChat;

  /// No description provided for @chatName.
  ///
  /// In en, this message translates to:
  /// **'Chat Name'**
  String get chatName;

  /// No description provided for @appMarket.
  ///
  /// In en, this message translates to:
  /// **'App Market'**
  String get appMarket;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @noResults.
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get noResults;

  /// No description provided for @installApp.
  ///
  /// In en, this message translates to:
  /// **'Install'**
  String get installApp;

  /// No description provided for @uninstallApp.
  ///
  /// In en, this message translates to:
  /// **'Uninstall'**
  String get uninstallApp;

  /// No description provided for @appInstalled.
  ///
  /// In en, this message translates to:
  /// **'App installed'**
  String get appInstalled;

  /// No description provided for @appUninstalled.
  ///
  /// In en, this message translates to:
  /// **'App uninstalled'**
  String get appUninstalled;

  /// No description provided for @appDetails.
  ///
  /// In en, this message translates to:
  /// **'App Details'**
  String get appDetails;

  /// No description provided for @appDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get appDescription;

  /// No description provided for @appType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get appType;

  /// No description provided for @appAuthor.
  ///
  /// In en, this message translates to:
  /// **'Author'**
  String get appAuthor;

  /// No description provided for @appVersion.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get appVersion;

  /// No description provided for @appRating.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get appRating;

  /// No description provided for @appReviews.
  ///
  /// In en, this message translates to:
  /// **'Reviews'**
  String get appReviews;

  /// No description provided for @appScreenshots.
  ///
  /// In en, this message translates to:
  /// **'Screenshots'**
  String get appScreenshots;

  /// No description provided for @appPermissions.
  ///
  /// In en, this message translates to:
  /// **'Permissions'**
  String get appPermissions;

  /// No description provided for @appSize.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get appSize;

  /// No description provided for @appUpdated.
  ///
  /// In en, this message translates to:
  /// **'Updated'**
  String get appUpdated;

  /// No description provided for @appReleased.
  ///
  /// In en, this message translates to:
  /// **'Released'**
  String get appReleased;

  /// No description provided for @appDownloads.
  ///
  /// In en, this message translates to:
  /// **'Downloads'**
  String get appDownloads;

  /// No description provided for @appCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get appCategory;

  /// No description provided for @appTags.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get appTags;

  /// No description provided for @appWebsite.
  ///
  /// In en, this message translates to:
  /// **'Website'**
  String get appWebsite;

  /// No description provided for @appSupport.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get appSupport;

  /// No description provided for @appPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get appPrivacyPolicy;

  /// No description provided for @appLicense.
  ///
  /// In en, this message translates to:
  /// **'License'**
  String get appLicense;

  /// No description provided for @appTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get appTerms;

  /// No description provided for @appDeveloper.
  ///
  /// In en, this message translates to:
  /// **'Developer'**
  String get appDeveloper;

  /// No description provided for @appPublisher.
  ///
  /// In en, this message translates to:
  /// **'Publisher'**
  String get appPublisher;

  /// No description provided for @appContact.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get appContact;

  /// No description provided for @appEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get appEmail;

  /// No description provided for @appPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get appPhone;

  /// No description provided for @appAddress.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get appAddress;

  /// No description provided for @appCountry.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get appCountry;

  /// No description provided for @appLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get appLanguage;

  /// No description provided for @appPlatform.
  ///
  /// In en, this message translates to:
  /// **'Platform'**
  String get appPlatform;

  /// No description provided for @appRequirements.
  ///
  /// In en, this message translates to:
  /// **'Requirements'**
  String get appRequirements;

  /// No description provided for @appCompatibility.
  ///
  /// In en, this message translates to:
  /// **'Compatibility'**
  String get appCompatibility;

  /// No description provided for @appInstallation.
  ///
  /// In en, this message translates to:
  /// **'Installation'**
  String get appInstallation;

  /// No description provided for @appUninstallation.
  ///
  /// In en, this message translates to:
  /// **'Uninstallation'**
  String get appUninstallation;

  /// No description provided for @appUsage.
  ///
  /// In en, this message translates to:
  /// **'Usage'**
  String get appUsage;

  /// No description provided for @appTroubleshooting.
  ///
  /// In en, this message translates to:
  /// **'Troubleshooting'**
  String get appTroubleshooting;

  /// No description provided for @appFAQ.
  ///
  /// In en, this message translates to:
  /// **'FAQ'**
  String get appFAQ;

  /// No description provided for @appHelp.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get appHelp;

  /// No description provided for @appFeedback.
  ///
  /// In en, this message translates to:
  /// **'Feedback'**
  String get appFeedback;

  /// No description provided for @appBugs.
  ///
  /// In en, this message translates to:
  /// **'Bugs'**
  String get appBugs;

  /// No description provided for @appFeatures.
  ///
  /// In en, this message translates to:
  /// **'Features'**
  String get appFeatures;

  /// No description provided for @appChangelog.
  ///
  /// In en, this message translates to:
  /// **'Changelog'**
  String get appChangelog;

  /// No description provided for @appRoadmap.
  ///
  /// In en, this message translates to:
  /// **'Roadmap'**
  String get appRoadmap;

  /// No description provided for @appContributors.
  ///
  /// In en, this message translates to:
  /// **'Contributors'**
  String get appContributors;

  /// No description provided for @appDonations.
  ///
  /// In en, this message translates to:
  /// **'Donations'**
  String get appDonations;

  /// No description provided for @appSponsors.
  ///
  /// In en, this message translates to:
  /// **'Sponsors'**
  String get appSponsors;

  /// No description provided for @appCommunity.
  ///
  /// In en, this message translates to:
  /// **'Community'**
  String get appCommunity;

  /// No description provided for @appForum.
  ///
  /// In en, this message translates to:
  /// **'Forum'**
  String get appForum;

  /// No description provided for @appChat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get appChat;

  /// No description provided for @appSocial.
  ///
  /// In en, this message translates to:
  /// **'Social'**
  String get appSocial;

  /// No description provided for @appBlog.
  ///
  /// In en, this message translates to:
  /// **'Blog'**
  String get appBlog;

  /// No description provided for @appNews.
  ///
  /// In en, this message translates to:
  /// **'News'**
  String get appNews;

  /// No description provided for @appEvents.
  ///
  /// In en, this message translates to:
  /// **'Events'**
  String get appEvents;

  /// No description provided for @appVideos.
  ///
  /// In en, this message translates to:
  /// **'Videos'**
  String get appVideos;

  /// No description provided for @appTutorials.
  ///
  /// In en, this message translates to:
  /// **'Tutorials'**
  String get appTutorials;

  /// No description provided for @appDocumentation.
  ///
  /// In en, this message translates to:
  /// **'Documentation'**
  String get appDocumentation;

  /// No description provided for @appExamples.
  ///
  /// In en, this message translates to:
  /// **'Examples'**
  String get appExamples;

  /// No description provided for @appDemos.
  ///
  /// In en, this message translates to:
  /// **'Demos'**
  String get appDemos;

  /// No description provided for @appAPI.
  ///
  /// In en, this message translates to:
  /// **'API'**
  String get appAPI;

  /// No description provided for @appSDK.
  ///
  /// In en, this message translates to:
  /// **'SDK'**
  String get appSDK;

  /// No description provided for @appLibraries.
  ///
  /// In en, this message translates to:
  /// **'Libraries'**
  String get appLibraries;

  /// No description provided for @appFrameworks.
  ///
  /// In en, this message translates to:
  /// **'Frameworks'**
  String get appFrameworks;

  /// No description provided for @appPlugins.
  ///
  /// In en, this message translates to:
  /// **'Plugins'**
  String get appPlugins;

  /// No description provided for @appExtensions.
  ///
  /// In en, this message translates to:
  /// **'Extensions'**
  String get appExtensions;

  /// No description provided for @appThemes.
  ///
  /// In en, this message translates to:
  /// **'Themes'**
  String get appThemes;

  /// No description provided for @appTemplates.
  ///
  /// In en, this message translates to:
  /// **'Templates'**
  String get appTemplates;

  /// No description provided for @appComponents.
  ///
  /// In en, this message translates to:
  /// **'Components'**
  String get appComponents;

  /// No description provided for @appModules.
  ///
  /// In en, this message translates to:
  /// **'Modules'**
  String get appModules;

  /// No description provided for @appPackages.
  ///
  /// In en, this message translates to:
  /// **'Packages'**
  String get appPackages;

  /// No description provided for @appDependencies.
  ///
  /// In en, this message translates to:
  /// **'Dependencies'**
  String get appDependencies;

  /// No description provided for @appIntegrations.
  ///
  /// In en, this message translates to:
  /// **'Integrations'**
  String get appIntegrations;

  /// No description provided for @appServices.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get appServices;

  /// No description provided for @appTools.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get appTools;

  /// No description provided for @appUtilities.
  ///
  /// In en, this message translates to:
  /// **'Utilities'**
  String get appUtilities;

  /// No description provided for @appResources.
  ///
  /// In en, this message translates to:
  /// **'Resources'**
  String get appResources;

  /// No description provided for @appAssets.
  ///
  /// In en, this message translates to:
  /// **'Assets'**
  String get appAssets;

  /// No description provided for @appIcons.
  ///
  /// In en, this message translates to:
  /// **'Icons'**
  String get appIcons;

  /// No description provided for @appImages.
  ///
  /// In en, this message translates to:
  /// **'Images'**
  String get appImages;

  /// No description provided for @appFonts.
  ///
  /// In en, this message translates to:
  /// **'Fonts'**
  String get appFonts;

  /// No description provided for @appColors.
  ///
  /// In en, this message translates to:
  /// **'Colors'**
  String get appColors;

  /// No description provided for @appStyles.
  ///
  /// In en, this message translates to:
  /// **'Styles'**
  String get appStyles;

  /// No description provided for @appLayouts.
  ///
  /// In en, this message translates to:
  /// **'Layouts'**
  String get appLayouts;

  /// No description provided for @appAnimations.
  ///
  /// In en, this message translates to:
  /// **'Animations'**
  String get appAnimations;

  /// No description provided for @appEffects.
  ///
  /// In en, this message translates to:
  /// **'Effects'**
  String get appEffects;

  /// No description provided for @appTransitions.
  ///
  /// In en, this message translates to:
  /// **'Transitions'**
  String get appTransitions;

  /// No description provided for @appInteractions.
  ///
  /// In en, this message translates to:
  /// **'Interactions'**
  String get appInteractions;

  /// No description provided for @appGestures.
  ///
  /// In en, this message translates to:
  /// **'Gestures'**
  String get appGestures;

  /// No description provided for @appNavigation.
  ///
  /// In en, this message translates to:
  /// **'Navigation'**
  String get appNavigation;

  /// No description provided for @appRouting.
  ///
  /// In en, this message translates to:
  /// **'Routing'**
  String get appRouting;

  /// No description provided for @appScreens.
  ///
  /// In en, this message translates to:
  /// **'Screens'**
  String get appScreens;

  /// No description provided for @appPages.
  ///
  /// In en, this message translates to:
  /// **'Pages'**
  String get appPages;

  /// No description provided for @appViews.
  ///
  /// In en, this message translates to:
  /// **'Views'**
  String get appViews;

  /// No description provided for @appWidgets.
  ///
  /// In en, this message translates to:
  /// **'Widgets'**
  String get appWidgets;

  /// No description provided for @appControls.
  ///
  /// In en, this message translates to:
  /// **'Controls'**
  String get appControls;

  /// No description provided for @appInputs.
  ///
  /// In en, this message translates to:
  /// **'Inputs'**
  String get appInputs;

  /// No description provided for @appForms.
  ///
  /// In en, this message translates to:
  /// **'Forms'**
  String get appForms;

  /// No description provided for @appValidation.
  ///
  /// In en, this message translates to:
  /// **'Validation'**
  String get appValidation;

  /// No description provided for @appAuthentication.
  ///
  /// In en, this message translates to:
  /// **'Authentication'**
  String get appAuthentication;

  /// No description provided for @appAuthorization.
  ///
  /// In en, this message translates to:
  /// **'Authorization'**
  String get appAuthorization;

  /// No description provided for @appSecurity.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get appSecurity;

  /// No description provided for @appEncryption.
  ///
  /// In en, this message translates to:
  /// **'Encryption'**
  String get appEncryption;

  /// No description provided for @appPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get appPrivacy;

  /// No description provided for @appData.
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get appData;

  /// No description provided for @appStorage.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get appStorage;

  /// No description provided for @appDatabase.
  ///
  /// In en, this message translates to:
  /// **'Database'**
  String get appDatabase;

  /// No description provided for @appCache.
  ///
  /// In en, this message translates to:
  /// **'Cache'**
  String get appCache;

  /// No description provided for @appSync.
  ///
  /// In en, this message translates to:
  /// **'Sync'**
  String get appSync;

  /// No description provided for @appBackup.
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get appBackup;

  /// No description provided for @appRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get appRestore;

  /// No description provided for @appImport.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get appImport;

  /// No description provided for @appExport.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get appExport;

  /// No description provided for @appShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get appShare;

  /// No description provided for @appPrint.
  ///
  /// In en, this message translates to:
  /// **'Print'**
  String get appPrint;

  /// No description provided for @appSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get appSave;

  /// No description provided for @appLoad.
  ///
  /// In en, this message translates to:
  /// **'Load'**
  String get appLoad;

  /// No description provided for @appReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get appReset;

  /// No description provided for @appClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get appClear;

  /// No description provided for @appDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get appDelete;

  /// No description provided for @appRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get appRemove;

  /// No description provided for @appAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get appAdd;

  /// No description provided for @appCreate.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get appCreate;

  /// No description provided for @appEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get appEdit;

  /// No description provided for @appUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get appUpdate;

  /// No description provided for @appModify.
  ///
  /// In en, this message translates to:
  /// **'Modify'**
  String get appModify;

  /// No description provided for @appChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get appChange;

  /// No description provided for @appRename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get appRename;

  /// No description provided for @appMove.
  ///
  /// In en, this message translates to:
  /// **'Move'**
  String get appMove;

  /// No description provided for @appCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get appCopy;

  /// No description provided for @appPaste.
  ///
  /// In en, this message translates to:
  /// **'Paste'**
  String get appPaste;

  /// No description provided for @appCut.
  ///
  /// In en, this message translates to:
  /// **'Cut'**
  String get appCut;

  /// No description provided for @appUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get appUndo;

  /// No description provided for @appRedo.
  ///
  /// In en, this message translates to:
  /// **'Redo'**
  String get appRedo;

  /// No description provided for @appSelect.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get appSelect;

  /// No description provided for @appSelectAll.
  ///
  /// In en, this message translates to:
  /// **'Select All'**
  String get appSelectAll;

  /// No description provided for @appDeselectAll.
  ///
  /// In en, this message translates to:
  /// **'Deselect All'**
  String get appDeselectAll;

  /// No description provided for @appInvert.
  ///
  /// In en, this message translates to:
  /// **'Invert'**
  String get appInvert;

  /// No description provided for @appZoomIn.
  ///
  /// In en, this message translates to:
  /// **'Zoom In'**
  String get appZoomIn;

  /// No description provided for @appZoomOut.
  ///
  /// In en, this message translates to:
  /// **'Zoom Out'**
  String get appZoomOut;

  /// No description provided for @appZoomReset.
  ///
  /// In en, this message translates to:
  /// **'Reset Zoom'**
  String get appZoomReset;

  /// No description provided for @appFullscreen.
  ///
  /// In en, this message translates to:
  /// **'Fullscreen'**
  String get appFullscreen;

  /// No description provided for @appExit.
  ///
  /// In en, this message translates to:
  /// **'Exit'**
  String get appExit;

  /// No description provided for @appQuit.
  ///
  /// In en, this message translates to:
  /// **'Quit'**
  String get appQuit;

  /// No description provided for @appRestart.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get appRestart;

  /// No description provided for @appShutdown.
  ///
  /// In en, this message translates to:
  /// **'Shutdown'**
  String get appShutdown;

  /// No description provided for @appSuspend.
  ///
  /// In en, this message translates to:
  /// **'Suspend'**
  String get appSuspend;

  /// No description provided for @appResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get appResume;

  /// No description provided for @appPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get appPause;

  /// No description provided for @appPlay.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get appPlay;

  /// No description provided for @appStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get appStop;

  /// No description provided for @appNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get appNext;

  /// No description provided for @appPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get appPrevious;

  /// No description provided for @appFirst.
  ///
  /// In en, this message translates to:
  /// **'First'**
  String get appFirst;

  /// No description provided for @appLast.
  ///
  /// In en, this message translates to:
  /// **'Last'**
  String get appLast;

  /// No description provided for @appStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get appStart;

  /// No description provided for @appEnd.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get appEnd;

  /// No description provided for @appHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get appHome;

  /// No description provided for @appBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get appBack;

  /// No description provided for @appForward.
  ///
  /// In en, this message translates to:
  /// **'Forward'**
  String get appForward;

  /// No description provided for @appUp.
  ///
  /// In en, this message translates to:
  /// **'Up'**
  String get appUp;

  /// No description provided for @appDown.
  ///
  /// In en, this message translates to:
  /// **'Down'**
  String get appDown;

  /// No description provided for @appLeft.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get appLeft;

  /// No description provided for @appRight.
  ///
  /// In en, this message translates to:
  /// **'Right'**
  String get appRight;

  /// No description provided for @appTop.
  ///
  /// In en, this message translates to:
  /// **'Top'**
  String get appTop;

  /// No description provided for @appBottom.
  ///
  /// In en, this message translates to:
  /// **'Bottom'**
  String get appBottom;

  /// No description provided for @appCenter.
  ///
  /// In en, this message translates to:
  /// **'Center'**
  String get appCenter;

  /// No description provided for @appAlign.
  ///
  /// In en, this message translates to:
  /// **'Align'**
  String get appAlign;

  /// No description provided for @appRotate.
  ///
  /// In en, this message translates to:
  /// **'Rotate'**
  String get appRotate;

  /// No description provided for @appFlip.
  ///
  /// In en, this message translates to:
  /// **'Flip'**
  String get appFlip;

  /// No description provided for @appScale.
  ///
  /// In en, this message translates to:
  /// **'Scale'**
  String get appScale;

  /// No description provided for @appResize.
  ///
  /// In en, this message translates to:
  /// **'Resize'**
  String get appResize;

  /// No description provided for @appCrop.
  ///
  /// In en, this message translates to:
  /// **'Crop'**
  String get appCrop;

  /// No description provided for @appTrim.
  ///
  /// In en, this message translates to:
  /// **'Trim'**
  String get appTrim;

  /// No description provided for @appSplit.
  ///
  /// In en, this message translates to:
  /// **'Split'**
  String get appSplit;

  /// No description provided for @appMerge.
  ///
  /// In en, this message translates to:
  /// **'Merge'**
  String get appMerge;

  /// No description provided for @appJoin.
  ///
  /// In en, this message translates to:
  /// **'Join'**
  String get appJoin;

  /// No description provided for @appCombine.
  ///
  /// In en, this message translates to:
  /// **'Combine'**
  String get appCombine;

  /// No description provided for @appSeparate.
  ///
  /// In en, this message translates to:
  /// **'Separate'**
  String get appSeparate;

  /// No description provided for @appGroup.
  ///
  /// In en, this message translates to:
  /// **'Group'**
  String get appGroup;

  /// No description provided for @appUngroup.
  ///
  /// In en, this message translates to:
  /// **'Ungroup'**
  String get appUngroup;

  /// No description provided for @appLock.
  ///
  /// In en, this message translates to:
  /// **'Lock'**
  String get appLock;

  /// No description provided for @appUnlock.
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get appUnlock;

  /// No description provided for @appHide.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get appHide;

  /// No description provided for @appShow.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get appShow;

  /// No description provided for @appVisible.
  ///
  /// In en, this message translates to:
  /// **'Visible'**
  String get appVisible;

  /// No description provided for @appInvisible.
  ///
  /// In en, this message translates to:
  /// **'Invisible'**
  String get appInvisible;

  /// No description provided for @appEnable.
  ///
  /// In en, this message translates to:
  /// **'Enable'**
  String get appEnable;

  /// No description provided for @appDisable.
  ///
  /// In en, this message translates to:
  /// **'Disable'**
  String get appDisable;

  /// No description provided for @appActivate.
  ///
  /// In en, this message translates to:
  /// **'Activate'**
  String get appActivate;

  /// No description provided for @appDeactivate.
  ///
  /// In en, this message translates to:
  /// **'Deactivate'**
  String get appDeactivate;

  /// No description provided for @appOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get appOpen;

  /// No description provided for @appClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get appClose;

  /// No description provided for @appExpand.
  ///
  /// In en, this message translates to:
  /// **'Expand'**
  String get appExpand;

  /// No description provided for @appCollapse.
  ///
  /// In en, this message translates to:
  /// **'Collapse'**
  String get appCollapse;

  /// No description provided for @appMinimize.
  ///
  /// In en, this message translates to:
  /// **'Minimize'**
  String get appMinimize;

  /// No description provided for @appMaximize.
  ///
  /// In en, this message translates to:
  /// **'Maximize'**
  String get appMaximize;

  /// No description provided for @appRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get appRefresh;

  /// No description provided for @appReload.
  ///
  /// In en, this message translates to:
  /// **'Reload'**
  String get appReload;

  /// No description provided for @appRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get appRetry;

  /// No description provided for @appRepeat.
  ///
  /// In en, this message translates to:
  /// **'Repeat'**
  String get appRepeat;

  /// No description provided for @appLoop.
  ///
  /// In en, this message translates to:
  /// **'Loop'**
  String get appLoop;

  /// No description provided for @appShuffle.
  ///
  /// In en, this message translates to:
  /// **'Shuffle'**
  String get appShuffle;

  /// No description provided for @appRandom.
  ///
  /// In en, this message translates to:
  /// **'Random'**
  String get appRandom;

  /// No description provided for @appSort.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get appSort;

  /// No description provided for @appFilter.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get appFilter;

  /// No description provided for @appSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get appSearch;

  /// No description provided for @appFind.
  ///
  /// In en, this message translates to:
  /// **'Find'**
  String get appFind;

  /// No description provided for @appReplace.
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get appReplace;

  /// No description provided for @appMatch.
  ///
  /// In en, this message translates to:
  /// **'Match'**
  String get appMatch;

  /// No description provided for @appCompare.
  ///
  /// In en, this message translates to:
  /// **'Compare'**
  String get appCompare;

  /// No description provided for @appDiff.
  ///
  /// In en, this message translates to:
  /// **'Diff'**
  String get appDiff;

  /// No description provided for @appAnalyze.
  ///
  /// In en, this message translates to:
  /// **'Analyze'**
  String get appAnalyze;

  /// No description provided for @appProcess.
  ///
  /// In en, this message translates to:
  /// **'Process'**
  String get appProcess;

  /// No description provided for @appCalculate.
  ///
  /// In en, this message translates to:
  /// **'Calculate'**
  String get appCalculate;

  /// No description provided for @appCompute.
  ///
  /// In en, this message translates to:
  /// **'Compute'**
  String get appCompute;

  /// No description provided for @appGenerate.
  ///
  /// In en, this message translates to:
  /// **'Generate'**
  String get appGenerate;

  /// No description provided for @appBuild.
  ///
  /// In en, this message translates to:
  /// **'Build'**
  String get appBuild;

  /// No description provided for @appCompile.
  ///
  /// In en, this message translates to:
  /// **'Compile'**
  String get appCompile;

  /// No description provided for @appRun.
  ///
  /// In en, this message translates to:
  /// **'Run'**
  String get appRun;

  /// No description provided for @appExecute.
  ///
  /// In en, this message translates to:
  /// **'Execute'**
  String get appExecute;

  /// No description provided for @appDeploy.
  ///
  /// In en, this message translates to:
  /// **'Deploy'**
  String get appDeploy;

  /// No description provided for @appPublish.
  ///
  /// In en, this message translates to:
  /// **'Publish'**
  String get appPublish;

  /// No description provided for @appRelease.
  ///
  /// In en, this message translates to:
  /// **'Release'**
  String get appRelease;

  /// No description provided for @appSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get appSubmit;

  /// No description provided for @appApprove.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get appApprove;

  /// No description provided for @appReject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get appReject;

  /// No description provided for @appAccept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get appAccept;

  /// No description provided for @appDecline.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get appDecline;

  /// No description provided for @appAgree.
  ///
  /// In en, this message translates to:
  /// **'Agree'**
  String get appAgree;

  /// No description provided for @appDisagree.
  ///
  /// In en, this message translates to:
  /// **'Disagree'**
  String get appDisagree;

  /// No description provided for @appConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get appConfirm;

  /// No description provided for @appCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get appCancel;

  /// No description provided for @appOk.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get appOk;

  /// No description provided for @appYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get appYes;

  /// No description provided for @appNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get appNo;

  /// No description provided for @appDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get appDone;

  /// No description provided for @appFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get appFinish;

  /// No description provided for @appComplete.
  ///
  /// In en, this message translates to:
  /// **'Complete'**
  String get appComplete;

  /// No description provided for @appIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Incomplete'**
  String get appIncomplete;

  /// No description provided for @appSuccess.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get appSuccess;

  /// No description provided for @appFailure.
  ///
  /// In en, this message translates to:
  /// **'Failure'**
  String get appFailure;

  /// No description provided for @appError.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get appError;

  /// No description provided for @appWarning.
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get appWarning;

  /// No description provided for @appInfo.
  ///
  /// In en, this message translates to:
  /// **'Info'**
  String get appInfo;

  /// No description provided for @appDebug.
  ///
  /// In en, this message translates to:
  /// **'Debug'**
  String get appDebug;

  /// No description provided for @appLog.
  ///
  /// In en, this message translates to:
  /// **'Log'**
  String get appLog;

  /// No description provided for @appTrace.
  ///
  /// In en, this message translates to:
  /// **'Trace'**
  String get appTrace;

  /// No description provided for @appVerbose.
  ///
  /// In en, this message translates to:
  /// **'Verbose'**
  String get appVerbose;

  /// No description provided for @appSilent.
  ///
  /// In en, this message translates to:
  /// **'Silent'**
  String get appSilent;

  /// No description provided for @appQuiet.
  ///
  /// In en, this message translates to:
  /// **'Quiet'**
  String get appQuiet;

  /// No description provided for @appLoud.
  ///
  /// In en, this message translates to:
  /// **'Loud'**
  String get appLoud;

  /// No description provided for @appMute.
  ///
  /// In en, this message translates to:
  /// **'Mute'**
  String get appMute;

  /// No description provided for @appUnmute.
  ///
  /// In en, this message translates to:
  /// **'Unmute'**
  String get appUnmute;

  /// No description provided for @appVolume.
  ///
  /// In en, this message translates to:
  /// **'Volume'**
  String get appVolume;

  /// No description provided for @appSpeed.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get appSpeed;

  /// No description provided for @appDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get appDuration;

  /// No description provided for @appTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get appTime;

  /// No description provided for @appDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get appDate;

  /// No description provided for @appCalendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get appCalendar;

  /// No description provided for @appSchedule.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get appSchedule;

  /// No description provided for @appTimer.
  ///
  /// In en, this message translates to:
  /// **'Timer'**
  String get appTimer;

  /// No description provided for @appAlarm.
  ///
  /// In en, this message translates to:
  /// **'Alarm'**
  String get appAlarm;

  /// No description provided for @appClock.
  ///
  /// In en, this message translates to:
  /// **'Clock'**
  String get appClock;

  /// No description provided for @appStopwatch.
  ///
  /// In en, this message translates to:
  /// **'Stopwatch'**
  String get appStopwatch;

  /// No description provided for @appCountdown.
  ///
  /// In en, this message translates to:
  /// **'Countdown'**
  String get appCountdown;

  /// No description provided for @appDelay.
  ///
  /// In en, this message translates to:
  /// **'Delay'**
  String get appDelay;

  /// No description provided for @appWait.
  ///
  /// In en, this message translates to:
  /// **'Wait'**
  String get appWait;

  /// No description provided for @appSleep.
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get appSleep;

  /// No description provided for @appWake.
  ///
  /// In en, this message translates to:
  /// **'Wake'**
  String get appWake;

  /// No description provided for @appWalk.
  ///
  /// In en, this message translates to:
  /// **'Walk'**
  String get appWalk;

  /// No description provided for @appTurn.
  ///
  /// In en, this message translates to:
  /// **'Turn'**
  String get appTurn;

  /// No description provided for @appJump.
  ///
  /// In en, this message translates to:
  /// **'Jump'**
  String get appJump;

  /// No description provided for @appFall.
  ///
  /// In en, this message translates to:
  /// **'Fall'**
  String get appFall;

  /// No description provided for @appRise.
  ///
  /// In en, this message translates to:
  /// **'Rise'**
  String get appRise;

  /// No description provided for @appClimb.
  ///
  /// In en, this message translates to:
  /// **'Climb'**
  String get appClimb;

  /// No description provided for @appDescent.
  ///
  /// In en, this message translates to:
  /// **'Descent'**
  String get appDescent;

  /// No description provided for @appAscent.
  ///
  /// In en, this message translates to:
  /// **'Ascent'**
  String get appAscent;

  /// No description provided for @appBackward.
  ///
  /// In en, this message translates to:
  /// **'Backward'**
  String get appBackward;

  /// No description provided for @appUpward.
  ///
  /// In en, this message translates to:
  /// **'Upward'**
  String get appUpward;

  /// No description provided for @appDownward.
  ///
  /// In en, this message translates to:
  /// **'Downward'**
  String get appDownward;

  /// No description provided for @appInward.
  ///
  /// In en, this message translates to:
  /// **'Inward'**
  String get appInward;

  /// No description provided for @appOutward.
  ///
  /// In en, this message translates to:
  /// **'Outward'**
  String get appOutward;

  /// No description provided for @appNorth.
  ///
  /// In en, this message translates to:
  /// **'North'**
  String get appNorth;

  /// No description provided for @appSouth.
  ///
  /// In en, this message translates to:
  /// **'South'**
  String get appSouth;

  /// No description provided for @appEast.
  ///
  /// In en, this message translates to:
  /// **'East'**
  String get appEast;

  /// No description provided for @appWest.
  ///
  /// In en, this message translates to:
  /// **'West'**
  String get appWest;

  /// No description provided for @appNortheast.
  ///
  /// In en, this message translates to:
  /// **'Northeast'**
  String get appNortheast;

  /// No description provided for @appNorthwest.
  ///
  /// In en, this message translates to:
  /// **'Northwest'**
  String get appNorthwest;

  /// No description provided for @appSoutheast.
  ///
  /// In en, this message translates to:
  /// **'Southeast'**
  String get appSoutheast;

  /// No description provided for @appSouthwest.
  ///
  /// In en, this message translates to:
  /// **'Southwest'**
  String get appSouthwest;

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'CarrotAI'**
  String get appName;

  /// No description provided for @noMessages.
  ///
  /// In en, this message translates to:
  /// **'No messages'**
  String get noMessages;

  /// No description provided for @startSendingMessages.
  ///
  /// In en, this message translates to:
  /// **'Start sending messages to chat'**
  String get startSendingMessages;

  /// No description provided for @deepThinkingProcess.
  ///
  /// In en, this message translates to:
  /// **'Deep Thinking Process'**
  String get deepThinkingProcess;

  /// No description provided for @createNewChat.
  ///
  /// In en, this message translates to:
  /// **'Create new chat'**
  String get createNewChat;

  /// No description provided for @noConversations.
  ///
  /// In en, this message translates to:
  /// **'No conversations'**
  String get noConversations;

  /// No description provided for @clickToCreateNewChat.
  ///
  /// In en, this message translates to:
  /// **'Click + to create a new chat'**
  String get clickToCreateNewChat;

  /// No description provided for @rename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get rename;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @chooseAppPlugins.
  ///
  /// In en, this message translates to:
  /// **'Choose App Plugins'**
  String get chooseAppPlugins;

  /// No description provided for @enhanceAICapabilities.
  ///
  /// In en, this message translates to:
  /// **'Enhance AI capabilities with plugins to accomplish more tasks'**
  String get enhanceAICapabilities;

  /// No description provided for @browseAppMarket.
  ///
  /// In en, this message translates to:
  /// **'Browse App Market'**
  String get browseAppMarket;

  /// No description provided for @appMarketShort.
  ///
  /// In en, this message translates to:
  /// **'App Market'**
  String get appMarketShort;

  /// No description provided for @contentAssistant.
  ///
  /// In en, this message translates to:
  /// **'Content Assistant'**
  String get contentAssistant;

  /// No description provided for @dataAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Data Analysis'**
  String get dataAnalysis;

  /// No description provided for @logisticsTracking.
  ///
  /// In en, this message translates to:
  /// **'Logistics Tracking'**
  String get logisticsTracking;

  /// No description provided for @careerAdvisor.
  ///
  /// In en, this message translates to:
  /// **'Career Advisor'**
  String get careerAdvisor;

  /// No description provided for @dataVisualization.
  ///
  /// In en, this message translates to:
  /// **'Data Visualization'**
  String get dataVisualization;

  /// No description provided for @enterEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter email'**
  String get enterEmail;

  /// No description provided for @enterPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter password'**
  String get enterPassword;

  /// No description provided for @pleaseEnterEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email'**
  String get pleaseEnterEmail;

  /// No description provided for @pleaseEnterValidEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email address'**
  String get pleaseEnterValidEmail;

  /// No description provided for @pleaseEnterPassword.
  ///
  /// In en, this message translates to:
  /// **'Please enter your password'**
  String get pleaseEnterPassword;

  /// No description provided for @loginFailed.
  ///
  /// In en, this message translates to:
  /// **'Login failed'**
  String get loginFailed;

  /// No description provided for @registerNow.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? Register now'**
  String get registerNow;

  /// No description provided for @backToLogin.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Back to login'**
  String get backToLogin;

  /// No description provided for @username.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get username;

  /// No description provided for @pleaseEnterUsername.
  ///
  /// In en, this message translates to:
  /// **'Please enter your username'**
  String get pleaseEnterUsername;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPassword;

  /// No description provided for @pleaseConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Please confirm your password'**
  String get pleaseConfirmPassword;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsDoNotMatch;

  /// No description provided for @sendVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Send Code'**
  String get sendVerificationCode;

  /// No description provided for @resendAfter.
  ///
  /// In en, this message translates to:
  /// **'Resend after {seconds} seconds'**
  String resendAfter(Object seconds);

  /// No description provided for @pleaseEnterVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Please enter the verification code'**
  String get pleaseEnterVerificationCode;

  /// No description provided for @required.
  ///
  /// In en, this message translates to:
  /// **'is required'**
  String get required;

  /// No description provided for @invalid.
  ///
  /// In en, this message translates to:
  /// **'is invalid'**
  String get invalid;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @loginRequired.
  ///
  /// In en, this message translates to:
  /// **'Please login first'**
  String get loginRequired;

  /// No description provided for @fileSelectionFailed.
  ///
  /// In en, this message translates to:
  /// **'File selection failed'**
  String get fileSelectionFailed;

  /// No description provided for @filePermissionRequired.
  ///
  /// In en, this message translates to:
  /// **'File access permission required, please allow in iOS settings'**
  String get filePermissionRequired;

  /// No description provided for @deepThinkingModeEnabled.
  ///
  /// In en, this message translates to:
  /// **'Deep thinking mode enabled, please enter your question...'**
  String get deepThinkingModeEnabled;

  /// No description provided for @askAnyQuestion.
  ///
  /// In en, this message translates to:
  /// **'Ask any question'**
  String get askAnyQuestion;

  /// No description provided for @selectModel.
  ///
  /// In en, this message translates to:
  /// **'Select Model'**
  String get selectModel;

  /// No description provided for @uploadFile.
  ///
  /// In en, this message translates to:
  /// **'Upload File'**
  String get uploadFile;

  /// No description provided for @myApps.
  ///
  /// In en, this message translates to:
  /// **'My Apps'**
  String get myApps;

  /// No description provided for @mcpGlobalControl.
  ///
  /// In en, this message translates to:
  /// **'MCP Global Control'**
  String get mcpGlobalControl;

  /// No description provided for @basicMcpApps.
  ///
  /// In en, this message translates to:
  /// **'Basic MCP Apps'**
  String get basicMcpApps;

  /// No description provided for @modelTemperature.
  ///
  /// In en, this message translates to:
  /// **'Model Temperature'**
  String get modelTemperature;

  /// No description provided for @installedApps.
  ///
  /// In en, this message translates to:
  /// **'Installed Apps'**
  String get installedApps;

  /// No description provided for @mcpGlobalSwitch.
  ///
  /// In en, this message translates to:
  /// **'MCP Global Switch:'**
  String get mcpGlobalSwitch;

  /// No description provided for @controlBasicMcpApps.
  ///
  /// In en, this message translates to:
  /// **'Control basic MCP apps status'**
  String get controlBasicMcpApps;

  /// No description provided for @responseTemperature.
  ///
  /// In en, this message translates to:
  /// **'Response Temperature'**
  String get responseTemperature;

  /// No description provided for @temperatureDescription.
  ///
  /// In en, this message translates to:
  /// **'Temperature value determines the randomness and creativity of AI responses. Lower values make responses more accurate and deterministic; higher values make responses more diverse and creative.\nLow (0-0.3): Precise, consistent answers\nMedium (0.3-0.7): Balance between performance and creativity\nHigh (0.7-1.2): More creative and varied\nVery High (1.2+): Highly random and experimental'**
  String get temperatureDescription;

  /// No description provided for @temperatureLow.
  ///
  /// In en, this message translates to:
  /// **'Low - Precise, consistent answers'**
  String get temperatureLow;

  /// No description provided for @temperatureMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium - Balance between performance and creativity'**
  String get temperatureMedium;

  /// No description provided for @temperatureHigh.
  ///
  /// In en, this message translates to:
  /// **'High - More creative and varied'**
  String get temperatureHigh;

  /// No description provided for @temperatureVeryHigh.
  ///
  /// In en, this message translates to:
  /// **'Very High - Highly random and experimental'**
  String get temperatureVeryHigh;

  /// No description provided for @inputTokens.
  ///
  /// In en, this message translates to:
  /// **'Input'**
  String get inputTokens;

  /// No description provided for @outputTokens.
  ///
  /// In en, this message translates to:
  /// **'Output'**
  String get outputTokens;

  /// No description provided for @lastUpdated.
  ///
  /// In en, this message translates to:
  /// **'Last Updated'**
  String get lastUpdated;

  /// No description provided for @closeAppMarket.
  ///
  /// In en, this message translates to:
  /// **'Close App Market'**
  String get closeAppMarket;

  /// No description provided for @refreshAppList.
  ///
  /// In en, this message translates to:
  /// **'Refresh App List'**
  String get refreshAppList;

  /// No description provided for @searchApps.
  ///
  /// In en, this message translates to:
  /// **'Search apps...'**
  String get searchApps;

  /// No description provided for @noAppsFound.
  ///
  /// In en, this message translates to:
  /// **'No apps found'**
  String get noAppsFound;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @type.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get type;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @installed.
  ///
  /// In en, this message translates to:
  /// **'Installed'**
  String get installed;

  /// No description provided for @notInstalled.
  ///
  /// In en, this message translates to:
  /// **'Not Installed'**
  String get notInstalled;

  /// No description provided for @uninstalled.
  ///
  /// In en, this message translates to:
  /// **'Uninstalled'**
  String get uninstalled;

  /// No description provided for @install.
  ///
  /// In en, this message translates to:
  /// **'Install'**
  String get install;

  /// No description provided for @uninstall.
  ///
  /// In en, this message translates to:
  /// **'Uninstall'**
  String get uninstall;

  /// No description provided for @reload.
  ///
  /// In en, this message translates to:
  /// **'Reload'**
  String get reload;

  /// No description provided for @operationFailed.
  ///
  /// In en, this message translates to:
  /// **'Operation failed'**
  String get operationFailed;

  /// No description provided for @failedToLoadApps.
  ///
  /// In en, this message translates to:
  /// **'Failed to load apps'**
  String get failedToLoadApps;

  /// No description provided for @closeSearch.
  ///
  /// In en, this message translates to:
  /// **'Close Search'**
  String get closeSearch;

  /// No description provided for @filter.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filter;

  /// No description provided for @searchAppsAndConversations.
  ///
  /// In en, this message translates to:
  /// **'Search apps and conversations...'**
  String get searchAppsAndConversations;

  /// No description provided for @loadingFailed.
  ///
  /// In en, this message translates to:
  /// **'Loading Failed'**
  String get loadingFailed;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @pleaseEnterSearchKeywords.
  ///
  /// In en, this message translates to:
  /// **'Please enter search keywords'**
  String get pleaseEnterSearchKeywords;

  /// No description provided for @noResultsFound.
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get noResultsFound;

  /// No description provided for @apps.
  ///
  /// In en, this message translates to:
  /// **'Apps'**
  String get apps;

  /// No description provided for @conversations.
  ///
  /// In en, this message translates to:
  /// **'Conversations'**
  String get conversations;

  /// No description provided for @failedToLoadData.
  ///
  /// In en, this message translates to:
  /// **'Failed to load data'**
  String get failedToLoadData;

  /// No description provided for @passwordResetRequestError.
  ///
  /// In en, this message translates to:
  /// **'Error requesting password reset'**
  String get passwordResetRequestError;

  /// No description provided for @forgotPasswordInstructions.
  ///
  /// In en, this message translates to:
  /// **'Please enter your registered email address, and we will send a password reset link to your email.'**
  String get forgotPasswordInstructions;

  /// No description provided for @enterRegisteredEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter your registered email'**
  String get enterRegisteredEmail;

  /// No description provided for @enterValidEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email address'**
  String get enterValidEmail;

  /// No description provided for @sendResetLink.
  ///
  /// In en, this message translates to:
  /// **'Send Reset Link'**
  String get sendResetLink;

  /// No description provided for @passwordResetLinkSent.
  ///
  /// In en, this message translates to:
  /// **'Password reset link sent'**
  String get passwordResetLinkSent;

  /// No description provided for @passwordResetEmailSent.
  ///
  /// In en, this message translates to:
  /// **'We have sent an email with password reset instructions to {email}. Please check your inbox and follow the instructions to reset your password.'**
  String passwordResetEmailSent(Object email);

  /// No description provided for @checkSpamFolder.
  ///
  /// In en, this message translates to:
  /// **'If you don\'t receive the email, please check your spam folder or try sending again.'**
  String get checkSpamFolder;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get changePassword;

  /// No description provided for @currentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current Password'**
  String get currentPassword;

  /// No description provided for @pleaseEnterCurrentPassword.
  ///
  /// In en, this message translates to:
  /// **'Please enter current password'**
  String get pleaseEnterCurrentPassword;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get newPassword;

  /// No description provided for @pleaseEnterNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Please enter new password'**
  String get pleaseEnterNewPassword;

  /// No description provided for @passwordMinLength.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters'**
  String get passwordMinLength;

  /// No description provided for @usernameMinLength.
  ///
  /// In en, this message translates to:
  /// **'Username must be at least 3 characters'**
  String get usernameMinLength;

  /// No description provided for @verificationCodeSendError.
  ///
  /// In en, this message translates to:
  /// **'Error sending verification code'**
  String get verificationCodeSendError;

  /// No description provided for @registrationError.
  ///
  /// In en, this message translates to:
  /// **'Registration error'**
  String get registrationError;

  /// No description provided for @sessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Session expired, please login again'**
  String get sessionExpired;

  /// No description provided for @closeSettings.
  ///
  /// In en, this message translates to:
  /// **'Close Settings'**
  String get closeSettings;

  /// No description provided for @userInitial.
  ///
  /// In en, this message translates to:
  /// **'U'**
  String get userInitial;

  /// No description provided for @unknownUser.
  ///
  /// In en, this message translates to:
  /// **'Unknown User'**
  String get unknownUser;

  /// No description provided for @fontSizeUnit.
  ///
  /// In en, this message translates to:
  /// **'pt'**
  String get fontSizeUnit;

  /// No description provided for @backToHome.
  ///
  /// In en, this message translates to:
  /// **'Back to Home'**
  String get backToHome;

  /// No description provided for @modelDoesNotSupportFeature.
  ///
  /// In en, this message translates to:
  /// **'Current model does not support this feature'**
  String get modelDoesNotSupportFeature;

  /// No description provided for @cannotUseAppsInDeepThinking.
  ///
  /// In en, this message translates to:
  /// **'Cannot use apps in deep thinking mode'**
  String get cannotUseAppsInDeepThinking;

  /// No description provided for @selectFileToUpload.
  ///
  /// In en, this message translates to:
  /// **'Please select a file to upload'**
  String get selectFileToUpload;

  /// No description provided for @fileUploadNotImplemented.
  ///
  /// In en, this message translates to:
  /// **'File upload feature not implemented yet'**
  String get fileUploadNotImplemented;

  /// No description provided for @cannotGetFilePath.
  ///
  /// In en, this message translates to:
  /// **'Cannot get file path'**
  String get cannotGetFilePath;

  /// No description provided for @errorGettingUserInfo.
  ///
  /// In en, this message translates to:
  /// **'Error getting user information'**
  String get errorGettingUserInfo;

  /// No description provided for @webNoUpdateNeeded.
  ///
  /// In en, this message translates to:
  /// **'No update needed for web version'**
  String get webNoUpdateNeeded;

  /// No description provided for @newVersionAvailable.
  ///
  /// In en, this message translates to:
  /// **'New version available'**
  String get newVersionAvailable;

  /// No description provided for @alreadyLatestVersion.
  ///
  /// In en, this message translates to:
  /// **'Already using the latest version'**
  String get alreadyLatestVersion;

  /// No description provided for @checkUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to check for updates'**
  String get checkUpdateFailed;

  /// No description provided for @newVersionFound.
  ///
  /// In en, this message translates to:
  /// **'New Version Found'**
  String get newVersionFound;

  /// No description provided for @currentVersion.
  ///
  /// In en, this message translates to:
  /// **'Current Version'**
  String get currentVersion;

  /// No description provided for @latestVersion.
  ///
  /// In en, this message translates to:
  /// **'Latest Version'**
  String get latestVersion;

  /// No description provided for @later.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get later;

  /// No description provided for @updateNow.
  ///
  /// In en, this message translates to:
  /// **'Update Now'**
  String get updateNow;

  /// No description provided for @cannotOpenLink.
  ///
  /// In en, this message translates to:
  /// **'Cannot open link'**
  String get cannotOpenLink;

  /// No description provided for @confirmNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm New Password'**
  String get confirmNewPassword;

  /// No description provided for @pleaseConfirmNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Please confirm new password'**
  String get pleaseConfirmNewPassword;

  /// No description provided for @requestPasswordReset.
  ///
  /// In en, this message translates to:
  /// **'Request Password Reset'**
  String get requestPasswordReset;

  /// No description provided for @resetLinkWillBeSent.
  ///
  /// In en, this message translates to:
  /// **'We will send a reset link to your email'**
  String get resetLinkWillBeSent;

  /// No description provided for @confirmLogout.
  ///
  /// In en, this message translates to:
  /// **'Confirm Logout'**
  String get confirmLogout;

  /// No description provided for @logoutConfirmationMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to log out? This will clear all local data.'**
  String get logoutConfirmationMessage;

  /// No description provided for @unsupportedFileFormat.
  ///
  /// In en, this message translates to:
  /// **'Unsupported file format: {format}. Only txt and markdown files are supported.'**
  String unsupportedFileFormat(Object format);

  /// No description provided for @fileIsEmpty.
  ///
  /// In en, this message translates to:
  /// **'The file is empty.'**
  String get fileIsEmpty;

  /// No description provided for @fileParsingError.
  ///
  /// In en, this message translates to:
  /// **'Error parsing file. Please try again.'**
  String get fileParsingError;

  /// No description provided for @fileContent.
  ///
  /// In en, this message translates to:
  /// **'File Content'**
  String get fileContent;

  /// No description provided for @fileUploadSuccess.
  ///
  /// In en, this message translates to:
  /// **'File uploaded successfully. Content added to your message.'**
  String get fileUploadSuccess;

  /// No description provided for @appInstallEnvSetup.
  ///
  /// In en, this message translates to:
  /// **'Configure Environment Variables'**
  String get appInstallEnvSetup;

  /// No description provided for @editAppEnvironment.
  ///
  /// In en, this message translates to:
  /// **'Edit Environment Variables'**
  String get editAppEnvironment;

  /// No description provided for @environmentVariablesDescription.
  ///
  /// In en, this message translates to:
  /// **'Configure the environment variables needed for this application to function properly. These variables may include API keys, endpoints, or other configuration settings.'**
  String get environmentVariablesDescription;

  /// No description provided for @key.
  ///
  /// In en, this message translates to:
  /// **'Key'**
  String get key;

  /// No description provided for @value.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get value;

  /// No description provided for @addEnvironmentVariable.
  ///
  /// In en, this message translates to:
  /// **'Add Environment Variable'**
  String get addEnvironmentVariable;

  /// No description provided for @installWithEnv.
  ///
  /// In en, this message translates to:
  /// **'Install with Environment'**
  String get installWithEnv;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get saveChanges;

  /// No description provided for @editEnvironment.
  ///
  /// In en, this message translates to:
  /// **'Edit Environment'**
  String get editEnvironment;

  /// No description provided for @mcpEnabled.
  ///
  /// In en, this message translates to:
  /// **'MCP Enabled'**
  String get mcpEnabled;

  /// No description provided for @mcpDisabled.
  ///
  /// In en, this message translates to:
  /// **'MCP Disabled'**
  String get mcpDisabled;

  /// No description provided for @openSourceLicenses.
  ///
  /// In en, this message translates to:
  /// **'Open Source Licenses'**
  String get openSourceLicenses;

  /// No description provided for @license.
  ///
  /// In en, this message translates to:
  /// **'License'**
  String get license;

  /// No description provided for @visitWebsite.
  ///
  /// In en, this message translates to:
  /// **'Visit Website'**
  String get visitWebsite;

  /// No description provided for @usageGuideLabel.
  ///
  /// In en, this message translates to:
  /// **'Usage Guide:'**
  String get usageGuideLabel;

  /// No description provided for @shareSuccess.
  ///
  /// In en, this message translates to:
  /// **'Share successful'**
  String get shareSuccess;

  /// No description provided for @shareFailed.
  ///
  /// In en, this message translates to:
  /// **'Share failed'**
  String get shareFailed;

  /// No description provided for @thinking.
  ///
  /// In en, this message translates to:
  /// **'Thinking...'**
  String get thinking;

  /// No description provided for @mcpConfiguration.
  ///
  /// In en, this message translates to:
  /// **'MCP Configuration'**
  String get mcpConfiguration;

  /// No description provided for @mcpGlobalEnable.
  ///
  /// In en, this message translates to:
  /// **'Enable MCP Globally'**
  String get mcpGlobalEnable;

  /// No description provided for @quickActions.
  ///
  /// In en, this message translates to:
  /// **'Quick Actions'**
  String get quickActions;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'ja', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return AppLocalizationsEn();
    case 'ja': return AppLocalizationsJa();
    case 'zh': return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
