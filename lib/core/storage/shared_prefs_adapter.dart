import 'package:shared_preferences/shared_preferences.dart';
import 'package:tred_mobile_core/core/storage/cache_storage.dart';

/// [CacheStorage] backed by shared_preferences.
/// Use for non-sensitive values: settings, preferences, flags.
class SharedPrefsAdapter implements CacheStorage {
  const SharedPrefsAdapter(this._prefs);

  final SharedPreferences _prefs;

  @override
  Future<String?> read(String key) async => _prefs.getString(key);

  @override
  Future<void> write(String key, String value) async =>
      _prefs.setString(key, value);

  @override
  Future<void> delete(String key) async => _prefs.remove(key);

  @override
  Future<bool> has(String key) async => _prefs.containsKey(key);

  @override
  Future<void> clear() async => _prefs.clear();
}
