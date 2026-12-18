import 'package:flutter/foundation.dart';

import '../services/secure_storage_service.dart';

class ProfileProvider extends ChangeNotifier {
  ProfileProvider(this._secureStorage, {String? initialName})
      : _customerName = initialName;

  final SecureStorageService _secureStorage;
  String? _customerName;

  String? get customerName => _customerName;
  bool get hasName => (_customerName ?? '').isNotEmpty;

  Future<void> saveName(String name) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      _customerName = null;
      notifyListeners();
      await _secureStorage.deleteCustomerName();
      return;
    }
    _customerName = trimmed;
    notifyListeners();
    await _secureStorage.saveCustomerName(trimmed);
  }
}