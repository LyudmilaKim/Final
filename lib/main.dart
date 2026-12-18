import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app.dart';
import 'providers/cart_provider.dart';
import 'providers/dessert_provider.dart';
import 'providers/profile_provider.dart';
import 'providers/theme_provider.dart';
import 'services/api_service.dart';
import 'services/secure_storage_service.dart';
import 'services/storage_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final storage = await StorageService.init();
  final isDark = storage.loadDarkMode();
  final savedCart = storage.loadCart();

  final secureStorage = SecureStorageService();
  final savedName = await secureStorage.readCustomerName();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ThemeProvider(storage, isDark: isDark),
        ),
        ChangeNotifierProvider(
          create: (_) => CartProvider(storage, initialItems: savedCart),
        ),
        ChangeNotifierProvider(
          create: (_) => ProfileProvider(secureStorage, initialName: savedName),
        ),
        ChangeNotifierProvider(
          create: (_) => DessertProvider(ApiService())..loadDesserts(),
        ),
      ],
      child: const SweetBoxApp(),
    ),
  );
}