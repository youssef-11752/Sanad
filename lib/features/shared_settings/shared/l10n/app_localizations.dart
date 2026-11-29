import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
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
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Sanad'**
  String get appTitle;

  /// No description provided for @profileSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'My account and settings'**
  String get profileSettingsTitle;

  /// No description provided for @accountProvider.
  ///
  /// In en, this message translates to:
  /// **'Service provider account'**
  String get accountProvider;

  /// No description provided for @accountCustomer.
  ///
  /// In en, this message translates to:
  /// **'Customer account'**
  String get accountCustomer;

  /// No description provided for @yourAccount.
  ///
  /// In en, this message translates to:
  /// **'Your account'**
  String get yourAccount;

  /// No description provided for @personalProfile.
  ///
  /// In en, this message translates to:
  /// **'Personal profile'**
  String get personalProfile;

  /// No description provided for @personalProfileSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your name, phone number and details'**
  String get personalProfileSubtitle;

  /// No description provided for @personalProfileInfo.
  ///
  /// In en, this message translates to:
  /// **'Your profile details and editing screen will appear here.'**
  String get personalProfileInfo;

  /// No description provided for @profileWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Sanad'**
  String get profileWelcome;

  /// No description provided for @fullNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullNameLabel;

  /// No description provided for @phoneNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Mobile number'**
  String get phoneNumberLabel;

  /// No description provided for @cityLabel.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get cityLabel;

  /// No description provided for @districtLabel.
  ///
  /// In en, this message translates to:
  /// **'District'**
  String get districtLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @profilePasswordHint.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters, including a letter and a number.'**
  String get profilePasswordHint;

  /// No description provided for @profileOkay.
  ///
  /// In en, this message translates to:
  /// **'Okay, I understand'**
  String get profileOkay;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get editProfile;

  /// No description provided for @saveProfile.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveProfile;

  /// No description provided for @requiredField.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get requiredField;

  /// No description provided for @invalidPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid phone number'**
  String get invalidPhoneNumber;

  /// No description provided for @profileSaved.
  ///
  /// In en, this message translates to:
  /// **'Profile details updated'**
  String get profileSaved;

  /// No description provided for @passwordChangeUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Password changes need an account service connection.'**
  String get passwordChangeUnavailable;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @notificationsEnabled.
  ///
  /// In en, this message translates to:
  /// **'Order updates and notifications are on'**
  String get notificationsEnabled;

  /// No description provided for @notificationsDisabled.
  ///
  /// In en, this message translates to:
  /// **'Notifications are turned off'**
  String get notificationsDisabled;

  /// No description provided for @appPreferences.
  ///
  /// In en, this message translates to:
  /// **'App preferences'**
  String get appPreferences;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'English • Tap to change language'**
  String get languageSubtitle;

  /// No description provided for @privacyAndServicePolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy and service policy'**
  String get privacyAndServicePolicy;

  /// No description provided for @helpAndSupport.
  ///
  /// In en, this message translates to:
  /// **'Help and support'**
  String get helpAndSupport;

  /// No description provided for @helpAndSupportSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Contact the support team'**
  String get helpAndSupportSubtitle;

  /// No description provided for @helpAndSupportInfo.
  ///
  /// In en, this message translates to:
  /// **'The help screen and support contact details will appear here.'**
  String get helpAndSupportInfo;

  /// No description provided for @supportSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We are happy to help'**
  String get supportSubtitle;

  /// No description provided for @supportMessage.
  ///
  /// In en, this message translates to:
  /// **'If you have any issue, don\'t hesitate to call us at'**
  String get supportMessage;

  /// No description provided for @callUs.
  ///
  /// In en, this message translates to:
  /// **'Call us'**
  String get callUs;

  /// No description provided for @supportCallUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The phone app could not be opened on this device.'**
  String get supportCallUnavailable;

  /// No description provided for @backButtonTooltip.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get backButtonTooltip;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logout;

  /// No description provided for @logoutPrompt.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to log out?'**
  String get logoutPrompt;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @logoutNotConnected.
  ///
  /// In en, this message translates to:
  /// **'Connect this button to your real logout function.'**
  String get logoutNotConnected;

  /// No description provided for @appearanceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose the look you prefer.'**
  String get appearanceSubtitle;

  /// No description provided for @saveAppearance.
  ///
  /// In en, this message translates to:
  /// **'Save appearance'**
  String get saveAppearance;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'Use device settings'**
  String get themeSystem;

  /// No description provided for @themeSystemDescription.
  ///
  /// In en, this message translates to:
  /// **'Automatically follows your device theme.'**
  String get themeSystemDescription;

  /// No description provided for @selected.
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get selected;

  /// No description provided for @notSelected.
  ///
  /// In en, this message translates to:
  /// **'Not selected'**
  String get notSelected;

  /// No description provided for @appearancePrivacyNote.
  ///
  /// In en, this message translates to:
  /// **'Changing the appearance does not affect your account or orders. Your services stay the same.'**
  String get appearancePrivacyNote;

  /// No description provided for @languageTitle.
  ///
  /// In en, this message translates to:
  /// **'App language'**
  String get languageTitle;

  /// No description provided for @languageSlogan.
  ///
  /// In en, this message translates to:
  /// **'An experience you understand from the first word.'**
  String get languageSlogan;

  /// No description provided for @languageDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose the language you prefer. You can change it at any time.'**
  String get languageDescription;

  /// No description provided for @arabicLanguage.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get arabicLanguage;

  /// No description provided for @arabicLanguageDirection.
  ///
  /// In en, this message translates to:
  /// **'Right to left'**
  String get arabicLanguageDirection;

  /// No description provided for @englishLanguage.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get englishLanguage;

  /// No description provided for @englishLanguageDirection.
  ///
  /// In en, this message translates to:
  /// **'Left to right'**
  String get englishLanguageDirection;

  /// No description provided for @textPreview.
  ///
  /// In en, this message translates to:
  /// **'Text preview'**
  String get textPreview;

  /// No description provided for @sampleGreeting.
  ///
  /// In en, this message translates to:
  /// **'Hello! What do you need today?'**
  String get sampleGreeting;

  /// No description provided for @sampleGreetingDescription.
  ///
  /// In en, this message translates to:
  /// **'Request a service and follow your orders easily.'**
  String get sampleGreetingDescription;

  /// No description provided for @languagePrivacyNote.
  ///
  /// In en, this message translates to:
  /// **'Changing the language only updates the app interface. Your account details and requests stay the same.'**
  String get languagePrivacyNote;

  /// No description provided for @saveLanguage.
  ///
  /// In en, this message translates to:
  /// **'Save language'**
  String get saveLanguage;

  /// No description provided for @languageFooter.
  ///
  /// In en, this message translates to:
  /// **'Your language preference is saved for future sessions.'**
  String get languageFooter;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @services.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get services;

  /// No description provided for @categories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categories;

  /// No description provided for @orders.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get orders;

  /// No description provided for @myRequests.
  ///
  /// In en, this message translates to:
  /// **'My requests'**
  String get myRequests;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @privacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your privacy and rights'**
  String get privacyTitle;

  /// No description provided for @privacySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy and service policy • Updated 7 November 2026'**
  String get privacySubtitle;

  /// No description provided for @privacyNotice.
  ///
  /// In en, this message translates to:
  /// **'We want your experience to be clear and safe for everyone. This page explains the main points for both sides.'**
  String get privacyNotice;

  /// No description provided for @privacyDataHeading.
  ///
  /// In en, this message translates to:
  /// **'Your data and visit address'**
  String get privacyDataHeading;

  /// No description provided for @privacyDataBody.
  ///
  /// In en, this message translates to:
  /// **'We use your name, service details and visit address to coordinate a request. Before a request is accepted, only the information needed to check the service area and appointment is used. Your contact details are shared only as needed to arrange the visit.'**
  String get privacyDataBody;

  /// No description provided for @privacyPhotosHeading.
  ///
  /// In en, this message translates to:
  /// **'Work photos'**
  String get privacyPhotosHeading;

  /// No description provided for @privacyPhotosBody.
  ///
  /// In en, this message translates to:
  /// **'Uploading photos is optional. Photos can help explain the issue or show examples of completed work. Share only images relevant to the request, and avoid including private documents or unrelated personal information. Photos are not used for advertising in this sample policy.'**
  String get privacyPhotosBody;

  /// No description provided for @privacyBookingHeading.
  ///
  /// In en, this message translates to:
  /// **'Bookings and inspection fees'**
  String get privacyBookingHeading;

  /// No description provided for @privacyBookingBody.
  ///
  /// In en, this message translates to:
  /// **'Sending a request does not mean the booking is confirmed. Wait for the service provider to accept it. Any inspection fee should be shown before you submit the request. Repair work or spare parts are not included unless their price is clearly agreed in advance.'**
  String get privacyBookingBody;

  /// No description provided for @privacyResponsibilitiesHeading.
  ///
  /// In en, this message translates to:
  /// **'Customer and service provider responsibilities'**
  String get privacyResponsibilitiesHeading;

  /// No description provided for @privacyResponsibilitiesBody.
  ///
  /// In en, this message translates to:
  /// **'The customer should describe the issue accurately and provide safe access to the place or device. The service provider should confirm the agreed price and appointment before starting work. If a disagreement or service problem occurs, contact support so the team can help.'**
  String get privacyResponsibilitiesBody;

  /// No description provided for @privacyCancellationHeading.
  ///
  /// In en, this message translates to:
  /// **'Changes and cancellation'**
  String get privacyCancellationHeading;

  /// No description provided for @privacyCancellationBody.
  ///
  /// In en, this message translates to:
  /// **'You can request a cancellation before the service visit. For a nearby appointment or a provider delay, contact support to arrange an alternative. No additional fee should be charged without being explained and approved in advance.'**
  String get privacyCancellationBody;

  /// No description provided for @privacyRetentionHeading.
  ///
  /// In en, this message translates to:
  /// **'Data retention, deletion and support'**
  String get privacyRetentionHeading;

  /// No description provided for @privacyRetentionBody.
  ///
  /// In en, this message translates to:
  /// **'Some request records may need to be kept to resolve disputes or meet legal requirements. You can contact support to ask what data is held or request deletion where permitted. Open Help and support from your account to ask a question.'**
  String get privacyRetentionBody;

  /// No description provided for @privacyBack.
  ///
  /// In en, this message translates to:
  /// **'I understand — back to settings'**
  String get privacyBack;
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
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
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
