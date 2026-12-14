// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'FixIt';

  @override
  String get splashTagline => 'Home repair, made easy';

  @override
  String get loginTitle => 'Welcome back';

  @override
  String get loginSubtitle => 'Sign in to book trusted home repair';

  @override
  String get registerTitle => 'Create your account';

  @override
  String get registerSubtitle => 'Join FixIt and get your home repaired';

  @override
  String get nameLabel => 'Full name';

  @override
  String get phoneLabel => 'Phone number';

  @override
  String get passwordLabel => 'Password';

  @override
  String get phoneHint => '0 100 000 0000';

  @override
  String get loginButton => 'Sign in';

  @override
  String get registerButton => 'Create account';

  @override
  String get noAccount => 'New to FixIt?';

  @override
  String get createAccount => 'Create an account';

  @override
  String get haveAccount => 'Already have an account?';

  @override
  String get signIn => 'Sign in';

  @override
  String get invalidCredentials => 'Phone number or password is incorrect';

  @override
  String get phoneTaken => 'This phone number is already registered';

  @override
  String get noInternet =>
      'No internet connection. Check your connection and try again.';

  @override
  String get phoneRequired => 'Phone number is required';

  @override
  String get phoneInvalid => 'Enter a valid phone number (e.g. 01234567890)';

  @override
  String get passwordRequired => 'Password is required';

  @override
  String get passwordTooShort => 'Password must be at least 8 characters';

  @override
  String get passwordTooLong => 'Password must be at most 128 characters';

  @override
  String get nameTooShort => 'Name must be at least 2 characters';

  @override
  String get nameTooLong => 'Name must be at most 60 characters';

  @override
  String get homeTitle => 'My Jobs';

  @override
  String get homePlaceholder => 'Your jobs will appear here.';

  @override
  String get phasePlaceholder => 'This screen will be built in the next phase.';

  @override
  String get switchLanguage => 'العربية';

  @override
  String get switchTheme => 'Switch theme';

  @override
  String get retry => 'Retry';

  @override
  String get logout => 'Log out';

  @override
  String get profileTitle => 'Profile';

  @override
  String get preferencesSection => 'Preferences';

  @override
  String get accountSection => 'Account';

  @override
  String get editName => 'Edit name';

  @override
  String get nameUpdated => 'Name updated successfully';

  @override
  String get myAddresses => 'My addresses';

  @override
  String get languageLabel => 'Language';

  @override
  String get themeLabel => 'Theme';

  @override
  String get darkMode => 'Dark';

  @override
  String get lightMode => 'Light';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get addressesTitle => 'My addresses';

  @override
  String get addAddress => 'Add address';

  @override
  String get editAddress => 'Edit address';

  @override
  String get deleteAddress => 'Delete address';

  @override
  String get addressDeleted => 'Address deleted';

  @override
  String get addressSaved => 'Address saved';

  @override
  String get noAddresses => 'No saved addresses yet';

  @override
  String get noAddressesHint => 'Add an address to book repairs faster.';

  @override
  String get addressLabelField => 'Label (e.g. Home, Work)';

  @override
  String get addressDetailsField => 'Address details';

  @override
  String get cityLabel => 'City';

  @override
  String get districtLabel => 'District';

  @override
  String get selectCity => 'Select city';

  @override
  String get selectDistrict => 'Select district';

  @override
  String get deleteAddressConfirm => 'Delete this address?';

  @override
  String get required => 'Required';

  @override
  String get addressLabelTooLong => 'Label must be at most 40 characters';

  @override
  String get addressDetailsTooLong => 'Details must be at most 300 characters';

  @override
  String get newJob => 'New job';

  @override
  String get categoryLabel => 'Category';

  @override
  String get selectCategory => 'Select category';

  @override
  String get locationSection => 'Location';

  @override
  String get jobDetailsSection => 'Job details';

  @override
  String get descriptionLabel => 'Describe the problem';

  @override
  String get chooseDateTime => 'Choose date and time';

  @override
  String get clear => 'Clear';

  @override
  String get photosLabel => 'Photos';

  @override
  String get addPhoto => 'Add photo';

  @override
  String get jobCreated => 'Job created';

  @override
  String get jobCreatedPhotosFailed =>
      'Job created, but some photos failed to upload';

  @override
  String get photoTooLarge => 'Each photo must be 5 MB or less';

  @override
  String get maxPhotosReached => 'You can add up to 5 photos';

  @override
  String get savedAddressesLabel => 'Saved addresses';

  @override
  String get descriptionTooShort =>
      'Description must be at least 10 characters';

  @override
  String get descriptionTooLong =>
      'Description must be at most 2000 characters';

  @override
  String get preferredTimeFuture => 'Preferred time must be in the future';

  @override
  String get createJobButton => 'Create job';

  @override
  String get jobDetailsTitle => 'Job details';

  @override
  String get editJob => 'Edit job';

  @override
  String get cancelJob => 'Cancel job';

  @override
  String get cancelJobConfirm => 'Are you sure you want to cancel this job?';

  @override
  String get jobCancelled => 'Job cancelled';

  @override
  String get jobUpdated => 'Job updated';

  @override
  String get reviewJob => 'Review job';

  @override
  String get reviewSubmitted => 'Thanks for your review';

  @override
  String get reviewCommentLabel => 'Comment (optional)';

  @override
  String get submitReview => 'Submit review';

  @override
  String get noJobs => 'No jobs yet';

  @override
  String get noJobsHint => 'Create your first repair request.';

  @override
  String get allJobs => 'All';

  @override
  String get statusPending => 'Pending';

  @override
  String get statusAccepted => 'Accepted';

  @override
  String get statusOnTheWay => 'On the way';

  @override
  String get statusInProgress => 'In progress';

  @override
  String get statusCompleted => 'Completed';

  @override
  String get statusCancelled => 'Cancelled';

  @override
  String get timelineTitle => 'Timeline';

  @override
  String get technicianLabel => 'Technician';

  @override
  String get noRatings => 'No ratings yet';

  @override
  String get preferredTimeLabel => 'Preferred time (optional)';

  @override
  String get welcomeBack => 'Welcome back';

  @override
  String get homeSubtitle => 'What needs fixing today?';

  @override
  String get chatTitle => 'Chat';

  @override
  String get chatClosed => 'This chat is closed';

  @override
  String get messageHint => 'Type a message';

  @override
  String get noMessages => 'No messages yet';

  @override
  String get newMessage => 'New message';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get send => 'Send';
}
