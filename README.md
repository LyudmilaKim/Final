# Final
Sweet Box — Dessert Shop

Cross-platform Flutter app for ordering desserts: catalog loaded from a cloud REST API, live search, cart synced across screens, dark mode, and an offline cart that survives an app restart.

Features

Area	What is implemented
Screens	Catalog → Details → Cart → Settings (named routes, onGenerateRoute)
UI/UX	Responsive grid (SliverGridDelegateWithMaxCrossAxisExtent), two-column details on tablets, Wrap chips, no RenderFlex overflow, Hero photo animation, Pull-to-Refresh
State	provider + ChangeNotifier: DessertProvider, CartProvider, ThemeProvider, ProfileProvider. The cart badge in the AppBar updates instantly from any screen
Networking	http GET to a cloud JSON endpoint, type-safe Dessert.fromJson with (json['price'] as num).toDouble(), 3 UI states: Loading → Success → Error with Retry
Persistence	Theme loaded before runApp(), cart cached with jsonEncode in SharedPreferences → passes the Kill App & Restart test
Bonus	🔐 flutter_secure_storage (customer name in Keychain/KeyStore) · 🔗 deep link narxoz://store/product/<id> · 🔍 search with 400 ms debounce · 🎨 custom icon + splash

Architecture

lib/
├── main.dart                 # loads theme + cart from disk, then runApp()
├── app.dart                  # MaterialApp, theme mode, deep-link listener
├── core/                     # constants, theme, routes, formatters, deep-link parser
├── models/                   # Dessert, CartItem (immutable, Equatable, fromJson/toJson)
├── services/                 # ApiService (http), StorageService, SecureStorageService
├── providers/                # ChangeNotifier state: catalog, cart, theme, profile
├── screens/                  # home, details, cart, settings
└── widgets/                  # reusable UI: cards, badge, state views, selectors

Data flow: Screen → context.read<Provider>().action() → provider updates state → notifyListeners() → every context.watch widget rebuilds → cart is saved to disk.
Run
bash
flutter pub get
dart run flutter_native_splash:create
dart run flutter_launcher_icons
flutter run
Tech stack

Flutter 3 · Dart 3 (sound null safety) · provider · http · shared_preferences · flutter_secure_storage · app_links · equatable · flutter_native_splash · flutter_launcher_icons
<img width="695" height="860" alt="image" src="https://github.com/user-attachments/assets/9ec671a6-0fd8-4e10-8ab2-0c0a6ceebeb1" />
<img width="687" height="802" alt="image" src="https://github.com/user-attachments/assets/ea8e8779-6d9e-4210-ab25-cfea0171a56b" />
<img width="692" height="848" alt="image" src="https://github.com/user-attachments/assets/31271079-51bb-4e24-aa9e-4dffeb087d93" />

