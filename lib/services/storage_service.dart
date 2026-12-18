import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../core/constants.dart';
import '../models/cart_item.dart';

class StorageService {
  StorageService._(this._prefs);

  final SharedPreferences _prefs;

  static Future<StorageService> init() async {
    final prefs = await SharedPreferences.getInstance();
    return StorageService._(prefs);
  }

  bool loadDarkMode() => _prefs.getBool(AppConstants.darkModeKey) ?? false;

  Future<void> saveDarkMode(bool isDark) =>
      _prefs.setBool(AppConstants.darkModeKey, isDark);

  List<CartItem> loadCart() {
    final raw = _prefs.getString(AppConstants.cartKey);
    if (raw == null || raw.isEmpty) return const [];
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return list
          .map((e) => CartItem.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return const [];
    }
  }

  Future<void> saveCart(List<CartItem> items) {
    final raw = jsonEncode(items.map((item) => item.toJson()).toList());
    return _prefs.setString(AppConstants.cartKey, raw);
  }
}