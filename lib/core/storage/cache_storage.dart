/// Generic key-value storage contract.
///
/// Implementations can use any persistence mechanism —
/// flutter_secure_storage, shared_preferences, Hive, SQLite, etc.
/// Callers remain decoupled from the underlying technology.
abstract class CacheStorage {
  /// Returns the stored value for [key], or `null` if absent.
  Future<String?> read(String key);

  /// Persists [value] under [key], replacing any existing entry.
  Future<void> write(String key, String value);

  /// Removes the entry for [key]. No-op if the key does not exist.
  Future<void> delete(String key);

  /// Returns `true` if an entry for [key] exists.
  Future<bool> has(String key);

  /// Clears all entries in this storage.
  Future<void> clear();
}
