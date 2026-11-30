import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:tred_mobile_core/core/storage/cache_storage.dart';

/// [CacheStorage] backed by flutter_secure_storage.
/// Use for sensitive values: tokens, keys, PINs.
class SecureStorageAdapter implements CacheStorage {
  const SecureStorageAdapter([FlutterSecureStorage? storage])
      : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;

  @override
  Future<String?> read(String key) => _storage.read(key: key);

  @override
  Future<void> write(String key, String value) =>
      _storage.write(key: key, value: value);

  @override
  Future<void> delete(String key) => _storage.delete(key: key);

  @override
  Future<bool> has(String key) => _storage.containsKey(key: key);

  @override
  Future<void> clear() => _storage.deleteAll();
}
