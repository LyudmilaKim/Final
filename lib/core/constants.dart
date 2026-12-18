class AppConstants {
  const AppConstants._();

  static const String appName = 'Sweet Box';

  static const String dessertsUrl =
      'https://raw.githubusercontent.com/LyudmilaKim/Final/main/api/desserts.json';

  static const Duration requestTimeout = Duration(seconds: 10);
  static const Duration searchDebounce = Duration(milliseconds: 400);

  static const String darkModeKey = 'is_dark_mode';
  static const String cartKey = 'cart_items';

  static const String customerNameKey = 'customer_name';

  static const String deepLinkScheme = 'narxoz';
  static const String deepLinkHost = 'store';
}