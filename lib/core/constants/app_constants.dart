class AppConstants {
  // App Info
  static const String appName = 'Auctions & Tenders';
  static const String appVersion = '1.0.0';
  
  // Storage Keys
  static const String themeKey = 'theme_mode';
  static const String languageKey = 'language_code';
  static const String userKey = 'user_data';
  static const String firstLaunchKey = 'first_launch';
  
  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 300);
  static const Duration mediumAnimation = Duration(milliseconds: 500);
  static const Duration longAnimation = Duration(milliseconds: 800);
  
  // Timeouts
  static const Duration networkTimeout = Duration(seconds: 30);
  static const Duration refreshTimeout = Duration(seconds: 10);
  
  // UI Constants
  static const double maxImageSize = 5 * 1024 * 1024; // 5MB
  static const int maxImagesPerAuction = 10;
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  
  // Auction Categories
  static const List<String> auctionCategories = [
    'real_estate',
    'cars',
    'electronics',
    'furniture',
    'others',
  ];
  
  // Sort Options
  static const List<String> sortOptions = [
    'recently_added',
    'ending_soon',
    'price_low_to_high',
    'price_high_to_low',
  ];
  
  // Error Messages
  static const String networkError = 'Network error occurred';
  static const String unknownError = 'Unknown error occurred';
  static const String validationError = 'Please check your input';
}

class AppImages {
  static const String logoPath = 'assets/images/logo.png';
  static const String placeholderPath = 'assets/images/placeholder.png';
  static const String noDataPath = 'assets/images/no_data.svg';
  static const String emptyCartPath = 'assets/images/empty_cart.svg';
}

class AppIcons {
  static const String homeIcon = 'assets/icons/home.svg';
  static const String favoritesIcon = 'assets/icons/heart.svg';
  static const String addIcon = 'assets/icons/add.svg';
  static const String notificationsIcon = 'assets/icons/bell.svg';
  static const String profileIcon = 'assets/icons/user.svg';
}