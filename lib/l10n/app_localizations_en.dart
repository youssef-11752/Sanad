// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Sanad';

  @override
  String get splashTagline => 'Every craft has its Sanad.';

  @override
  String get splashFooter => 'Sanad for every home';

  @override
  String get phoneNumber => 'Phone number';

  @override
  String get nationalId => 'National ID';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get fullName => 'Full name';

  @override
  String get city => 'City';

  @override
  String get area => 'Area';

  @override
  String get loginTitle => 'Welcome back to Sanad.';

  @override
  String get loginSubtitle => 'Log in to your account, and leave the rest to us 😏 .';

  @override
  String get forgotPasswordLink => 'Forgot password?';

  @override
  String get loginButton => 'Log in';

  @override
  String get dataSecurityNote => 'Your data is safe. Your number and address are only shown to the professional after the visit is confirmed.';

  @override
  String get firstTimeHere => 'First time here?';

  @override
  String get createNewAccount => 'Create a new account';

  @override
  String get termsAgreementNote => 'By continuing, you agree to the Terms of Service and Privacy Policy.';

  @override
  String get registerTitle => 'New account';

  @override
  String get registerSubtitle => 'Welcome to the Sanad circle';

  @override
  String get passwordHint => 'At least 8 characters, including a letter and a number.';

  @override
  String get agreeToPrivacyAndTerms => 'I agree to the Privacy Policy and Terms of Service';

  @override
  String get createAccountButton => 'Create account';

  @override
  String get haveAccount => 'Already have an account?';

  @override
  String get forgotPasswordTitle => 'Forgot password';

  @override
  String get enterYourEmail => 'Enter your Email ';

  @override
  String get sendOtpButton => 'Send code';

  @override
  String get verifyOtpButton => 'Verify Your OTP';

  @override
  String get otpTitle => 'Enter your code';

  @override
  String get otpMessage => 'We sent a 6-digit verification code to You Make sure you enter the correct code.';

  @override
  String get otpResendButton => 'Resend code';

  @override
  String get newPasswordTitle => 'New password';

  @override
  String get enterNewPassword => 'Please enter a new password';

  @override
  String get confirmPassword => 'Confirm password';

  @override
  String get doneButton => 'Done';

  @override
  String get passwordResetSuccessPrefix => 'Your password has been reset successfully. Please ';

  @override
  String get passwordResetSuccessAction => 'log in';

  @override
  String get goToLoginButton => 'Go to login';

  @override
  String get hintFullName => 'e.g. Mariam Hassan';

  @override
  String get hintPhone => '01135045965';

  @override
  String get hintNationalId => '14 digits';

  @override
  String get hintEmail => 'example@gmail.com';

  @override
  String get hintCity => 'Select your city';

  @override
  String get hintArea => 'Select your area';

  @override
  String get hintPassword => 'Enter your password';

  @override
  String get hintConfirmPassword => 'Re-enter your password';

  @override
  String get hintOtp => 'Enter the code';

  @override
  String get errorFieldRequired => 'This field is required';

  @override
  String get errorInvalidPhone => 'Invalid phone number';

  @override
  String get errorInvalidNationalId => 'Invalid national ID';

  @override
  String get errorInvalidEmail => 'Invalid email';

  @override
  String get errorPasswordTooShort => 'Password must be at least 8 characters';

  @override
  String get errorPasswordWeak => 'Password must include a letter and a number';

  @override
  String get errorPasswordsNotMatch => 'Passwords do not match';

  @override
  String get errorInvalidOtp => 'Invalid code';

  @override
  String get errorMustAgreeTerms => 'You must agree to the Privacy Policy and Terms of Service';

  @override
  String get appTitle => 'Sanad';

  @override
  String get homeTitle => 'Sanad home';

  @override
  String get counterMessage => 'You have pushed the button this many times:';

  @override
  String get increment => 'Increment';

  @override
  String get changeLanguage => 'Change language';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageEnglish => 'English';

  @override
  String get requestsTitle => 'My requests';

  @override
  String get requestsSubtitle => 'All your requests and appointments in one place';

  @override
  String get noCustomerRequests => 'You haven\'t submitted any requests yet';

  @override
  String get noCustomerRequestsDescription => 'Your service requests will appear here.';

  @override
  String get requestsLoginRequired => 'Log in to view your requests.';

  @override
  String get requestDetailsTitle => 'Request details';

  @override
  String get requestIdLabel => 'Request ID';

  @override
  String get requestServiceTypeLabel => 'Service type';

  @override
  String get requestStatusLabel => 'Status';

  @override
  String get requestDateLabel => 'Date';

  @override
  String get requestAddressLabel => 'Detailed address';

  @override
  String get requestServiceUnavailable => 'Service not specified';

  @override
  String get requestDateUnavailable => 'Date not set';

  @override
  String get requestConfirmedStatus => 'Confirmed';

  @override
  String get requestInProgressStatus => 'In progress';

  @override
  String get requestCancelledStatus => 'Cancelled';

  @override
  String get requestUnknownStatus => 'Unknown';

  @override
  String get closeButton => 'Close';

  @override
  String currentRequestsTab(int count) {
    return 'Current (${count})';
  }

  @override
  String pastRequestsTab(int count) {
    return 'Previous (${count})';
  }

  @override
  String get noCurrentOrders => 'No current orders.';

  @override
  String get noPreviousOrders => 'No previous orders.';

  @override
  String get ordersLoadError => 'Couldn\'t load your orders.';

  @override
  String get retryButton => 'Retry';

  @override
  String get backNavigation => 'Back';

  @override
  String get deleteRequestTooltip => 'Delete request';

  @override
  String get deleteRequestTitle => 'Delete request';

  @override
  String get deleteRequestConfirmation => 'Are you sure you want to delete this request? This cannot be undone.';

  @override
  String get deleteButton => 'Delete';

  @override
  String get cancelButton => 'Cancel';

  @override
  String get requestDeletedMessage => 'The request was deleted.';

  @override
  String get requestDeleteError => 'Couldn\'t delete the request. It may have been assigned to a provider.';

  @override
  String get currentOrdersSection => 'Current requests';

  @override
  String get pastVisitsSection => 'Your previous visits';

  @override
  String get pendingStatus => 'Pending';

  @override
  String get fulfilledStatus => 'Fulfilled';

  @override
  String get newRequestButton => 'Request a new service';

  @override
  String get newRequestComingSoon => 'New request creation is coming soon';

  @override
  String get homeNavigation => 'Home';

  @override
  String get categoriesNavigation => 'Categories';

  @override
  String get myRequestsNavigation => 'My requests';

  @override
  String get accountNavigation => 'Account';

  @override
  String get categoriesTitle => 'All categories';

  @override
  String get categoriesSubtitle => 'Choose the service you need';

  @override
  String get homeServicesLabel => 'Home services';

  @override
  String get categoriesSearchHint => 'Search for a service or issue';

  @override
  String get categoriesNoResults => 'No categories match your search';

  @override
  String get homeSearchNoResults => 'No services match your search';

  @override
  String get allRequestsLink => 'All requests';

  @override
  String get homeAddressTitle => 'Service address';

  @override
  String get homeAddressLocation => 'Nasr City, Cairo';

  @override
  String get homeSearchHint => 'Search for a service';

  @override
  String get allServices => 'All services';

  @override
  String get trackRequest => 'Track request';

  @override
  String get homeBannerEyebrow => 'Skilled help, closer with Sanad';

  @override
  String get homeBannerTitle => 'A skilled professional for every repair';

  @override
  String get homeBannerDescription => 'Trusted professionals for all your home services';

  @override
  String get homeRequestServiceButton => 'Request a service';

  @override
  String get homeServicePrompt => 'What service do you need today?';

  @override
  String get homeRecommendedProviders => 'Recommended professionals';

  @override
  String get viewAll => 'View all';

  @override
  String get homeProviderSpecialty => 'Home appliance repair specialist';

  @override
  String get homeResponseTime => 'Available in 30 minutes';

  @override
  String providerRating(String rating, int count) {
    return '${rating} (${count} reviews)';
  }

  @override
  String providerExperience(int years) {
    return '${years} years of experience';
  }

  @override
  String get providerAvailableToday => 'Available today';

  @override
  String get providerAvailableTomorrow => 'Available tomorrow';

  @override
  String providerVisitPrice(int price) {
    return 'EGP ${price} per visit';
  }

  @override
  String get newRequestTitle => 'New service request';

  @override
  String get requestCategoryLabel => 'Service category';

  @override
  String get requestCityLabel => 'City';

  @override
  String get requestTitleLabel => 'Request title';

  @override
  String get requestDetailsLabel => 'Problem details';

  @override
  String get chooseRequestCategory => 'Choose a service category';

  @override
  String get chooseRequestCity => 'Choose a city';

  @override
  String get requestSubmitButton => 'Submit request';

  @override
  String get requestOptionsError => 'Couldn\'t load services and cities.';

  @override
  String get requestCreateError => 'Couldn\'t create the request.';

  @override
  String get requestCreatedMessage => 'Your request was submitted successfully.';

  @override
  String get requestNoCategories => 'No categories found. Check the data and Supabase read access.';

  @override
  String get requestNoCities => 'No cities found. Check the data and Supabase read access.';

  @override
  String get navigationComingSoon => 'This section is coming soon';

  @override
  String get profileSettingsTitle => 'My account and settings';

  @override
  String get accountProvider => 'Service provider account';

  @override
  String get accountCustomer => 'Customer account';

  @override
  String get yourAccount => 'Your account';

  @override
  String get personalProfile => 'Personal profile';

  @override
  String get personalProfileSubtitle => 'Your name, phone number and details';

  @override
  String get profileWelcome => 'Welcome to Sanad';

  @override
  String get fullNameLabel => 'Full name';

  @override
  String get phoneNumberLabel => 'Mobile number';

  @override
  String get cityLabel => 'City';

  @override
  String get districtLabel => 'District';

  @override
  String get passwordLabel => 'Password';

  @override
  String get profilePasswordHint => 'At least 8 characters, including a letter and a number.';

  @override
  String get profileOkay => 'Okay, I understand';

  @override
  String get editProfile => 'Edit profile';

  @override
  String get saveProfile => 'Save changes';

  @override
  String get requiredField => 'This field is required';

  @override
  String get invalidPhoneNumber => 'Enter a valid phone number';

  @override
  String get profileSaved => 'Profile details updated';

  @override
  String get profileSaveError => 'Couldn\'t save profile details.';

  @override
  String get profileLoadError => 'Couldn\'t load your profile.';

  @override
  String get passwordChangeUnavailable => 'Password changes need an account service connection.';

  @override
  String get notifications => 'Notifications';

  @override
  String get notificationsEnabled => 'Order updates and notifications are on';

  @override
  String get notificationsDisabled => 'Notifications are turned off';

  @override
  String get appPreferences => 'App preferences';

  @override
  String get appearance => 'Appearance';

  @override
  String get language => 'Language';

  @override
  String get languageSubtitle => 'English • Tap to change language';

  @override
  String get privacyAndServicePolicy => 'Privacy and service policy';

  @override
  String get helpAndSupport => 'Help and support';

  @override
  String get helpAndSupportSubtitle => 'Contact the support team';

  @override
  String get supportSubtitle => 'We are happy to help';

  @override
  String get supportMessage => 'If you have any issue, don\'t hesitate to call us at';

  @override
  String get callUs => 'Call us';

  @override
  String get supportCallUnavailable => 'The phone app could not be opened on this device.';

  @override
  String get backButtonTooltip => 'Back';

  @override
  String get logout => 'Log out';

  @override
  String get logoutPrompt => 'Are you sure you want to log out?';

  @override
  String get cancel => 'Cancel';

  @override
  String get ok => 'OK';

  @override
  String get logoutError => 'Couldn\'t sign out.';

  @override
  String get appearanceSubtitle => 'Choose the look you prefer.';

  @override
  String get saveAppearance => 'Save appearance';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeLight => 'Light';

  @override
  String get themeSystem => 'Use device settings';

  @override
  String get themeSystemDescription => 'Automatically follows your device theme.';

  @override
  String get selected => 'Selected';

  @override
  String get notSelected => 'Not selected';

  @override
  String get appearancePrivacyNote => 'Changing the appearance does not affect your account or orders. Your services stay the same.';

  @override
  String get languageTitle => 'App language';

  @override
  String get languageSlogan => 'An experience you understand from the first word.';

  @override
  String get languageDescription => 'Choose the language you prefer. You can change it at any time.';

  @override
  String get arabicLanguage => 'Arabic';

  @override
  String get arabicLanguageDirection => 'Right to left';

  @override
  String get englishLanguage => 'English';

  @override
  String get englishLanguageDirection => 'Left to right';

  @override
  String get textPreview => 'Text preview';

  @override
  String get sampleGreeting => 'Hello! What do you need today?';

  @override
  String get sampleGreetingDescription => 'Request a service and follow your orders easily.';

  @override
  String get languagePrivacyNote => 'Changing the language only updates the app interface. Your account details and requests stay the same.';

  @override
  String get saveLanguage => 'Save language';

  @override
  String get languageFooter => 'Your language preference is saved for this app session.';

  @override
  String get home => 'Home';

  @override
  String get services => 'Services';

  @override
  String get categories => 'Categories';

  @override
  String get orders => 'Orders';

  @override
  String get myRequests => 'My requests';

  @override
  String get account => 'Account';

  @override
  String get providerServicesNavigation => 'My services';

  @override
  String get providerOrdersNavigation => 'Orders';

  @override
  String get privacyTitle => 'Your privacy and rights';

  @override
  String get privacySubtitle => 'Privacy and service policy • Updated 7 November 2026';

  @override
  String get privacyNotice => 'We want your experience to be clear and safe for everyone. This page explains the main points for both sides.';

  @override
  String get privacyDataHeading => 'Your data and visit address';

  @override
  String get privacyDataBody => 'We use your name, service details and visit address to coordinate a request. Before a request is accepted, only the information needed to check the service area and appointment is used. Your contact details are shared only as needed to arrange the visit.';

  @override
  String get privacyPhotosHeading => 'Work photos';

  @override
  String get privacyPhotosBody => 'Uploading photos is optional. Photos can help explain the issue or show examples of completed work. Share only images relevant to the request, and avoid including private documents or unrelated personal information. Photos are not used for advertising in this sample policy.';

  @override
  String get privacyBookingHeading => 'Bookings and inspection fees';

  @override
  String get privacyBookingBody => 'Sending a request does not mean the booking is confirmed. Wait for the service provider to accept it. Any inspection fee should be shown before you submit the request. Repair work or spare parts are not included unless their price is clearly agreed in advance.';

  @override
  String get privacyResponsibilitiesHeading => 'Customer and service provider responsibilities';

  @override
  String get privacyResponsibilitiesBody => 'The customer should describe the issue accurately and provide safe access to the place or device. The service provider should confirm the agreed price and appointment before starting work. If a disagreement or service problem occurs, contact support so the team can help.';

  @override
  String get privacyCancellationHeading => 'Changes and cancellation';

  @override
  String get privacyCancellationBody => 'You can request a cancellation before the service visit. For a nearby appointment or a provider delay, contact support to arrange an alternative. No additional fee should be charged without being explained and approved in advance.';

  @override
  String get privacyRetentionHeading => 'Data retention, deletion and support';

  @override
  String get privacyRetentionBody => 'Some request records may need to be kept to resolve disputes or meet legal requirements. You can contact support to ask what data is held or request deletion where permitted. Open Help and support from your account to ask a question.';

  @override
  String get privacyBack => 'I understand — back to settings';

  @override
  String categoryComingSoon(String category) {
    return '${category} services are coming soon';
  }

  @override
  String get applianceCategory => 'Home appliance maintenance';

  @override
  String get applianceCategoryDescription => 'Repair and maintenance for home appliances';

  @override
  String get paintingCategory => 'Painting';

  @override
  String get paintingCategoryDescription => 'Painting, decor, and wall renovations';

  @override
  String get carpentryCategory => 'Carpentry';

  @override
  String get carpentryCategoryDescription => 'Home furniture repair and carpentry';

  @override
  String get electricalCategory => 'Electrical';

  @override
  String get electricalCategoryDescription => 'Home wiring, lighting, switches, and panels';

  @override
  String get airConditioningCategory => 'Air conditioning';

  @override
  String get airConditioningCategoryDescription => 'Air conditioner repair and installation';

  @override
  String get plumbingCategory => 'Plumbing';

  @override
  String get plumbingCategoryDescription => 'Leak repair and pipe installation';

  @override
  String get dbCatPlumbing => 'Plumbing';

  @override
  String get dbCatAppliances => 'Home appliance maintenance';

  @override
  String get dbCatPainting => 'Painting';

  @override
  String get dbCatCarpentry => 'Carpentry';

  @override
  String get dbCatElectrical => 'Electrical';

  @override
  String get dbCatAirConditioning => 'Air conditioning';

  @override
  String get dbDivWaterLeaks => 'Water leaks';

  @override
  String get dbDivCloggedDrains => 'Clogged drains';

  @override
  String get dbDivBrokenPipes => 'Broken pipes';

  @override
  String get dbDivToilets => 'Toilets';

  @override
  String get dbDivWashingMachines => 'Washing machines';

  @override
  String get dbDivRefrigerators => 'Refrigerators';

  @override
  String get dbDivGasStoves => 'Gas stoves';

  @override
  String get dbDivWaterHeaters => 'Water heaters';

  @override
  String get dbDivMicrowaves => 'Microwaves';

  @override
  String get dbDivWallPainting => 'Wall painting';

  @override
  String get dbDivCeilingPainting => 'Ceiling painting';

  @override
  String get dbDivExteriorPainting => 'Exterior painting';

  @override
  String get dbDivWallpaper => 'Wallpaper installation';

  @override
  String get dbDivFurnitureRepair => 'Furniture repair';

  @override
  String get dbDivDoorInstallation => 'Door installation';

  @override
  String get dbDivWindowRepair => 'Window repair';

  @override
  String get dbDivCabinetMaking => 'Cabinet making';

  @override
  String get dbDivWiring => 'Wiring installation';

  @override
  String get dbDivElectricalRepairs => 'Electrical repairs';

  @override
  String get dbDivLighting => 'Lighting installation';

  @override
  String get dbDivSocketRepairs => 'Socket repairs';

  @override
  String get dbDivCircuitBreaker => 'Circuit breaker maintenance';

  @override
  String get dbDivAcInstallation => 'AC installation';

  @override
  String get dbDivMaintenance => 'Maintenance';

  @override
  String get dbDivGasRefilling => 'Gas refilling';

  @override
  String get dbDivFilterCleaning => 'Filter cleaning';

  @override
  String get dbCityCairo => 'Cairo';

  @override
  String get dbCityNewYork => 'New York';

  @override
  String get dbCountryEgypt => 'Egypt';

  @override
  String get dbCountryUsa => 'United States of America';

  @override
  String get dbUserClient => 'Client';

  @override
  String get dbUserProvider => 'Provider';

  @override
  String get dbUserAdmin => 'Admin';

  @override
  String get periodMorning => 'AM';

  @override
  String get periodNoon => 'PM';

  @override
  String get periodEvening => 'PM';

  @override
  String get statusPending => 'Awaiting confirmation';

  @override
  String get statusAccepted => 'Visit scheduled';

  @override
  String get statusInProgress => 'In progress';

  @override
  String get statusCompleted => 'Completed';

  @override
  String get statusCancelled => 'Cancelled';

  @override
  String get statusUnknown => 'Unknown';

  @override
  String get month1 => 'January';

  @override
  String get month2 => 'February';

  @override
  String get month3 => 'March';

  @override
  String get month4 => 'April';

  @override
  String get month5 => 'May';

  @override
  String get month6 => 'June';

  @override
  String get month7 => 'July';

  @override
  String get month8 => 'August';

  @override
  String get month9 => 'September';

  @override
  String get month10 => 'October';

  @override
  String get month11 => 'November';

  @override
  String get month12 => 'December';

  @override
  String get weekday1 => 'Monday';

  @override
  String get weekday2 => 'Tuesday';

  @override
  String get weekday3 => 'Wednesday';

  @override
  String get weekday4 => 'Thursday';

  @override
  String get weekday5 => 'Friday';

  @override
  String get weekday6 => 'Saturday';

  @override
  String get weekday7 => 'Sunday';

  @override
  String get currencyEgp => 'EGP';

  @override
  String moneyAmount(String amount) {
    return '${amount} EGP';
  }

  @override
  String get dialogErrorTitle => 'Error';

  @override
  String get dialogSuccessTitle => 'Success';

  @override
  String get dialogWarningTitle => 'Warning';

  @override
  String get authUnknownUserType => 'Unknown user type!';

  @override
  String get authInvalidCredentials => 'Incorrect email or password.';

  @override
  String get authEmailNotConfirmed => 'Please confirm your email first. Check your inbox.';

  @override
  String get authLoginFailed => 'Login failed. Please try again.';

  @override
  String get authLoginConnectionFailed => 'Login failed. Please check your connection and try again.';

  @override
  String get authEmailAlreadyRegistered => 'This email is already registered. Try logging in instead.';

  @override
  String get authAccountCreated => 'Account created. Please check your email to confirm it.';

  @override
  String get authSignupConnectionFailed => 'Sign up failed. Please check your connection and try again.';

  @override
  String get authCodeSent => 'We sent a code to your email';

  @override
  String get authSendCodeFailed => 'Could not send the code. Please check your connection and try again.';

  @override
  String get authVerifyCodeFailed => 'Could not verify the code. Please check your connection and try again.';

  @override
  String get authPasswordUpdated => 'Password updated successfully';

  @override
  String get authPasswordUpdateFailed => 'Could not update your password. Please check your connection and try again.';

  @override
  String get authAcceptPrivacy => 'Please accept the Privacy Policy';

  @override
  String get homeProviderTitle => 'Home Provider';

  @override
  String get noUser => 'No user';

  @override
  String get valNameRequired => 'Name is required';

  @override
  String get valNameShort => 'Name must be at least 3 characters';

  @override
  String get valNameLong => 'Name must not exceed 30 characters';

  @override
  String get valEmailRequired => 'Email is required';

  @override
  String get valEmailLong => 'Email is too long';

  @override
  String get valEmailInvalid => 'Email must be valid and end with .com';

  @override
  String get valCityRequired => 'City is required';

  @override
  String get valCityShort => 'City must be at least 3 characters';

  @override
  String get valCityLong => 'City must not exceed 15 characters';

  @override
  String get valAreaRequired => 'Area is required';

  @override
  String get valAreaShort => 'Area must be at least 3 characters';

  @override
  String get valAreaLong => 'Area must not exceed 15 characters';

  @override
  String get valPasswordRequired => 'Password is required';

  @override
  String get valPasswordSpaces => 'Password must not contain spaces';

  @override
  String get valPasswordShort => 'Password must be at least 8 characters';

  @override
  String get valPasswordLong => 'Password must not exceed 64 characters';

  @override
  String get valPasswordLetter => 'Password must include at least one letter';

  @override
  String get valPasswordNumber => 'Password must include at least one number';

  @override
  String get valOtpRequired => 'Enter the code';

  @override
  String get valOtpSixDigits => 'Enter exactly 6 digits';

  @override
  String get noMatchingServices => 'No services match your search';

  @override
  String get couldNotLoadProviders => 'Could not load providers.';

  @override
  String get noProvidersAvailable => 'No providers are available right now.';

  @override
  String get noOrdersYet => 'You have no orders yet';

  @override
  String get serviceRequestDefault => 'Service request';

  @override
  String get dateNotSet => 'Date not set';

  @override
  String timeSlotFromTo(String from, String to, String period) {
    return 'from ${from} to ${to} ${period}';
  }

  @override
  String get reviewsCountSuffix => '{count} reviews';

  @override
  String distanceAwayKm(String km) {
    return '${km} km away';
  }

  @override
  String specialistOf(String category) {
    return '${category} specialist';
  }

  @override
  String get requestUpdatedOk => 'Request updated successfully';

  @override
  String get requestUpdatedRefreshFailed => 'Request updated, but the list could not be refreshed. Pull down to refresh.';

  @override
  String requestUpdateFailed(String error) {
    return 'Could not update the request: ${error}';
  }

  @override
  String get cancelRequestQuestion => 'Cancel the request?';

  @override
  String get cancelRequestBody => 'The request will be cancelled and kept in your request history.';

  @override
  String cancelRequestBodyWithCode(String code) {
    return 'Request ${code} will be cancelled and kept in your request history.';
  }

  @override
  String get confirmCancellation => 'Confirm cancellation';

  @override
  String get requestCancelledOk => 'Request cancelled';

  @override
  String get requestCancelledRefreshFailed => 'Request cancelled, but the list could not be refreshed. Pull down to refresh.';

  @override
  String requestCancelFailed(String error) {
    return 'Could not cancel the request: ${error}';
  }

  @override
  String get requestsLoadFailedTitle => 'We couldn\'t load your requests';

  @override
  String get checkConnectionTryAgain => 'Check your internet connection and try again.';

  @override
  String get ongoingRequestsSection => 'Ongoing requests';

  @override
  String get noOngoingRequests => 'No ongoing requests';

  @override
  String get noOngoingRequestsHint => 'When you request a new service it will appear here so you can follow it.';

  @override
  String get noPastVisits => 'No previous visits yet';

  @override
  String get editRequestTitle => 'Edit request';

  @override
  String get visitAddressLabel => 'Visit address';

  @override
  String get enterVisitAddress => 'Enter the visit address';

  @override
  String get problemDetailsLabel => 'Problem details';

  @override
  String get enterMoreProblemDetails => 'Write more details about the problem';

  @override
  String get visitDateLabel => 'Visit date';

  @override
  String get timeLabel => 'Time';

  @override
  String get saveEdit => 'Save changes';

  @override
  String get editButton => 'Edit';

  @override
  String get cancelRequestButton => 'Cancel request';

  @override
  String get trackRequestButton => 'Track request';

  @override
  String trackRequestCode(String code) {
    return 'Track ${code}';
  }

  @override
  String get requestCancelledDot => 'Request cancelled.';

  @override
  String get viewDetailsAndInvoice => 'View details and invoice →';

  @override
  String get requestNewServiceButton => 'Request a new service';

  @override
  String get requestNumberLabel => 'Request number';

  @override
  String get serviceLabel => 'Service';

  @override
  String get specialistLabel => 'Specialist';

  @override
  String get appointmentLabel => 'Appointment';

  @override
  String get addressLabel => 'Address';

  @override
  String get problemDescriptionLabel => 'Problem description';

  @override
  String get visitFeeLabel => 'Visit fee';

  @override
  String get requestUpdateTryAgain => 'Could not update the request. Please try again.';

  @override
  String get requestCancelTryAgain => 'Could not cancel the request. Please try again.';

  @override
  String get trackStepSent => 'Request sent';

  @override
  String trackAwaitingReply(String name) {
    return 'Waiting for ${name}\'s reply';
  }

  @override
  String get trackAccepted => 'Accepted';

  @override
  String trackProviderAccepted(String name) {
    return '${name} accepted the request';
  }

  @override
  String get trackVisitScheduled => 'Visit scheduled';

  @override
  String trackRequestedDate(String date) {
    return 'Requested time: ${date}';
  }

  @override
  String get trackInspectionRepair => 'Inspection and repair';

  @override
  String get trackVisitUnderwaySub => 'The visit is underway';

  @override
  String get trackInspectionDone => 'Inspection done';

  @override
  String get trackAwaitingVisit => 'Waiting for the visit time';

  @override
  String get trackRequestCompleted => 'Request completed';

  @override
  String get trackAfterServiceDone => 'After the service is confirmed complete';

  @override
  String get trackHeroConfirmedTitle => 'Your visit is confirmed.';

  @override
  String trackHeroConfirmedMsg(String name, String day, String slot) {
    return '${name} accepted your request. We\'ll see you ${day}${slot}.';
  }

  @override
  String get trackHeroUnderwayTitle => 'The visit is underway.';

  @override
  String trackHeroUnderwayMsg(String name) {
    return '${name} is working on your request now.';
  }

  @override
  String get trackHeroCompletedTitle => 'Request completed.';

  @override
  String get trackHeroCompletedMsg => 'Thank you for trusting Sanad.';

  @override
  String get trackHeroCancelledTitle => 'The request was cancelled.';

  @override
  String get trackHeroCancelledMsg => 'You can request a new service any time.';

  @override
  String get trackHeroSentTitle => 'Your request has arrived.';

  @override
  String trackHeroSentMsg(String name) {
    return 'We sent your request to ${name}, who will confirm the final time once they accept.';
  }

  @override
  String providerSpecialistLine(String name) {
    return '${name} • Specialist';
  }

  @override
  String get trackYourRequest => 'Track your request';

  @override
  String get trackHowIsItGoing => 'How is your request going?';

  @override
  String get visitDetailsTitle => 'Visit details';

  @override
  String visitFeeWithAmount(String amount) {
    return 'Visit fee ${amount} EGP';
  }

  @override
  String get callButton => 'Call';

  @override
  String get trackProviderPhoneUnavailable => 'The specialist\'s number isn\'t available right now. Try contacting support.';

  @override
  String get cannotOpenPhoneApp => 'We couldn\'t open the phone app.';

  @override
  String get appointmentUpdated => 'Appointment updated';

  @override
  String appointmentUpdateFailed(String error) {
    return 'Could not update the appointment: ${error}';
  }

  @override
  String get trackLoadFailed => 'We couldn\'t load the request. Check your connection and try again.';

  @override
  String get trackNotFound => 'This request doesn\'t exist.';

  @override
  String get rescheduleTitle => 'Change appointment';

  @override
  String get trackNeedHelp => 'Need help? The Sanad team is available from 9 AM to 9 PM.';

  @override
  String get saveButton => 'Save';

  @override
  String get issuePickTimeTitle => 'Choose a suitable time';

  @override
  String get camera => 'Camera';

  @override
  String get gallery => 'Gallery';

  @override
  String get issueHeaderTitle => 'Tell us about the problem';

  @override
  String get issueStepsSubtitle => '1 Request details → 2 Specialist → 3 Confirmation';

  @override
  String get changeService => 'Change service';

  @override
  String get serviceTypeLabel => 'Service type';

  @override
  String get issueDescriptionHint => 'Describe the problem in detail (e.g. the washing machine does not drain)';

  @override
  String get issuePhotosLabel => 'Photos of the problem (optional)';

  @override
  String get devicePhoto => 'Device photo';

  @override
  String get faultCodePhoto => 'Fault code';

  @override
  String issuePhotosHint(String count) {
    return 'Up to ${count} photos • avoid showing people or private information.';
  }

  @override
  String get addressHint => 'Street, area, city';

  @override
  String get addressDetailsLabel => 'Address details';

  @override
  String get addressDetailsHint => 'Floor, apartment number, landmark';

  @override
  String get visitDayLabel => 'Visit date';

  @override
  String get chooseDay => 'Choose the day';

  @override
  String get suitableTimeLabel => 'Suitable time';

  @override
  String get chooseTime => 'Choose the time';

  @override
  String issueWillSendTo(String name) {
    return 'We will send the request to ${name}, who will confirm the final time after accepting.';
  }

  @override
  String get reviewRequestButton => 'Review request';

  @override
  String get issueNoBookingYet => 'Nothing is booked or paid yet. Review the specialist and the cost first.';

  @override
  String get issueSubmitFailedTitle => 'Couldn\'t submit the request';

  @override
  String get issueGenericProblem => 'Something went wrong, please try again.';

  @override
  String get okayButton => 'Okay';

  @override
  String get reviewVisitTitle => 'Review your visit request';

  @override
  String reviewStepsSubtitle(String current, String total, String name) {
    return '${current} of ${total} • before sending to ${name}';
  }

  @override
  String get draftRequestChip => 'Draft request';

  @override
  String visitFeeShort(String amount) {
    return 'Visit · ${amount}';
  }

  @override
  String get verifiedAvailableTomorrow => 'Verified • Available tomorrow';

  @override
  String get verifiedBadge => 'Verified';

  @override
  String get clearCostTitle => 'A clear cost from the start';

  @override
  String get visitAndDiagnosisFee => 'Visit and diagnosis fee';

  @override
  String get visitFeeNote1 => 'Paid after the visit. It doesn\'t include repairs or spare parts, and isn\'t deducted from them automatically.';

  @override
  String get visitFeeNote2 => 'Any repair starts only after you approve the quote. There is no advance payment now.';

  @override
  String get cancellationPolicyNote => 'The final time is confirmed once the specialist accepts. You can cancel for free up to 2 hours before the visit; if it is sooner, contact support.';

  @override
  String get agreeVisitFeePolicy => 'I have read the visit fee and service policy and I agree to them.';

  @override
  String get confirmAndSendVisit => 'Confirm and send the visit request';

  @override
  String get afterAcceptNote => 'After acceptance, you will find the confirmation and all updates in “My requests”.';

  @override
  String get issuePhotoPickFailed => 'Couldn\'t pick the photo';

  @override
  String get issueSessionExpired => 'Your session expired. Log in again and try sending the request.';

  @override
  String issueSubmitFailedDetails(String details) {
    return 'Couldn\'t submit the request: ${details}';
  }

  @override
  String get issueSubmitFailedRetry => 'Couldn\'t submit the request. Please try again.';

  @override
  String issueUploadFailedDetails(String details) {
    return 'Couldn\'t upload the photos: ${details}';
  }

  @override
  String get issueUploadFailedRetry => 'Couldn\'t upload the photos. Please try again.';

  @override
  String get issueSubmitFailedConnection => 'Couldn\'t submit the request. Check your connection and try again.';

  @override
  String get providerProfileTitle => 'Specialist profile';

  @override
  String get dataLoadError => 'Something went wrong while loading the data';

  @override
  String get tryAgainButton => 'Try again';

  @override
  String get verifiedIdentity => 'Verified identity';

  @override
  String yearsOfExperienceShort(String years) {
    return '${years} years of experience';
  }

  @override
  String get completedVisits => 'Completed visits';

  @override
  String get yearsOfExperienceLabel => 'Years of experience';

  @override
  String get ratingLabel => 'Rating';

  @override
  String aboutName(String name) {
    return 'About ${name}';
  }

  @override
  String checkedCategory(String category) {
    return '✓ ${category}';
  }

  @override
  String get coverageAndHours => 'Coverage area and hours';

  @override
  String get workingHoursLine => 'Saturday–Thursday • 10 AM–8 PM';

  @override
  String visitFeeColonAmount(String amount) {
    return 'Visit fee: ${amount} EGP';
  }

  @override
  String get diagnosisOnlyNote => 'Diagnosis only. Repairs and spare parts are quoted separately.';

  @override
  String requestVisitFrom(String name) {
    return 'Request a visit from ${name}';
  }

  @override
  String categoriesCountLine(String count) {
    return '${count} categories — every craft has its Sanad';
  }

  @override
  String get exploreServices => 'Explore services';

  @override
  String get noResults => 'No results';

  @override
  String get categoryTagline => 'Pick the problem and we will connect you with the right specialist';

  @override
  String get categoryBannerTitle => 'A premium service you deserve';

  @override
  String get categoryBannerSubtitle => 'Professional work by experienced hands';

  @override
  String get whatNeedsMaintenance => 'What needs maintenance?';

  @override
  String get noSubcategories => 'No subcategories are available';

  @override
  String get specialistsInYourArea => 'Specialists in your area';

  @override
  String get noProvidersForCategory => 'There are no providers for this category right now';

  @override
  String get tapProviderToView => 'Tap a provider to view their profile';

  @override
  String get onboardingTitle1 => 'Every craft has its Sanad';

  @override
  String get onboardingDesc1 => 'From your washing machine to your home wiring, and from carpentry to car maintenance, request the right service from one place';

  @override
  String get onboardingBadge => 'Sanad · A craft for every home';

  @override
  String get onboardingTitle2 => 'Experienced people, close to you';

  @override
  String get onboardingDesc2 => 'Choose a verified specialist for your problem, and see their experience, ratings and visit fee before you book';

  @override
  String get onboardingTitle3 => 'From the first request until you are at ease';

  @override
  String get onboardingDesc3 => 'Describe the problem, pick the visit, and follow your request step by step. Sanad is with you until the job is done';

  @override
  String get onboardingBrand => 'Sanad';

  @override
  String get skipButton => 'Skip';

  @override
  String get welcomeShort => 'Welcome';

  @override
  String get getStartedButton => 'Get started';

  @override
  String get nextButton => 'Next';

  @override
  String onboardingStepOf(String current, String total) {
    return 'Step ${current} of ${total}';
  }

  @override
  String get homeTab => 'Home';

  @override
  String get jobsTab => 'My work';

  @override
  String get accountTab => 'Account';

  @override
  String get providerAccount => 'Service provider account';

  @override
  String goodMorning(String name) {
    return 'Good morning, $name';
  }

  @override
  String matchingRequests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# requests match your specialty',
      one: '# request matches your specialty',
      zero: 'No requests match your specialty',
    );
    return '$_temp0';
  }

  @override
  String get refresh => 'Refresh';

  @override
  String get matchingNotice => 'These requests match your specialty, service area, and schedule. Your profile currently lists washers and refrigerators only.';

  @override
  String get currentOrders => 'Your current orders';

  @override
  String get homeTagline => 'Quality work is your best recommendation. Sanad is with you.';

  @override
  String get rating => 'Your rating';

  @override
  String get weeklyVisits => 'Visits this week';

  @override
  String get matchedRequests => 'Matched requests';

  @override
  String get newPending => 'New • Awaiting your reply';

  @override
  String get withinYourArea => 'Within your area';

  @override
  String get viewRequestAndRespond => 'View request and respond';

  @override
  String get orderDetails => 'View details';

  @override
  String get availableForRequests => 'Available to receive requests';

  @override
  String get providerWorkHours => 'Saturday–Thursday • 10 AM–8 PM';

  @override
  String get jobsTitle => 'Manage your work';

  @override
  String get jobsSubtitle => 'Your accepted visits, from agreement to completion.';

  @override
  String get upcomingVisits => 'Next visits';

  @override
  String get acceptedAwaitingSchedule => 'Accepted • Schedule the visit';

  @override
  String get latestCompleted => 'Latest completed work';

  @override
  String scheduledCount(int count) {
    return 'Scheduled ($count)';
  }

  @override
  String acceptedCount(int count) {
    return 'Accepted ($count)';
  }

  @override
  String completedCount(int count) {
    return 'Completed ($count)';
  }

  @override
  String get acceptedStatus => 'Accepted';

  @override
  String get scheduledStatus => 'Scheduled';

  @override
  String get completionLater => 'Complete later';

  @override
  String get visitDetailsAndContact => 'Visit details and contact';

  @override
  String get startInspectionOnArrival => 'Start inspection on arrival';

  @override
  String confirmAppointment(String name) {
    return 'Confirm with $name';
  }

  @override
  String get completedAndCollected => 'Completed • Payment collected';

  @override
  String totalAmount(String amount) {
    return 'Total $amount EGP';
  }

  @override
  String get matchingRequestTitle => 'New matching request';

  @override
  String requestReceivedAt(String code, String receivedAt) {
    return '$code • received $receivedAt';
  }

  @override
  String get matchedToSpecialty => '✓ Matches your specialty';

  @override
  String get waitingForReply => 'Awaiting your reply';

  @override
  String get requestAcceptedSuccess => 'Request accepted and added to your work';

  @override
  String get requestRejectedSuccess => 'Request rejected';

  @override
  String get acceptRequestButton => 'Accept request and confirm visit';

  @override
  String get rejectRequestButton => 'Reject request • Unavailable at this time';

  @override
  String get rejectionFooter => 'If rejected, the visit is not added to your work and no fee is charged.';

  @override
  String get customerContactAfterAcceptance => 'The customer\'s phone number and arrival details are available after acceptance.';

  @override
  String get customerFallback => 'Customer';

  @override
  String problemDescriptionBy(String name) {
    return '$name\'s problem description';
  }

  @override
  String get noImagesAttached => 'No photos attached yet • You can request one in messages.';

  @override
  String get imageAttached => 'A photo is attached to this request.';

  @override
  String get visitAndArea => 'Visit time and area';

  @override
  String get addressAfterAcceptance => 'The full address is available after accepting the request.';

  @override
  String visitFee(String amount) {
    return 'Your visit fee: $amount EGP';
  }

  @override
  String inspectionOnly(String name) {
    return 'Inspection and diagnosis only. Repairs or parts require $name\'s approval of the price first.';
  }

  @override
  String acceptanceWarning(String when) {
    return 'By accepting, you commit to $when. If it doesn\'t work for you, reject the request so we can find an alternative.';
  }

  @override
  String get aVisit => 'the visit';

  @override
  String get acceptRequestFailed => 'Could not accept the request. Please try again.';

  @override
  String get rejectRequestFailed => 'Could not reject the request. Please try again.';

  @override
  String get visitNotScheduled => 'Time not set';

  @override
  String rejectedRequestNote(String code, String category, String date) {
    return 'Request rejected $code • $category, $date. Reason: unavailable at that time. No visit or fee.';
  }

  @override
  String get loadErrorTitle => 'Something went wrong while loading data';

  @override
  String get retry => 'Try again';

  @override
  String get confirmAppointmentFailed => 'Could not confirm the appointment. Please try again.';

  @override
  String get startInspectionFailed => 'Could not start the inspection. Please try again.';
}
