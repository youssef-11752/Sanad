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
    Locale('ar'),
    Locale('en')
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Sanad'**
  String get appName;

  /// No description provided for @splashTagline.
  ///
  /// In en, this message translates to:
  /// **'Every craft has its Sanad.'**
  String get splashTagline;

  /// No description provided for @splashFooter.
  ///
  /// In en, this message translates to:
  /// **'Sanad for every home'**
  String get splashFooter;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get phoneNumber;

  /// No description provided for @nationalId.
  ///
  /// In en, this message translates to:
  /// **'National ID'**
  String get nationalId;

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

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullName;

  /// No description provided for @city.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get city;

  /// No description provided for @area.
  ///
  /// In en, this message translates to:
  /// **'Area'**
  String get area;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome back to Sanad.'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Log in to your account, and leave the rest to us 😏 .'**
  String get loginSubtitle;

  /// No description provided for @forgotPasswordLink.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPasswordLink;

  /// No description provided for @loginButton.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get loginButton;

  /// No description provided for @dataSecurityNote.
  ///
  /// In en, this message translates to:
  /// **'Your data is safe. Your number and address are only shown to the professional after the visit is confirmed.'**
  String get dataSecurityNote;

  /// No description provided for @firstTimeHere.
  ///
  /// In en, this message translates to:
  /// **'First time here?'**
  String get firstTimeHere;

  /// No description provided for @createNewAccount.
  ///
  /// In en, this message translates to:
  /// **'Create a new account'**
  String get createNewAccount;

  /// No description provided for @termsAgreementNote.
  ///
  /// In en, this message translates to:
  /// **'By continuing, you agree to the Terms of Service and Privacy Policy.'**
  String get termsAgreementNote;

  /// No description provided for @registerTitle.
  ///
  /// In en, this message translates to:
  /// **'New account'**
  String get registerTitle;

  /// No description provided for @registerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to the Sanad circle'**
  String get registerSubtitle;

  /// No description provided for @passwordHint.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters, including a letter and a number.'**
  String get passwordHint;

  /// No description provided for @agreeToPrivacyAndTerms.
  ///
  /// In en, this message translates to:
  /// **'I agree to the Privacy Policy and Terms of Service'**
  String get agreeToPrivacyAndTerms;

  /// No description provided for @createAccountButton.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccountButton;

  /// No description provided for @haveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get haveAccount;

  /// No description provided for @forgotPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Forgot password'**
  String get forgotPasswordTitle;

  /// No description provided for @enterYourEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter your Email '**
  String get enterYourEmail;

  /// No description provided for @sendOtpButton.
  ///
  /// In en, this message translates to:
  /// **'Send code'**
  String get sendOtpButton;

  /// No description provided for @verifyOtpButton.
  ///
  /// In en, this message translates to:
  /// **'Verify Your OTP'**
  String get verifyOtpButton;

  /// No description provided for @otpTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your code'**
  String get otpTitle;

  /// No description provided for @otpMessage.
  ///
  /// In en, this message translates to:
  /// **'We sent a 6-digit verification code to You Make sure you enter the correct code.'**
  String get otpMessage;

  /// No description provided for @otpResendButton.
  ///
  /// In en, this message translates to:
  /// **'Resend code'**
  String get otpResendButton;

  /// No description provided for @newPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPasswordTitle;

  /// No description provided for @enterNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Please enter a new password'**
  String get enterNewPassword;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPassword;

  /// No description provided for @doneButton.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get doneButton;

  /// No description provided for @passwordResetSuccessPrefix.
  ///
  /// In en, this message translates to:
  /// **'Your password has been reset successfully. Please '**
  String get passwordResetSuccessPrefix;

  /// No description provided for @passwordResetSuccessAction.
  ///
  /// In en, this message translates to:
  /// **'log in'**
  String get passwordResetSuccessAction;

  /// No description provided for @goToLoginButton.
  ///
  /// In en, this message translates to:
  /// **'Go to login'**
  String get goToLoginButton;

  /// No description provided for @hintFullName.
  ///
  /// In en, this message translates to:
  /// **'e.g. Mariam Hassan'**
  String get hintFullName;

  /// No description provided for @hintPhone.
  ///
  /// In en, this message translates to:
  /// **'01135045965'**
  String get hintPhone;

  /// No description provided for @hintNationalId.
  ///
  /// In en, this message translates to:
  /// **'14 digits'**
  String get hintNationalId;

  /// No description provided for @hintEmail.
  ///
  /// In en, this message translates to:
  /// **'example@gmail.com'**
  String get hintEmail;

  /// No description provided for @hintCity.
  ///
  /// In en, this message translates to:
  /// **'Select your city'**
  String get hintCity;

  /// No description provided for @hintArea.
  ///
  /// In en, this message translates to:
  /// **'Select your area'**
  String get hintArea;

  /// No description provided for @hintPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get hintPassword;

  /// No description provided for @hintConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Re-enter your password'**
  String get hintConfirmPassword;

  /// No description provided for @hintOtp.
  ///
  /// In en, this message translates to:
  /// **'Enter the code'**
  String get hintOtp;

  /// No description provided for @errorFieldRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get errorFieldRequired;

  /// No description provided for @errorInvalidPhone.
  ///
  /// In en, this message translates to:
  /// **'Invalid phone number'**
  String get errorInvalidPhone;

  /// No description provided for @errorInvalidNationalId.
  ///
  /// In en, this message translates to:
  /// **'Invalid national ID'**
  String get errorInvalidNationalId;

  /// No description provided for @errorInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Invalid email'**
  String get errorInvalidEmail;

  /// No description provided for @errorPasswordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters'**
  String get errorPasswordTooShort;

  /// No description provided for @errorPasswordWeak.
  ///
  /// In en, this message translates to:
  /// **'Password must include a letter and a number'**
  String get errorPasswordWeak;

  /// No description provided for @errorPasswordsNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get errorPasswordsNotMatch;

  /// No description provided for @errorInvalidOtp.
  ///
  /// In en, this message translates to:
  /// **'Invalid code'**
  String get errorInvalidOtp;

  /// No description provided for @errorMustAgreeTerms.
  ///
  /// In en, this message translates to:
  /// **'You must agree to the Privacy Policy and Terms of Service'**
  String get errorMustAgreeTerms;

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Sanad'**
  String get appTitle;

  /// No description provided for @homeTitle.
  ///
  /// In en, this message translates to:
  /// **'Sanad home'**
  String get homeTitle;

  /// No description provided for @counterMessage.
  ///
  /// In en, this message translates to:
  /// **'You have pushed the button this many times:'**
  String get counterMessage;

  /// No description provided for @increment.
  ///
  /// In en, this message translates to:
  /// **'Increment'**
  String get increment;

  /// No description provided for @changeLanguage.
  ///
  /// In en, this message translates to:
  /// **'Change language'**
  String get changeLanguage;

  /// No description provided for @languageArabic.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get languageArabic;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @requestsTitle.
  ///
  /// In en, this message translates to:
  /// **'My requests'**
  String get requestsTitle;

  /// No description provided for @requestsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'All your requests and appointments in one place'**
  String get requestsSubtitle;

  /// No description provided for @noCustomerRequests.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t submitted any requests yet'**
  String get noCustomerRequests;

  /// No description provided for @noCustomerRequestsDescription.
  ///
  /// In en, this message translates to:
  /// **'Your service requests will appear here.'**
  String get noCustomerRequestsDescription;

  /// No description provided for @requestsLoginRequired.
  ///
  /// In en, this message translates to:
  /// **'Log in to view your requests.'**
  String get requestsLoginRequired;

  /// No description provided for @requestDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Request details'**
  String get requestDetailsTitle;

  /// No description provided for @requestIdLabel.
  ///
  /// In en, this message translates to:
  /// **'Request ID'**
  String get requestIdLabel;

  /// No description provided for @requestServiceTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Service type'**
  String get requestServiceTypeLabel;

  /// No description provided for @requestStatusLabel.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get requestStatusLabel;

  /// No description provided for @requestDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get requestDateLabel;

  /// No description provided for @requestAddressLabel.
  ///
  /// In en, this message translates to:
  /// **'Detailed address'**
  String get requestAddressLabel;

  /// No description provided for @requestServiceUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Service not specified'**
  String get requestServiceUnavailable;

  /// No description provided for @requestDateUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Date not set'**
  String get requestDateUnavailable;

  /// No description provided for @requestConfirmedStatus.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get requestConfirmedStatus;

  /// No description provided for @requestInProgressStatus.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get requestInProgressStatus;

  /// No description provided for @requestCancelledStatus.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get requestCancelledStatus;

  /// No description provided for @requestUnknownStatus.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get requestUnknownStatus;

  /// No description provided for @closeButton.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get closeButton;

  /// No description provided for @currentRequestsTab.
  ///
  /// In en, this message translates to:
  /// **'Current (${count})'**
  String currentRequestsTab(int count);

  /// No description provided for @pastRequestsTab.
  ///
  /// In en, this message translates to:
  /// **'Previous (${count})'**
  String pastRequestsTab(int count);

  /// No description provided for @noCurrentOrders.
  ///
  /// In en, this message translates to:
  /// **'No current orders.'**
  String get noCurrentOrders;

  /// No description provided for @noPreviousOrders.
  ///
  /// In en, this message translates to:
  /// **'No previous orders.'**
  String get noPreviousOrders;

  /// No description provided for @ordersLoadError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your orders.'**
  String get ordersLoadError;

  /// No description provided for @retryButton.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retryButton;

  /// No description provided for @backNavigation.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get backNavigation;

  /// No description provided for @deleteRequestTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete request'**
  String get deleteRequestTooltip;

  /// No description provided for @deleteRequestTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete request'**
  String get deleteRequestTitle;

  /// No description provided for @deleteRequestConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this request? This cannot be undone.'**
  String get deleteRequestConfirmation;

  /// No description provided for @deleteButton.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteButton;

  /// No description provided for @cancelButton.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancelButton;

  /// No description provided for @requestDeletedMessage.
  ///
  /// In en, this message translates to:
  /// **'The request was deleted.'**
  String get requestDeletedMessage;

  /// No description provided for @requestDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t delete the request. It may have been assigned to a provider.'**
  String get requestDeleteError;

  /// No description provided for @currentOrdersSection.
  ///
  /// In en, this message translates to:
  /// **'Current requests'**
  String get currentOrdersSection;

  /// No description provided for @pastVisitsSection.
  ///
  /// In en, this message translates to:
  /// **'Your previous visits'**
  String get pastVisitsSection;

  /// No description provided for @pendingStatus.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pendingStatus;

  /// No description provided for @fulfilledStatus.
  ///
  /// In en, this message translates to:
  /// **'Fulfilled'**
  String get fulfilledStatus;

  /// No description provided for @newRequestButton.
  ///
  /// In en, this message translates to:
  /// **'Request a new service'**
  String get newRequestButton;

  /// No description provided for @newRequestComingSoon.
  ///
  /// In en, this message translates to:
  /// **'New request creation is coming soon'**
  String get newRequestComingSoon;

  /// No description provided for @homeNavigation.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeNavigation;

  /// No description provided for @categoriesNavigation.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categoriesNavigation;

  /// No description provided for @myRequestsNavigation.
  ///
  /// In en, this message translates to:
  /// **'My requests'**
  String get myRequestsNavigation;

  /// No description provided for @accountNavigation.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get accountNavigation;

  /// No description provided for @categoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'All categories'**
  String get categoriesTitle;

  /// No description provided for @categoriesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose the service you need'**
  String get categoriesSubtitle;

  /// No description provided for @homeServicesLabel.
  ///
  /// In en, this message translates to:
  /// **'Home services'**
  String get homeServicesLabel;

  /// No description provided for @categoriesSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search for a service or issue'**
  String get categoriesSearchHint;

  /// No description provided for @categoriesNoResults.
  ///
  /// In en, this message translates to:
  /// **'No categories match your search'**
  String get categoriesNoResults;

  /// No description provided for @homeSearchNoResults.
  ///
  /// In en, this message translates to:
  /// **'No services match your search'**
  String get homeSearchNoResults;

  /// No description provided for @allRequestsLink.
  ///
  /// In en, this message translates to:
  /// **'All requests'**
  String get allRequestsLink;

  /// No description provided for @homeAddressTitle.
  ///
  /// In en, this message translates to:
  /// **'Service address'**
  String get homeAddressTitle;

  /// No description provided for @homeAddressLocation.
  ///
  /// In en, this message translates to:
  /// **'Nasr City, Cairo'**
  String get homeAddressLocation;

  /// No description provided for @homeSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search for a service'**
  String get homeSearchHint;

  /// No description provided for @allServices.
  ///
  /// In en, this message translates to:
  /// **'All services'**
  String get allServices;

  /// No description provided for @trackRequest.
  ///
  /// In en, this message translates to:
  /// **'Track request'**
  String get trackRequest;

  /// No description provided for @homeBannerEyebrow.
  ///
  /// In en, this message translates to:
  /// **'Skilled help, closer with Sanad'**
  String get homeBannerEyebrow;

  /// No description provided for @homeBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'A skilled professional for every repair'**
  String get homeBannerTitle;

  /// No description provided for @homeBannerDescription.
  ///
  /// In en, this message translates to:
  /// **'Trusted professionals for all your home services'**
  String get homeBannerDescription;

  /// No description provided for @homeRequestServiceButton.
  ///
  /// In en, this message translates to:
  /// **'Request a service'**
  String get homeRequestServiceButton;

  /// No description provided for @homeServicePrompt.
  ///
  /// In en, this message translates to:
  /// **'What service do you need today?'**
  String get homeServicePrompt;

  /// No description provided for @homeRecommendedProviders.
  ///
  /// In en, this message translates to:
  /// **'Recommended professionals'**
  String get homeRecommendedProviders;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get viewAll;

  /// No description provided for @homeProviderSpecialty.
  ///
  /// In en, this message translates to:
  /// **'Home appliance repair specialist'**
  String get homeProviderSpecialty;

  /// No description provided for @homeResponseTime.
  ///
  /// In en, this message translates to:
  /// **'Available in 30 minutes'**
  String get homeResponseTime;

  /// No description provided for @providerRating.
  ///
  /// In en, this message translates to:
  /// **'${rating} (${count} reviews)'**
  String providerRating(String rating, int count);

  /// No description provided for @providerExperience.
  ///
  /// In en, this message translates to:
  /// **'${years} years of experience'**
  String providerExperience(int years);

  /// No description provided for @providerAvailableToday.
  ///
  /// In en, this message translates to:
  /// **'Available today'**
  String get providerAvailableToday;

  /// No description provided for @providerAvailableTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Available tomorrow'**
  String get providerAvailableTomorrow;

  /// No description provided for @providerVisitPrice.
  ///
  /// In en, this message translates to:
  /// **'EGP ${price} per visit'**
  String providerVisitPrice(int price);

  /// No description provided for @newRequestTitle.
  ///
  /// In en, this message translates to:
  /// **'New service request'**
  String get newRequestTitle;

  /// No description provided for @requestCategoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Service category'**
  String get requestCategoryLabel;

  /// No description provided for @requestCityLabel.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get requestCityLabel;

  /// No description provided for @requestTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Request title'**
  String get requestTitleLabel;

  /// No description provided for @requestDetailsLabel.
  ///
  /// In en, this message translates to:
  /// **'Problem details'**
  String get requestDetailsLabel;

  /// No description provided for @chooseRequestCategory.
  ///
  /// In en, this message translates to:
  /// **'Choose a service category'**
  String get chooseRequestCategory;

  /// No description provided for @chooseRequestCity.
  ///
  /// In en, this message translates to:
  /// **'Choose a city'**
  String get chooseRequestCity;

  /// No description provided for @requestSubmitButton.
  ///
  /// In en, this message translates to:
  /// **'Submit request'**
  String get requestSubmitButton;

  /// No description provided for @requestOptionsError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load services and cities.'**
  String get requestOptionsError;

  /// No description provided for @requestCreateError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t create the request.'**
  String get requestCreateError;

  /// No description provided for @requestCreatedMessage.
  ///
  /// In en, this message translates to:
  /// **'Your request was submitted successfully.'**
  String get requestCreatedMessage;

  /// No description provided for @requestNoCategories.
  ///
  /// In en, this message translates to:
  /// **'No categories found. Check the data and Supabase read access.'**
  String get requestNoCategories;

  /// No description provided for @requestNoCities.
  ///
  /// In en, this message translates to:
  /// **'No cities found. Check the data and Supabase read access.'**
  String get requestNoCities;

  /// No description provided for @navigationComingSoon.
  ///
  /// In en, this message translates to:
  /// **'This section is coming soon'**
  String get navigationComingSoon;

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

  /// No description provided for @profileSaveError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save profile details.'**
  String get profileSaveError;

  /// No description provided for @profileLoadError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your profile.'**
  String get profileLoadError;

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

  /// No description provided for @logoutError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t sign out.'**
  String get logoutError;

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
  /// **'Your language preference is saved for this app session.'**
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

  /// No description provided for @providerServicesNavigation.
  ///
  /// In en, this message translates to:
  /// **'My services'**
  String get providerServicesNavigation;

  /// No description provided for @providerOrdersNavigation.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get providerOrdersNavigation;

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

  /// No description provided for @categoryComingSoon.
  ///
  /// In en, this message translates to:
  /// **'${category} services are coming soon'**
  String categoryComingSoon(String category);

  /// No description provided for @applianceCategory.
  ///
  /// In en, this message translates to:
  /// **'Home appliance maintenance'**
  String get applianceCategory;

  /// No description provided for @applianceCategoryDescription.
  ///
  /// In en, this message translates to:
  /// **'Repair and maintenance for home appliances'**
  String get applianceCategoryDescription;

  /// No description provided for @paintingCategory.
  ///
  /// In en, this message translates to:
  /// **'Painting'**
  String get paintingCategory;

  /// No description provided for @paintingCategoryDescription.
  ///
  /// In en, this message translates to:
  /// **'Painting, decor, and wall renovations'**
  String get paintingCategoryDescription;

  /// No description provided for @carpentryCategory.
  ///
  /// In en, this message translates to:
  /// **'Carpentry'**
  String get carpentryCategory;

  /// No description provided for @carpentryCategoryDescription.
  ///
  /// In en, this message translates to:
  /// **'Home furniture repair and carpentry'**
  String get carpentryCategoryDescription;

  /// No description provided for @electricalCategory.
  ///
  /// In en, this message translates to:
  /// **'Electrical'**
  String get electricalCategory;

  /// No description provided for @electricalCategoryDescription.
  ///
  /// In en, this message translates to:
  /// **'Home wiring, lighting, switches, and panels'**
  String get electricalCategoryDescription;

  /// No description provided for @airConditioningCategory.
  ///
  /// In en, this message translates to:
  /// **'Air conditioning'**
  String get airConditioningCategory;

  /// No description provided for @airConditioningCategoryDescription.
  ///
  /// In en, this message translates to:
  /// **'Air conditioner repair and installation'**
  String get airConditioningCategoryDescription;

  /// No description provided for @plumbingCategory.
  ///
  /// In en, this message translates to:
  /// **'Plumbing'**
  String get plumbingCategory;

  /// No description provided for @plumbingCategoryDescription.
  ///
  /// In en, this message translates to:
  /// **'Leak repair and pipe installation'**
  String get plumbingCategoryDescription;

  /// No description provided for @dbCatPlumbing.
  ///
  /// In en, this message translates to:
  /// **'Plumbing'**
  String get dbCatPlumbing;

  /// No description provided for @dbCatAppliances.
  ///
  /// In en, this message translates to:
  /// **'Home appliance maintenance'**
  String get dbCatAppliances;

  /// No description provided for @dbCatPainting.
  ///
  /// In en, this message translates to:
  /// **'Painting'**
  String get dbCatPainting;

  /// No description provided for @dbCatCarpentry.
  ///
  /// In en, this message translates to:
  /// **'Carpentry'**
  String get dbCatCarpentry;

  /// No description provided for @dbCatElectrical.
  ///
  /// In en, this message translates to:
  /// **'Electrical'**
  String get dbCatElectrical;

  /// No description provided for @dbCatAirConditioning.
  ///
  /// In en, this message translates to:
  /// **'Air conditioning'**
  String get dbCatAirConditioning;

  /// No description provided for @dbDivWaterLeaks.
  ///
  /// In en, this message translates to:
  /// **'Water leaks'**
  String get dbDivWaterLeaks;

  /// No description provided for @dbDivCloggedDrains.
  ///
  /// In en, this message translates to:
  /// **'Clogged drains'**
  String get dbDivCloggedDrains;

  /// No description provided for @dbDivBrokenPipes.
  ///
  /// In en, this message translates to:
  /// **'Broken pipes'**
  String get dbDivBrokenPipes;

  /// No description provided for @dbDivToilets.
  ///
  /// In en, this message translates to:
  /// **'Toilets'**
  String get dbDivToilets;

  /// No description provided for @dbDivWashingMachines.
  ///
  /// In en, this message translates to:
  /// **'Washing machines'**
  String get dbDivWashingMachines;

  /// No description provided for @dbDivRefrigerators.
  ///
  /// In en, this message translates to:
  /// **'Refrigerators'**
  String get dbDivRefrigerators;

  /// No description provided for @dbDivGasStoves.
  ///
  /// In en, this message translates to:
  /// **'Gas stoves'**
  String get dbDivGasStoves;

  /// No description provided for @dbDivWaterHeaters.
  ///
  /// In en, this message translates to:
  /// **'Water heaters'**
  String get dbDivWaterHeaters;

  /// No description provided for @dbDivMicrowaves.
  ///
  /// In en, this message translates to:
  /// **'Microwaves'**
  String get dbDivMicrowaves;

  /// No description provided for @dbDivWallPainting.
  ///
  /// In en, this message translates to:
  /// **'Wall painting'**
  String get dbDivWallPainting;

  /// No description provided for @dbDivCeilingPainting.
  ///
  /// In en, this message translates to:
  /// **'Ceiling painting'**
  String get dbDivCeilingPainting;

  /// No description provided for @dbDivExteriorPainting.
  ///
  /// In en, this message translates to:
  /// **'Exterior painting'**
  String get dbDivExteriorPainting;

  /// No description provided for @dbDivWallpaper.
  ///
  /// In en, this message translates to:
  /// **'Wallpaper installation'**
  String get dbDivWallpaper;

  /// No description provided for @dbDivFurnitureRepair.
  ///
  /// In en, this message translates to:
  /// **'Furniture repair'**
  String get dbDivFurnitureRepair;

  /// No description provided for @dbDivDoorInstallation.
  ///
  /// In en, this message translates to:
  /// **'Door installation'**
  String get dbDivDoorInstallation;

  /// No description provided for @dbDivWindowRepair.
  ///
  /// In en, this message translates to:
  /// **'Window repair'**
  String get dbDivWindowRepair;

  /// No description provided for @dbDivCabinetMaking.
  ///
  /// In en, this message translates to:
  /// **'Cabinet making'**
  String get dbDivCabinetMaking;

  /// No description provided for @dbDivWiring.
  ///
  /// In en, this message translates to:
  /// **'Wiring installation'**
  String get dbDivWiring;

  /// No description provided for @dbDivElectricalRepairs.
  ///
  /// In en, this message translates to:
  /// **'Electrical repairs'**
  String get dbDivElectricalRepairs;

  /// No description provided for @dbDivLighting.
  ///
  /// In en, this message translates to:
  /// **'Lighting installation'**
  String get dbDivLighting;

  /// No description provided for @dbDivSocketRepairs.
  ///
  /// In en, this message translates to:
  /// **'Socket repairs'**
  String get dbDivSocketRepairs;

  /// No description provided for @dbDivCircuitBreaker.
  ///
  /// In en, this message translates to:
  /// **'Circuit breaker maintenance'**
  String get dbDivCircuitBreaker;

  /// No description provided for @dbDivAcInstallation.
  ///
  /// In en, this message translates to:
  /// **'AC installation'**
  String get dbDivAcInstallation;

  /// No description provided for @dbDivMaintenance.
  ///
  /// In en, this message translates to:
  /// **'Maintenance'**
  String get dbDivMaintenance;

  /// No description provided for @dbDivGasRefilling.
  ///
  /// In en, this message translates to:
  /// **'Gas refilling'**
  String get dbDivGasRefilling;

  /// No description provided for @dbDivFilterCleaning.
  ///
  /// In en, this message translates to:
  /// **'Filter cleaning'**
  String get dbDivFilterCleaning;

  /// No description provided for @dbCityCairo.
  ///
  /// In en, this message translates to:
  /// **'Cairo'**
  String get dbCityCairo;

  /// No description provided for @dbCityNewYork.
  ///
  /// In en, this message translates to:
  /// **'New York'**
  String get dbCityNewYork;

  /// No description provided for @dbCountryEgypt.
  ///
  /// In en, this message translates to:
  /// **'Egypt'**
  String get dbCountryEgypt;

  /// No description provided for @dbCountryUsa.
  ///
  /// In en, this message translates to:
  /// **'United States of America'**
  String get dbCountryUsa;

  /// No description provided for @dbUserClient.
  ///
  /// In en, this message translates to:
  /// **'Client'**
  String get dbUserClient;

  /// No description provided for @dbUserProvider.
  ///
  /// In en, this message translates to:
  /// **'Provider'**
  String get dbUserProvider;

  /// No description provided for @dbUserAdmin.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get dbUserAdmin;

  /// No description provided for @periodMorning.
  ///
  /// In en, this message translates to:
  /// **'AM'**
  String get periodMorning;

  /// No description provided for @periodNoon.
  ///
  /// In en, this message translates to:
  /// **'PM'**
  String get periodNoon;

  /// No description provided for @periodEvening.
  ///
  /// In en, this message translates to:
  /// **'PM'**
  String get periodEvening;

  /// No description provided for @statusPending.
  ///
  /// In en, this message translates to:
  /// **'Awaiting confirmation'**
  String get statusPending;

  /// No description provided for @statusAccepted.
  ///
  /// In en, this message translates to:
  /// **'Visit scheduled'**
  String get statusAccepted;

  /// No description provided for @statusInProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get statusInProgress;

  /// No description provided for @statusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get statusCompleted;

  /// No description provided for @statusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get statusCancelled;

  /// No description provided for @statusUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get statusUnknown;

  /// No description provided for @month1.
  ///
  /// In en, this message translates to:
  /// **'January'**
  String get month1;

  /// No description provided for @month2.
  ///
  /// In en, this message translates to:
  /// **'February'**
  String get month2;

  /// No description provided for @month3.
  ///
  /// In en, this message translates to:
  /// **'March'**
  String get month3;

  /// No description provided for @month4.
  ///
  /// In en, this message translates to:
  /// **'April'**
  String get month4;

  /// No description provided for @month5.
  ///
  /// In en, this message translates to:
  /// **'May'**
  String get month5;

  /// No description provided for @month6.
  ///
  /// In en, this message translates to:
  /// **'June'**
  String get month6;

  /// No description provided for @month7.
  ///
  /// In en, this message translates to:
  /// **'July'**
  String get month7;

  /// No description provided for @month8.
  ///
  /// In en, this message translates to:
  /// **'August'**
  String get month8;

  /// No description provided for @month9.
  ///
  /// In en, this message translates to:
  /// **'September'**
  String get month9;

  /// No description provided for @month10.
  ///
  /// In en, this message translates to:
  /// **'October'**
  String get month10;

  /// No description provided for @month11.
  ///
  /// In en, this message translates to:
  /// **'November'**
  String get month11;

  /// No description provided for @month12.
  ///
  /// In en, this message translates to:
  /// **'December'**
  String get month12;

  /// No description provided for @weekday1.
  ///
  /// In en, this message translates to:
  /// **'Monday'**
  String get weekday1;

  /// No description provided for @weekday2.
  ///
  /// In en, this message translates to:
  /// **'Tuesday'**
  String get weekday2;

  /// No description provided for @weekday3.
  ///
  /// In en, this message translates to:
  /// **'Wednesday'**
  String get weekday3;

  /// No description provided for @weekday4.
  ///
  /// In en, this message translates to:
  /// **'Thursday'**
  String get weekday4;

  /// No description provided for @weekday5.
  ///
  /// In en, this message translates to:
  /// **'Friday'**
  String get weekday5;

  /// No description provided for @weekday6.
  ///
  /// In en, this message translates to:
  /// **'Saturday'**
  String get weekday6;

  /// No description provided for @weekday7.
  ///
  /// In en, this message translates to:
  /// **'Sunday'**
  String get weekday7;

  /// No description provided for @currencyEgp.
  ///
  /// In en, this message translates to:
  /// **'EGP'**
  String get currencyEgp;

  /// No description provided for @moneyAmount.
  ///
  /// In en, this message translates to:
  /// **'${amount} EGP'**
  String moneyAmount(String amount);

  /// No description provided for @dialogErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get dialogErrorTitle;

  /// No description provided for @dialogSuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get dialogSuccessTitle;

  /// No description provided for @dialogWarningTitle.
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get dialogWarningTitle;

  /// No description provided for @authUnknownUserType.
  ///
  /// In en, this message translates to:
  /// **'Unknown user type!'**
  String get authUnknownUserType;

  /// No description provided for @authInvalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Incorrect email or password.'**
  String get authInvalidCredentials;

  /// No description provided for @authEmailNotConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Please confirm your email first. Check your inbox.'**
  String get authEmailNotConfirmed;

  /// No description provided for @authLoginFailed.
  ///
  /// In en, this message translates to:
  /// **'Login failed. Please try again.'**
  String get authLoginFailed;

  /// No description provided for @authLoginConnectionFailed.
  ///
  /// In en, this message translates to:
  /// **'Login failed. Please check your connection and try again.'**
  String get authLoginConnectionFailed;

  /// No description provided for @authEmailAlreadyRegistered.
  ///
  /// In en, this message translates to:
  /// **'This email is already registered. Try logging in instead.'**
  String get authEmailAlreadyRegistered;

  /// No description provided for @authAccountCreated.
  ///
  /// In en, this message translates to:
  /// **'Account created. Please check your email to confirm it.'**
  String get authAccountCreated;

  /// No description provided for @authSignupConnectionFailed.
  ///
  /// In en, this message translates to:
  /// **'Sign up failed. Please check your connection and try again.'**
  String get authSignupConnectionFailed;

  /// No description provided for @authCodeSent.
  ///
  /// In en, this message translates to:
  /// **'We sent a code to your email'**
  String get authCodeSent;

  /// No description provided for @authSendCodeFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not send the code. Please check your connection and try again.'**
  String get authSendCodeFailed;

  /// No description provided for @authVerifyCodeFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not verify the code. Please check your connection and try again.'**
  String get authVerifyCodeFailed;

  /// No description provided for @authPasswordUpdated.
  ///
  /// In en, this message translates to:
  /// **'Password updated successfully'**
  String get authPasswordUpdated;

  /// No description provided for @authPasswordUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not update your password. Please check your connection and try again.'**
  String get authPasswordUpdateFailed;

  /// No description provided for @authAcceptPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Please accept the Privacy Policy'**
  String get authAcceptPrivacy;

  /// No description provided for @homeProviderTitle.
  ///
  /// In en, this message translates to:
  /// **'Home Provider'**
  String get homeProviderTitle;

  /// No description provided for @noUser.
  ///
  /// In en, this message translates to:
  /// **'No user'**
  String get noUser;

  /// No description provided for @valNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Name is required'**
  String get valNameRequired;

  /// No description provided for @valNameShort.
  ///
  /// In en, this message translates to:
  /// **'Name must be at least 3 characters'**
  String get valNameShort;

  /// No description provided for @valNameLong.
  ///
  /// In en, this message translates to:
  /// **'Name must not exceed 30 characters'**
  String get valNameLong;

  /// No description provided for @valEmailRequired.
  ///
  /// In en, this message translates to:
  /// **'Email is required'**
  String get valEmailRequired;

  /// No description provided for @valEmailLong.
  ///
  /// In en, this message translates to:
  /// **'Email is too long'**
  String get valEmailLong;

  /// No description provided for @valEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Email must be valid and end with .com'**
  String get valEmailInvalid;

  /// No description provided for @valCityRequired.
  ///
  /// In en, this message translates to:
  /// **'City is required'**
  String get valCityRequired;

  /// No description provided for @valCityShort.
  ///
  /// In en, this message translates to:
  /// **'City must be at least 3 characters'**
  String get valCityShort;

  /// No description provided for @valCityLong.
  ///
  /// In en, this message translates to:
  /// **'City must not exceed 15 characters'**
  String get valCityLong;

  /// No description provided for @valAreaRequired.
  ///
  /// In en, this message translates to:
  /// **'Area is required'**
  String get valAreaRequired;

  /// No description provided for @valAreaShort.
  ///
  /// In en, this message translates to:
  /// **'Area must be at least 3 characters'**
  String get valAreaShort;

  /// No description provided for @valAreaLong.
  ///
  /// In en, this message translates to:
  /// **'Area must not exceed 15 characters'**
  String get valAreaLong;

  /// No description provided for @valPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Password is required'**
  String get valPasswordRequired;

  /// No description provided for @valPasswordSpaces.
  ///
  /// In en, this message translates to:
  /// **'Password must not contain spaces'**
  String get valPasswordSpaces;

  /// No description provided for @valPasswordShort.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters'**
  String get valPasswordShort;

  /// No description provided for @valPasswordLong.
  ///
  /// In en, this message translates to:
  /// **'Password must not exceed 64 characters'**
  String get valPasswordLong;

  /// No description provided for @valPasswordLetter.
  ///
  /// In en, this message translates to:
  /// **'Password must include at least one letter'**
  String get valPasswordLetter;

  /// No description provided for @valPasswordNumber.
  ///
  /// In en, this message translates to:
  /// **'Password must include at least one number'**
  String get valPasswordNumber;

  /// No description provided for @valOtpRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter the code'**
  String get valOtpRequired;

  /// No description provided for @valOtpSixDigits.
  ///
  /// In en, this message translates to:
  /// **'Enter exactly 6 digits'**
  String get valOtpSixDigits;

  /// No description provided for @noMatchingServices.
  ///
  /// In en, this message translates to:
  /// **'No services match your search'**
  String get noMatchingServices;

  /// No description provided for @couldNotLoadProviders.
  ///
  /// In en, this message translates to:
  /// **'Could not load providers.'**
  String get couldNotLoadProviders;

  /// No description provided for @noProvidersAvailable.
  ///
  /// In en, this message translates to:
  /// **'No providers are available right now.'**
  String get noProvidersAvailable;

  /// No description provided for @noOrdersYet.
  ///
  /// In en, this message translates to:
  /// **'You have no orders yet'**
  String get noOrdersYet;

  /// No description provided for @serviceRequestDefault.
  ///
  /// In en, this message translates to:
  /// **'Service request'**
  String get serviceRequestDefault;

  /// No description provided for @dateNotSet.
  ///
  /// In en, this message translates to:
  /// **'Date not set'**
  String get dateNotSet;

  /// No description provided for @timeSlotFromTo.
  ///
  /// In en, this message translates to:
  /// **'from ${from} to ${to} ${period}'**
  String timeSlotFromTo(String from, String to, String period);

  /// No description provided for @reviewsCountSuffix.
  ///
  /// In en, this message translates to:
  /// **'{count} reviews'**
  String get reviewsCountSuffix;

  /// No description provided for @distanceAwayKm.
  ///
  /// In en, this message translates to:
  /// **'${km} km away'**
  String distanceAwayKm(String km);

  /// No description provided for @specialistOf.
  ///
  /// In en, this message translates to:
  /// **'${category} specialist'**
  String specialistOf(String category);

  /// No description provided for @requestUpdatedOk.
  ///
  /// In en, this message translates to:
  /// **'Request updated successfully'**
  String get requestUpdatedOk;

  /// No description provided for @requestUpdatedRefreshFailed.
  ///
  /// In en, this message translates to:
  /// **'Request updated, but the list could not be refreshed. Pull down to refresh.'**
  String get requestUpdatedRefreshFailed;

  /// No description provided for @requestUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not update the request: ${error}'**
  String requestUpdateFailed(String error);

  /// No description provided for @cancelRequestQuestion.
  ///
  /// In en, this message translates to:
  /// **'Cancel the request?'**
  String get cancelRequestQuestion;

  /// No description provided for @cancelRequestBody.
  ///
  /// In en, this message translates to:
  /// **'The request will be cancelled and kept in your request history.'**
  String get cancelRequestBody;

  /// No description provided for @cancelRequestBodyWithCode.
  ///
  /// In en, this message translates to:
  /// **'Request ${code} will be cancelled and kept in your request history.'**
  String cancelRequestBodyWithCode(String code);

  /// No description provided for @confirmCancellation.
  ///
  /// In en, this message translates to:
  /// **'Confirm cancellation'**
  String get confirmCancellation;

  /// No description provided for @requestCancelledOk.
  ///
  /// In en, this message translates to:
  /// **'Request cancelled'**
  String get requestCancelledOk;

  /// No description provided for @requestCancelledRefreshFailed.
  ///
  /// In en, this message translates to:
  /// **'Request cancelled, but the list could not be refreshed. Pull down to refresh.'**
  String get requestCancelledRefreshFailed;

  /// No description provided for @requestCancelFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not cancel the request: ${error}'**
  String requestCancelFailed(String error);

  /// No description provided for @requestsLoadFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t load your requests'**
  String get requestsLoadFailedTitle;

  /// No description provided for @checkConnectionTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Check your internet connection and try again.'**
  String get checkConnectionTryAgain;

  /// No description provided for @ongoingRequestsSection.
  ///
  /// In en, this message translates to:
  /// **'Ongoing requests'**
  String get ongoingRequestsSection;

  /// No description provided for @noOngoingRequests.
  ///
  /// In en, this message translates to:
  /// **'No ongoing requests'**
  String get noOngoingRequests;

  /// No description provided for @noOngoingRequestsHint.
  ///
  /// In en, this message translates to:
  /// **'When you request a new service it will appear here so you can follow it.'**
  String get noOngoingRequestsHint;

  /// No description provided for @noPastVisits.
  ///
  /// In en, this message translates to:
  /// **'No previous visits yet'**
  String get noPastVisits;

  /// No description provided for @editRequestTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit request'**
  String get editRequestTitle;

  /// No description provided for @visitAddressLabel.
  ///
  /// In en, this message translates to:
  /// **'Visit address'**
  String get visitAddressLabel;

  /// No description provided for @enterVisitAddress.
  ///
  /// In en, this message translates to:
  /// **'Enter the visit address'**
  String get enterVisitAddress;

  /// No description provided for @problemDetailsLabel.
  ///
  /// In en, this message translates to:
  /// **'Problem details'**
  String get problemDetailsLabel;

  /// No description provided for @enterMoreProblemDetails.
  ///
  /// In en, this message translates to:
  /// **'Write more details about the problem'**
  String get enterMoreProblemDetails;

  /// No description provided for @visitDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Visit date'**
  String get visitDateLabel;

  /// No description provided for @timeLabel.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get timeLabel;

  /// No description provided for @saveEdit.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveEdit;

  /// No description provided for @editButton.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get editButton;

  /// No description provided for @cancelRequestButton.
  ///
  /// In en, this message translates to:
  /// **'Cancel request'**
  String get cancelRequestButton;

  /// No description provided for @trackRequestButton.
  ///
  /// In en, this message translates to:
  /// **'Track request'**
  String get trackRequestButton;

  /// No description provided for @trackRequestCode.
  ///
  /// In en, this message translates to:
  /// **'Track ${code}'**
  String trackRequestCode(String code);

  /// No description provided for @requestCancelledDot.
  ///
  /// In en, this message translates to:
  /// **'Request cancelled.'**
  String get requestCancelledDot;

  /// No description provided for @viewDetailsAndInvoice.
  ///
  /// In en, this message translates to:
  /// **'View details and invoice →'**
  String get viewDetailsAndInvoice;

  /// No description provided for @requestNewServiceButton.
  ///
  /// In en, this message translates to:
  /// **'Request a new service'**
  String get requestNewServiceButton;

  /// No description provided for @requestNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Request number'**
  String get requestNumberLabel;

  /// No description provided for @serviceLabel.
  ///
  /// In en, this message translates to:
  /// **'Service'**
  String get serviceLabel;

  /// No description provided for @specialistLabel.
  ///
  /// In en, this message translates to:
  /// **'Specialist'**
  String get specialistLabel;

  /// No description provided for @appointmentLabel.
  ///
  /// In en, this message translates to:
  /// **'Appointment'**
  String get appointmentLabel;

  /// No description provided for @addressLabel.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get addressLabel;

  /// No description provided for @problemDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Problem description'**
  String get problemDescriptionLabel;

  /// No description provided for @visitFeeLabel.
  ///
  /// In en, this message translates to:
  /// **'Visit fee'**
  String get visitFeeLabel;

  /// No description provided for @requestUpdateTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Could not update the request. Please try again.'**
  String get requestUpdateTryAgain;

  /// No description provided for @requestCancelTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Could not cancel the request. Please try again.'**
  String get requestCancelTryAgain;

  /// No description provided for @trackStepSent.
  ///
  /// In en, this message translates to:
  /// **'Request sent'**
  String get trackStepSent;

  /// No description provided for @trackAwaitingReply.
  ///
  /// In en, this message translates to:
  /// **'Waiting for ${name}\'s reply'**
  String trackAwaitingReply(String name);

  /// No description provided for @trackAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get trackAccepted;

  /// No description provided for @trackProviderAccepted.
  ///
  /// In en, this message translates to:
  /// **'${name} accepted the request'**
  String trackProviderAccepted(String name);

  /// No description provided for @trackVisitScheduled.
  ///
  /// In en, this message translates to:
  /// **'Visit scheduled'**
  String get trackVisitScheduled;

  /// No description provided for @trackRequestedDate.
  ///
  /// In en, this message translates to:
  /// **'Requested time: ${date}'**
  String trackRequestedDate(String date);

  /// No description provided for @trackInspectionRepair.
  ///
  /// In en, this message translates to:
  /// **'Inspection and repair'**
  String get trackInspectionRepair;

  /// No description provided for @trackVisitUnderwaySub.
  ///
  /// In en, this message translates to:
  /// **'The visit is underway'**
  String get trackVisitUnderwaySub;

  /// No description provided for @trackInspectionDone.
  ///
  /// In en, this message translates to:
  /// **'Inspection done'**
  String get trackInspectionDone;

  /// No description provided for @trackAwaitingVisit.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the visit time'**
  String get trackAwaitingVisit;

  /// No description provided for @trackRequestCompleted.
  ///
  /// In en, this message translates to:
  /// **'Request completed'**
  String get trackRequestCompleted;

  /// No description provided for @trackAfterServiceDone.
  ///
  /// In en, this message translates to:
  /// **'After the service is confirmed complete'**
  String get trackAfterServiceDone;

  /// No description provided for @trackHeroConfirmedTitle.
  ///
  /// In en, this message translates to:
  /// **'Your visit is confirmed.'**
  String get trackHeroConfirmedTitle;

  /// No description provided for @trackHeroConfirmedMsg.
  ///
  /// In en, this message translates to:
  /// **'${name} accepted your request. We\'ll see you ${day}${slot}.'**
  String trackHeroConfirmedMsg(String name, String day, String slot);

  /// No description provided for @trackHeroUnderwayTitle.
  ///
  /// In en, this message translates to:
  /// **'The visit is underway.'**
  String get trackHeroUnderwayTitle;

  /// No description provided for @trackHeroUnderwayMsg.
  ///
  /// In en, this message translates to:
  /// **'${name} is working on your request now.'**
  String trackHeroUnderwayMsg(String name);

  /// No description provided for @trackHeroCompletedTitle.
  ///
  /// In en, this message translates to:
  /// **'Request completed.'**
  String get trackHeroCompletedTitle;

  /// No description provided for @trackHeroCompletedMsg.
  ///
  /// In en, this message translates to:
  /// **'Thank you for trusting Sanad.'**
  String get trackHeroCompletedMsg;

  /// No description provided for @trackHeroCancelledTitle.
  ///
  /// In en, this message translates to:
  /// **'The request was cancelled.'**
  String get trackHeroCancelledTitle;

  /// No description provided for @trackHeroCancelledMsg.
  ///
  /// In en, this message translates to:
  /// **'You can request a new service any time.'**
  String get trackHeroCancelledMsg;

  /// No description provided for @trackHeroSentTitle.
  ///
  /// In en, this message translates to:
  /// **'Your request has arrived.'**
  String get trackHeroSentTitle;

  /// No description provided for @trackHeroSentMsg.
  ///
  /// In en, this message translates to:
  /// **'We sent your request to ${name}, who will confirm the final time once they accept.'**
  String trackHeroSentMsg(String name);

  /// No description provided for @providerSpecialistLine.
  ///
  /// In en, this message translates to:
  /// **'${name} • Specialist'**
  String providerSpecialistLine(String name);

  /// No description provided for @trackYourRequest.
  ///
  /// In en, this message translates to:
  /// **'Track your request'**
  String get trackYourRequest;

  /// No description provided for @trackHowIsItGoing.
  ///
  /// In en, this message translates to:
  /// **'How is your request going?'**
  String get trackHowIsItGoing;

  /// No description provided for @visitDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Visit details'**
  String get visitDetailsTitle;

  /// No description provided for @visitFeeWithAmount.
  ///
  /// In en, this message translates to:
  /// **'Visit fee ${amount} EGP'**
  String visitFeeWithAmount(String amount);

  /// No description provided for @callButton.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get callButton;

  /// No description provided for @trackProviderPhoneUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The specialist\'s number isn\'t available right now. Try contacting support.'**
  String get trackProviderPhoneUnavailable;

  /// No description provided for @cannotOpenPhoneApp.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t open the phone app.'**
  String get cannotOpenPhoneApp;

  /// No description provided for @appointmentUpdated.
  ///
  /// In en, this message translates to:
  /// **'Appointment updated'**
  String get appointmentUpdated;

  /// No description provided for @appointmentUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not update the appointment: ${error}'**
  String appointmentUpdateFailed(String error);

  /// No description provided for @trackLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t load the request. Check your connection and try again.'**
  String get trackLoadFailed;

  /// No description provided for @trackNotFound.
  ///
  /// In en, this message translates to:
  /// **'This request doesn\'t exist.'**
  String get trackNotFound;

  /// No description provided for @rescheduleTitle.
  ///
  /// In en, this message translates to:
  /// **'Change appointment'**
  String get rescheduleTitle;

  /// No description provided for @trackNeedHelp.
  ///
  /// In en, this message translates to:
  /// **'Need help? The Sanad team is available from 9 AM to 9 PM.'**
  String get trackNeedHelp;

  /// No description provided for @saveButton.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get saveButton;

  /// No description provided for @issuePickTimeTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a suitable time'**
  String get issuePickTimeTitle;

  /// No description provided for @camera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get camera;

  /// No description provided for @gallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get gallery;

  /// No description provided for @issueHeaderTitle.
  ///
  /// In en, this message translates to:
  /// **'Tell us about the problem'**
  String get issueHeaderTitle;

  /// No description provided for @issueStepsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'1 Request details → 2 Specialist → 3 Confirmation'**
  String get issueStepsSubtitle;

  /// No description provided for @changeService.
  ///
  /// In en, this message translates to:
  /// **'Change service'**
  String get changeService;

  /// No description provided for @serviceTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Service type'**
  String get serviceTypeLabel;

  /// No description provided for @issueDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'Describe the problem in detail (e.g. the washing machine does not drain)'**
  String get issueDescriptionHint;

  /// No description provided for @issuePhotosLabel.
  ///
  /// In en, this message translates to:
  /// **'Photos of the problem (optional)'**
  String get issuePhotosLabel;

  /// No description provided for @devicePhoto.
  ///
  /// In en, this message translates to:
  /// **'Device photo'**
  String get devicePhoto;

  /// No description provided for @faultCodePhoto.
  ///
  /// In en, this message translates to:
  /// **'Fault code'**
  String get faultCodePhoto;

  /// No description provided for @issuePhotosHint.
  ///
  /// In en, this message translates to:
  /// **'Up to ${count} photos • avoid showing people or private information.'**
  String issuePhotosHint(String count);

  /// No description provided for @addressHint.
  ///
  /// In en, this message translates to:
  /// **'Street, area, city'**
  String get addressHint;

  /// No description provided for @addressDetailsLabel.
  ///
  /// In en, this message translates to:
  /// **'Address details'**
  String get addressDetailsLabel;

  /// No description provided for @addressDetailsHint.
  ///
  /// In en, this message translates to:
  /// **'Floor, apartment number, landmark'**
  String get addressDetailsHint;

  /// No description provided for @visitDayLabel.
  ///
  /// In en, this message translates to:
  /// **'Visit date'**
  String get visitDayLabel;

  /// No description provided for @chooseDay.
  ///
  /// In en, this message translates to:
  /// **'Choose the day'**
  String get chooseDay;

  /// No description provided for @suitableTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Suitable time'**
  String get suitableTimeLabel;

  /// No description provided for @chooseTime.
  ///
  /// In en, this message translates to:
  /// **'Choose the time'**
  String get chooseTime;

  /// No description provided for @issueWillSendTo.
  ///
  /// In en, this message translates to:
  /// **'We will send the request to ${name}, who will confirm the final time after accepting.'**
  String issueWillSendTo(String name);

  /// No description provided for @reviewRequestButton.
  ///
  /// In en, this message translates to:
  /// **'Review request'**
  String get reviewRequestButton;

  /// No description provided for @issueNoBookingYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing is booked or paid yet. Review the specialist and the cost first.'**
  String get issueNoBookingYet;

  /// No description provided for @issueSubmitFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t submit the request'**
  String get issueSubmitFailedTitle;

  /// No description provided for @issueGenericProblem.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong, please try again.'**
  String get issueGenericProblem;

  /// No description provided for @okayButton.
  ///
  /// In en, this message translates to:
  /// **'Okay'**
  String get okayButton;

  /// No description provided for @reviewVisitTitle.
  ///
  /// In en, this message translates to:
  /// **'Review your visit request'**
  String get reviewVisitTitle;

  /// No description provided for @reviewStepsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'${current} of ${total} • before sending to ${name}'**
  String reviewStepsSubtitle(String current, String total, String name);

  /// No description provided for @draftRequestChip.
  ///
  /// In en, this message translates to:
  /// **'Draft request'**
  String get draftRequestChip;

  /// No description provided for @visitFeeShort.
  ///
  /// In en, this message translates to:
  /// **'Visit · ${amount}'**
  String visitFeeShort(String amount);

  /// No description provided for @verifiedAvailableTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Verified • Available tomorrow'**
  String get verifiedAvailableTomorrow;

  /// No description provided for @verifiedBadge.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get verifiedBadge;

  /// No description provided for @clearCostTitle.
  ///
  /// In en, this message translates to:
  /// **'A clear cost from the start'**
  String get clearCostTitle;

  /// No description provided for @visitAndDiagnosisFee.
  ///
  /// In en, this message translates to:
  /// **'Visit and diagnosis fee'**
  String get visitAndDiagnosisFee;

  /// No description provided for @visitFeeNote1.
  ///
  /// In en, this message translates to:
  /// **'Paid after the visit. It doesn\'t include repairs or spare parts, and isn\'t deducted from them automatically.'**
  String get visitFeeNote1;

  /// No description provided for @visitFeeNote2.
  ///
  /// In en, this message translates to:
  /// **'Any repair starts only after you approve the quote. There is no advance payment now.'**
  String get visitFeeNote2;

  /// No description provided for @cancellationPolicyNote.
  ///
  /// In en, this message translates to:
  /// **'The final time is confirmed once the specialist accepts. You can cancel for free up to 2 hours before the visit; if it is sooner, contact support.'**
  String get cancellationPolicyNote;

  /// No description provided for @agreeVisitFeePolicy.
  ///
  /// In en, this message translates to:
  /// **'I have read the visit fee and service policy and I agree to them.'**
  String get agreeVisitFeePolicy;

  /// No description provided for @confirmAndSendVisit.
  ///
  /// In en, this message translates to:
  /// **'Confirm and send the visit request'**
  String get confirmAndSendVisit;

  /// No description provided for @afterAcceptNote.
  ///
  /// In en, this message translates to:
  /// **'After acceptance, you will find the confirmation and all updates in “My requests”.'**
  String get afterAcceptNote;

  /// No description provided for @issuePhotoPickFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t pick the photo'**
  String get issuePhotoPickFailed;

  /// No description provided for @issueSessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Your session expired. Log in again and try sending the request.'**
  String get issueSessionExpired;

  /// No description provided for @issueSubmitFailedDetails.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t submit the request: ${details}'**
  String issueSubmitFailedDetails(String details);

  /// No description provided for @issueSubmitFailedRetry.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t submit the request. Please try again.'**
  String get issueSubmitFailedRetry;

  /// No description provided for @issueUploadFailedDetails.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t upload the photos: ${details}'**
  String issueUploadFailedDetails(String details);

  /// No description provided for @issueUploadFailedRetry.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t upload the photos. Please try again.'**
  String get issueUploadFailedRetry;

  /// No description provided for @issueSubmitFailedConnection.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t submit the request. Check your connection and try again.'**
  String get issueSubmitFailedConnection;

  /// No description provided for @providerProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Specialist profile'**
  String get providerProfileTitle;

  /// No description provided for @dataLoadError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong while loading the data'**
  String get dataLoadError;

  /// No description provided for @tryAgainButton.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgainButton;

  /// No description provided for @verifiedIdentity.
  ///
  /// In en, this message translates to:
  /// **'Verified identity'**
  String get verifiedIdentity;

  /// No description provided for @yearsOfExperienceShort.
  ///
  /// In en, this message translates to:
  /// **'${years} years of experience'**
  String yearsOfExperienceShort(String years);

  /// No description provided for @completedVisits.
  ///
  /// In en, this message translates to:
  /// **'Completed visits'**
  String get completedVisits;

  /// No description provided for @yearsOfExperienceLabel.
  ///
  /// In en, this message translates to:
  /// **'Years of experience'**
  String get yearsOfExperienceLabel;

  /// No description provided for @ratingLabel.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get ratingLabel;

  /// No description provided for @aboutName.
  ///
  /// In en, this message translates to:
  /// **'About ${name}'**
  String aboutName(String name);

  /// No description provided for @checkedCategory.
  ///
  /// In en, this message translates to:
  /// **'✓ ${category}'**
  String checkedCategory(String category);

  /// No description provided for @coverageAndHours.
  ///
  /// In en, this message translates to:
  /// **'Coverage area and hours'**
  String get coverageAndHours;

  /// No description provided for @workingHoursLine.
  ///
  /// In en, this message translates to:
  /// **'Saturday–Thursday • 10 AM–8 PM'**
  String get workingHoursLine;

  /// No description provided for @visitFeeColonAmount.
  ///
  /// In en, this message translates to:
  /// **'Visit fee: ${amount} EGP'**
  String visitFeeColonAmount(String amount);

  /// No description provided for @diagnosisOnlyNote.
  ///
  /// In en, this message translates to:
  /// **'Diagnosis only. Repairs and spare parts are quoted separately.'**
  String get diagnosisOnlyNote;

  /// No description provided for @requestVisitFrom.
  ///
  /// In en, this message translates to:
  /// **'Request a visit from ${name}'**
  String requestVisitFrom(String name);

  /// No description provided for @categoriesCountLine.
  ///
  /// In en, this message translates to:
  /// **'${count} categories — every craft has its Sanad'**
  String categoriesCountLine(String count);

  /// No description provided for @exploreServices.
  ///
  /// In en, this message translates to:
  /// **'Explore services'**
  String get exploreServices;

  /// No description provided for @noResults.
  ///
  /// In en, this message translates to:
  /// **'No results'**
  String get noResults;

  /// No description provided for @categoryTagline.
  ///
  /// In en, this message translates to:
  /// **'Pick the problem and we will connect you with the right specialist'**
  String get categoryTagline;

  /// No description provided for @categoryBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'A premium service you deserve'**
  String get categoryBannerTitle;

  /// No description provided for @categoryBannerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Professional work by experienced hands'**
  String get categoryBannerSubtitle;

  /// No description provided for @whatNeedsMaintenance.
  ///
  /// In en, this message translates to:
  /// **'What needs maintenance?'**
  String get whatNeedsMaintenance;

  /// No description provided for @noSubcategories.
  ///
  /// In en, this message translates to:
  /// **'No subcategories are available'**
  String get noSubcategories;

  /// No description provided for @specialistsInYourArea.
  ///
  /// In en, this message translates to:
  /// **'Specialists in your area'**
  String get specialistsInYourArea;

  /// No description provided for @noProvidersForCategory.
  ///
  /// In en, this message translates to:
  /// **'There are no providers for this category right now'**
  String get noProvidersForCategory;

  /// No description provided for @tapProviderToView.
  ///
  /// In en, this message translates to:
  /// **'Tap a provider to view their profile'**
  String get tapProviderToView;

  /// No description provided for @onboardingTitle1.
  ///
  /// In en, this message translates to:
  /// **'Every craft has its Sanad'**
  String get onboardingTitle1;

  /// No description provided for @onboardingDesc1.
  ///
  /// In en, this message translates to:
  /// **'From your washing machine to your home wiring, and from carpentry to car maintenance, request the right service from one place'**
  String get onboardingDesc1;

  /// No description provided for @onboardingBadge.
  ///
  /// In en, this message translates to:
  /// **'Sanad · A craft for every home'**
  String get onboardingBadge;

  /// No description provided for @onboardingTitle2.
  ///
  /// In en, this message translates to:
  /// **'Experienced people, close to you'**
  String get onboardingTitle2;

  /// No description provided for @onboardingDesc2.
  ///
  /// In en, this message translates to:
  /// **'Choose a verified specialist for your problem, and see their experience, ratings and visit fee before you book'**
  String get onboardingDesc2;

  /// No description provided for @onboardingTitle3.
  ///
  /// In en, this message translates to:
  /// **'From the first request until you are at ease'**
  String get onboardingTitle3;

  /// No description provided for @onboardingDesc3.
  ///
  /// In en, this message translates to:
  /// **'Describe the problem, pick the visit, and follow your request step by step. Sanad is with you until the job is done'**
  String get onboardingDesc3;

  /// No description provided for @onboardingBrand.
  ///
  /// In en, this message translates to:
  /// **'Sanad'**
  String get onboardingBrand;

  /// No description provided for @skipButton.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skipButton;

  /// No description provided for @welcomeShort.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get welcomeShort;

  /// No description provided for @getStartedButton.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get getStartedButton;

  /// No description provided for @nextButton.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get nextButton;

  /// No description provided for @onboardingStepOf.
  ///
  /// In en, this message translates to:
  /// **'Step ${current} of ${total}'**
  String onboardingStepOf(String current, String total);

  /// No description provided for @homeTab.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeTab;

  /// No description provided for @jobsTab.
  ///
  /// In en, this message translates to:
  /// **'My work'**
  String get jobsTab;

  /// No description provided for @accountTab.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get accountTab;

  /// No description provided for @providerAccount.
  ///
  /// In en, this message translates to:
  /// **'Service provider account'**
  String get providerAccount;

  /// No description provided for @goodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning, {name}'**
  String goodMorning(String name);

  /// No description provided for @matchingRequests.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No requests match your specialty} one{# request matches your specialty} other{# requests match your specialty}}'**
  String matchingRequests(int count);

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @matchingNotice.
  ///
  /// In en, this message translates to:
  /// **'These requests match your specialty, service area, and schedule. Your profile currently lists washers and refrigerators only.'**
  String get matchingNotice;

  /// No description provided for @currentOrders.
  ///
  /// In en, this message translates to:
  /// **'Your current orders'**
  String get currentOrders;

  /// No description provided for @homeTagline.
  ///
  /// In en, this message translates to:
  /// **'Quality work is your best recommendation. Sanad is with you.'**
  String get homeTagline;

  /// No description provided for @rating.
  ///
  /// In en, this message translates to:
  /// **'Your rating'**
  String get rating;

  /// No description provided for @weeklyVisits.
  ///
  /// In en, this message translates to:
  /// **'Visits this week'**
  String get weeklyVisits;

  /// No description provided for @matchedRequests.
  ///
  /// In en, this message translates to:
  /// **'Matched requests'**
  String get matchedRequests;

  /// No description provided for @newPending.
  ///
  /// In en, this message translates to:
  /// **'New • Awaiting your reply'**
  String get newPending;

  /// No description provided for @withinYourArea.
  ///
  /// In en, this message translates to:
  /// **'Within your area'**
  String get withinYourArea;

  /// No description provided for @viewRequestAndRespond.
  ///
  /// In en, this message translates to:
  /// **'View request and respond'**
  String get viewRequestAndRespond;

  /// No description provided for @orderDetails.
  ///
  /// In en, this message translates to:
  /// **'View details'**
  String get orderDetails;

  /// No description provided for @availableForRequests.
  ///
  /// In en, this message translates to:
  /// **'Available to receive requests'**
  String get availableForRequests;

  /// No description provided for @providerWorkHours.
  ///
  /// In en, this message translates to:
  /// **'Saturday–Thursday • 10 AM–8 PM'**
  String get providerWorkHours;

  /// No description provided for @jobsTitle.
  ///
  /// In en, this message translates to:
  /// **'Manage your work'**
  String get jobsTitle;

  /// No description provided for @jobsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your accepted visits, from agreement to completion.'**
  String get jobsSubtitle;

  /// No description provided for @upcomingVisits.
  ///
  /// In en, this message translates to:
  /// **'Next visits'**
  String get upcomingVisits;

  /// No description provided for @acceptedAwaitingSchedule.
  ///
  /// In en, this message translates to:
  /// **'Accepted • Schedule the visit'**
  String get acceptedAwaitingSchedule;

  /// No description provided for @latestCompleted.
  ///
  /// In en, this message translates to:
  /// **'Latest completed work'**
  String get latestCompleted;

  /// No description provided for @scheduledCount.
  ///
  /// In en, this message translates to:
  /// **'Scheduled ({count})'**
  String scheduledCount(int count);

  /// No description provided for @acceptedCount.
  ///
  /// In en, this message translates to:
  /// **'Accepted ({count})'**
  String acceptedCount(int count);

  /// No description provided for @completedCount.
  ///
  /// In en, this message translates to:
  /// **'Completed ({count})'**
  String completedCount(int count);

  /// No description provided for @acceptedStatus.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get acceptedStatus;

  /// No description provided for @scheduledStatus.
  ///
  /// In en, this message translates to:
  /// **'Scheduled'**
  String get scheduledStatus;

  /// No description provided for @completionLater.
  ///
  /// In en, this message translates to:
  /// **'Complete later'**
  String get completionLater;

  /// No description provided for @visitDetailsAndContact.
  ///
  /// In en, this message translates to:
  /// **'Visit details and contact'**
  String get visitDetailsAndContact;

  /// No description provided for @startInspectionOnArrival.
  ///
  /// In en, this message translates to:
  /// **'Start inspection on arrival'**
  String get startInspectionOnArrival;

  /// No description provided for @confirmAppointment.
  ///
  /// In en, this message translates to:
  /// **'Confirm with {name}'**
  String confirmAppointment(String name);

  /// No description provided for @completedAndCollected.
  ///
  /// In en, this message translates to:
  /// **'Completed • Payment collected'**
  String get completedAndCollected;

  /// No description provided for @totalAmount.
  ///
  /// In en, this message translates to:
  /// **'Total {amount} EGP'**
  String totalAmount(String amount);

  /// No description provided for @matchingRequestTitle.
  ///
  /// In en, this message translates to:
  /// **'New matching request'**
  String get matchingRequestTitle;

  /// No description provided for @requestReceivedAt.
  ///
  /// In en, this message translates to:
  /// **'{code} • received {receivedAt}'**
  String requestReceivedAt(String code, String receivedAt);

  /// No description provided for @matchedToSpecialty.
  ///
  /// In en, this message translates to:
  /// **'✓ Matches your specialty'**
  String get matchedToSpecialty;

  /// No description provided for @waitingForReply.
  ///
  /// In en, this message translates to:
  /// **'Awaiting your reply'**
  String get waitingForReply;

  /// No description provided for @requestAcceptedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Request accepted and added to your work'**
  String get requestAcceptedSuccess;

  /// No description provided for @requestRejectedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Request rejected'**
  String get requestRejectedSuccess;

  /// No description provided for @acceptRequestButton.
  ///
  /// In en, this message translates to:
  /// **'Accept request and confirm visit'**
  String get acceptRequestButton;

  /// No description provided for @rejectRequestButton.
  ///
  /// In en, this message translates to:
  /// **'Reject request • Unavailable at this time'**
  String get rejectRequestButton;

  /// No description provided for @rejectionFooter.
  ///
  /// In en, this message translates to:
  /// **'If rejected, the visit is not added to your work and no fee is charged.'**
  String get rejectionFooter;

  /// No description provided for @customerContactAfterAcceptance.
  ///
  /// In en, this message translates to:
  /// **'The customer\'s phone number and arrival details are available after acceptance.'**
  String get customerContactAfterAcceptance;

  /// No description provided for @customerFallback.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get customerFallback;

  /// No description provided for @problemDescriptionBy.
  ///
  /// In en, this message translates to:
  /// **'{name}\'s problem description'**
  String problemDescriptionBy(String name);

  /// No description provided for @noImagesAttached.
  ///
  /// In en, this message translates to:
  /// **'No photos attached yet • You can request one in messages.'**
  String get noImagesAttached;

  /// No description provided for @imageAttached.
  ///
  /// In en, this message translates to:
  /// **'A photo is attached to this request.'**
  String get imageAttached;

  /// No description provided for @visitAndArea.
  ///
  /// In en, this message translates to:
  /// **'Visit time and area'**
  String get visitAndArea;

  /// No description provided for @addressAfterAcceptance.
  ///
  /// In en, this message translates to:
  /// **'The full address is available after accepting the request.'**
  String get addressAfterAcceptance;

  /// No description provided for @visitFee.
  ///
  /// In en, this message translates to:
  /// **'Your visit fee: {amount} EGP'**
  String visitFee(String amount);

  /// No description provided for @inspectionOnly.
  ///
  /// In en, this message translates to:
  /// **'Inspection and diagnosis only. Repairs or parts require {name}\'s approval of the price first.'**
  String inspectionOnly(String name);

  /// No description provided for @acceptanceWarning.
  ///
  /// In en, this message translates to:
  /// **'By accepting, you commit to {when}. If it doesn\'t work for you, reject the request so we can find an alternative.'**
  String acceptanceWarning(String when);

  /// No description provided for @aVisit.
  ///
  /// In en, this message translates to:
  /// **'the visit'**
  String get aVisit;

  /// No description provided for @acceptRequestFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not accept the request. Please try again.'**
  String get acceptRequestFailed;

  /// No description provided for @rejectRequestFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not reject the request. Please try again.'**
  String get rejectRequestFailed;

  /// No description provided for @visitNotScheduled.
  ///
  /// In en, this message translates to:
  /// **'Time not set'**
  String get visitNotScheduled;

  /// No description provided for @rejectedRequestNote.
  ///
  /// In en, this message translates to:
  /// **'Request rejected {code} • {category}, {date}. Reason: unavailable at that time. No visit or fee.'**
  String rejectedRequestNote(String code, String category, String date);

  /// No description provided for @loadErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong while loading data'**
  String get loadErrorTitle;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retry;

  /// No description provided for @confirmAppointmentFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not confirm the appointment. Please try again.'**
  String get confirmAppointmentFailed;

  /// No description provided for @startInspectionFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not start the inspection. Please try again.'**
  String get startInspectionFailed;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar': return AppLocalizationsAr();
    case 'en': return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
