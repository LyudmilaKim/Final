import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../core/constants.dart';

class SecureStorageService {
  SecureStorageService({FlutterSecureStorage? storage})
      : _storage = storage ??
            const FlutterSecureStorage(
              aOptions: AndroidOptions(encryptedSharedPreferences: true),
            );

  final FlutterSecureStorage _storage;

  Future<String?> readCustomerName() async {
    try {
      return await _storage.read(key: AppConstants.customerNameKey);
    } catch (_) {
      return null;
    }
  }

  Future<void> saveCustomerName(String name) =>
      _storage.write(key: AppConstants.customerNameKey, value: name);

  Future<void> deleteCustomerName() =>
      _storage.delete(key: AppConstants.customerNameKey);
}