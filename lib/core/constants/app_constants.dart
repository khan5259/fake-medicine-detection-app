/// App-wide constants for the Fake Medicine Detection App.
/// These values are used across all features for consistency.

class AppConstants {
  // App identity
  static const String appName = 'Fake Medicine Detection';
  static const String appVersion = '1.0.0';
  static const String companyName = 'HealthTech Solutions';

  // API configuration
  static const String baseUrl = 'https://api.fakemedicinedetection.com';
  static const Duration apiTimeout = Duration(seconds: 10);

  // Risk score thresholds (0-100 scale)
  static const int riskLowThreshold = 30;
  static const int riskMediumThreshold = 60;

  // Risk categories
  static const String riskLow = 'Low';
  static const String riskMedium = 'Medium';
  static const String riskHigh = 'High';
  static const String riskUnknown = 'Unknown';

  // Database status values
  static const String statusUnverified = 'Unverified';
  static const String statusConfirmed = 'Confirmed';
  static const String statusNeedsPartnership = 'Needs Partnership';

  // Data source values
  static const String sourceOfficial = 'Official';
  static const String sourceManufacturer = 'Manufacturer';
  static const String sourceThirdParty = 'Third-Party';

  // Local storage keys
  static const String hiveScanHistoryBox = 'scan_history';
  static const String hiveSettingsBox = 'app_settings';
  static const String keyLanguage = 'selected_language';
  static const String keyIsGuest = 'is_guest_user';
  static const String keyLastDataSync = 'last_data_sync';

  // Verification result messages
  static const String msgUnknown = 'UNKNOWN / INSUFFICIENT INFORMATION';
  static const String msgNotFake = 'This app does not label medicines as fake.';
  static const String msgDataSource = 'Data Source: {source} | Last Updated: {date}';

  // UI spacing
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;

  // Route names
  static const String routeSplash = '/';
  static const String routeOnboarding = '/onboarding';
  static const String routeHome = '/home';
  static const String routeScan = '/scan';
  static const String routeMedicineSearch = '/medicine-search';
  static const String routeScanResult = '/scan-result';
  static const String routeMedicineDetail = '/medicine-detail';
  static const String routeScanHistory = '/scan-history';
  static const String routeVerificationReport = '/verification-report';
  static const String routeSafetyAlerts = '/safety-alerts';
  static const String routeProfile = '/profile';
  static const String routeAdmin = '/admin';
}