import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../../../core/services/secure_storage_service.dart';

/// Concrete implementation of [SecureStorageService] backed by
/// [flutter_secure_storage].
///
/// On Android uses `EncryptedSharedPreferences` for hardware-backed
/// encryption. On iOS uses the Keychain.
class SecureStorageServiceImpl implements SecureStorageService {
  SecureStorageServiceImpl()
      : _storage = const FlutterSecureStorage(
          aOptions: AndroidOptions(encryptedSharedPreferences: true),
          iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock),
        );

  final FlutterSecureStorage _storage;

  @override
  Future<String?> read(String key) => _storage.read(key: key);

  @override
  Future<void> write(String key, String value) =>
      _storage.write(key: key, value: value);

  @override
  Future<void> delete(String key) => _storage.delete(key: key);

  @override
  Future<void> deleteAll() => _storage.deleteAll();
}
