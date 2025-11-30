/// Centralized strings for the app
class AppStrings {
  AppStrings._();

  // App
  static const String appName = 'SubsPay';
  static const String user = 'User';

  // Auth - Common
  static const String emailAddress = 'Email Address';
  static const String password = 'Password';
  static const String confirmPassword = 'Confirm Password';
  static const String fullName = 'Full Name';

  // Auth - Hints
  static const String enterEmail = 'Enter your email';
  static const String enterPassword = 'Enter your password';
  static const String enterFullName = 'Enter your full name';
  static const String createPassword = 'Create a password';
  static const String confirmYourPassword = 'Confirm your password';
  static const String enterRegisteredEmail = 'Enter your registered email';

  // Auth - Login
  static const String welcomeBack = 'Welcome Back!';
  static const String signInToContinue =
      'Sign in to continue managing your subscriptions';
  static const String signIn = 'Sign In';
  static const String rememberMe = 'Remember me';
  static const String forgotPassword = 'Forgot Password?';
  static const String dontHaveAccount = "Don't have an account? ";
  static const String signUp = 'Sign Up';
  static const String continueWithGoogle = 'Continue with Google';
  static const String orContinueWith = 'Or continue with';

  // Auth - Signup
  static const String createAccount = 'Create Account';
  static const String signUpToGetStarted =
      'Sign up to get started with your subscription journey';
  static const String passwordHint =
      'Password must contain at least 6 characters, one uppercase letter, and one number';
  static const String iAgreeTo = 'I agree to the ';
  static const String termsOfService = 'Terms of Service';
  static const String and = ' and ';
  static const String privacyPolicy = 'Privacy Policy';
  static const String alreadyHaveAccount = 'Already have an account? ';
  static const String termsRequired = 'Terms Required';
  static const String pleaseAgreeToTerms =
      'Please agree to the Terms of Service and Privacy Policy';

  // Auth - Forgot Password
  static const String forgotPasswordTitle = 'Forgot Password?';
  static const String forgotPasswordDescription =
      "Don't worry! Enter your email address and we'll send you a link to reset your password.";
  static const String sendResetLink = 'Send Reset Link';
  static const String backToSignIn = '← Back to Sign In';
  static const String emailSent = 'Email Sent!';
  static const String emailSentDescription =
      'Check your inbox for the password reset link. Remember to check your spam folder too.';

  // Home
  static const String welcomeBackComma = 'Welcome back,';
  static const String manageSubscriptions =
      'Manage your subscriptions easily and securely';
  static const String quickActions = 'Quick Actions';
  static const String availablePlans = 'Available Plans';
  static const String viewAll = 'View All';

  // Home - Action Cards
  static const String subscriptions = 'Subscriptions';
  static const String viewPlans = 'View plans';
  static const String history = 'History';
  static const String payments = 'Payments';
  static const String profile = 'Profile';
  static const String settings = 'Settings';
  static const String support = 'Support';
  static const String getHelp = 'Get help';

  // Home - Coming Soon Features
  static const String paymentHistory = 'Payment history';
  static const String profileSettings = 'Profile settings';

  // Dialogs
  static const String logout = 'Logout';
  static const String logoutConfirmation = 'Are you sure you want to logout?';
  static const String cancel = 'Cancel';
  static const String cancelSubscription = 'Cancel Subscription';
  static const String cancelSubscriptionConfirmation =
      'Are you sure you want to cancel your subscription? You will lose access to premium features at the end of your billing period.';
  static const String keepSubscription = 'Keep Subscription';

  // Subscription
  static const String subscriptionPlans = 'Subscription Plans';
  static const String loadingPlans = 'Loading plans...';
  static const String noPlansAvailable = 'No plans available';
  static const String currentPlan = 'CURRENT PLAN';
  static const String mostPopular = 'MOST POPULAR';
  static const String subscriptionPlan = 'Subscription plan';
  static const String featuresIncluded = 'Features included:';
  static const String activePlan = 'Active Plan';
  static const String subscribeNow = 'Subscribe Now';
  static const String manageSubscription = 'Manage Subscription';
  static const String premiumPlan = 'Premium Plan';

  // Subscription Card
  static const String started = 'Started';
  static const String renews = 'Renews';

  // Snackbar Titles
  static const String success = 'Success';
  static const String error = 'Error';
  static const String warning = 'Warning';
  static const String info = 'Info';
  static const String comingSoon = 'Coming Soon';
  static const String thisFeature = 'This feature';
  static const String willBeAvailableSoon = 'will be available soon';
  static const String processing = 'Processing';
  static const String cancelled = 'Cancelled';
  static const String subscriptionCancelled =
      'Your subscription has been cancelled';

  // Error Messages
  static const String failedToLoadPlans = 'Failed to load plans';
  static const String failedToCancelSubscription =
      'Failed to cancel subscription';
  static const String noActiveSubscription = 'No active subscription found';
  static const String pleaseLoginToSubscribe = 'Please login to subscribe';
  static const String unexpectedError = 'An unexpected error occurred.';
  static const String welcomeBackMessage = 'Welcome back!';
  static const String signedOutSuccessfully = 'Signed out successfully.';

  // Validation Messages
  static const String emailRequired = 'Email is required';
  static const String enterValidEmail = 'Enter a valid email address';
  static const String phoneRequired = 'Phone number is required';
  static const String enterValidPhone = 'Enter a valid phone number';
  static const String nameRequired = 'Name is required';
  static const String nameTooShort = 'Name must be at least 2 characters';
  static const String passwordRequired = 'Password is required';
  static const String passwordTooShort =
      'Password must be at least 6 characters';
  static const String passwordNeedsUppercase =
      'Password must contain at least one uppercase letter';
  static const String passwordNeedsNumber =
      'Password must contain at least one number';
  static const String pleaseConfirmPassword = 'Please confirm your password';
  static const String passwordsDoNotMatch = 'Passwords do not match';

  // Misc
  static const String retry = 'Retry';
  static const String googleSignIn = 'Google sign-in';
  static const String subscription = 'Subscription';
  static const String subscriptionPayment = 'Subscription Payment';

  // Payment Messages
  static const String creatingSubscription = 'Creating subscription for';
  static const String plan = 'plan...';
  static const String alreadyHaveActiveSubscription =
      'You already have an active subscription';
  static const String failedToCreateSubscription =
      'Failed to create subscription';
  static const String verifying = 'Verifying';
  static const String verifyingPayment = 'Verifying your payment...';
  static const String subscriptionActivated =
      'Subscription activated successfully!';
  static const String verificationFailed = 'Verification Failed';
  static const String paymentVerificationFailed = 'Payment verification failed';
  static const String paymentFailed = 'Payment Failed';
  static const String userOrPlanNotFound = 'User or plan not found';

  // Auth Messages
  static const String signInFailed = 'Sign in failed. Please try again.';
  static const String signUpFailed = 'Sign up failed. Please try again.';
  static const String accountCreated =
      'Account created successfully! Please check your email to verify.';
  static const String passwordResetSent =
      'Password reset email sent. Please check your inbox.';

  // Razorpay Error Messages
  static const String networkError =
      'Network error. Please check your connection.';
  static const String invalidPaymentOptions = 'Invalid payment options.';
  static const String paymentCancelled = 'Payment was cancelled.';
  static const String paymentFailedTryAgain =
      'Payment failed. Please try again.';
}
