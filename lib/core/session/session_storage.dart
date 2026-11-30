/// Product-agnostic contract for persisting authentication session data.
///
/// Implement against any storage backend. The network interceptors and
/// token-refresh logic depend only on this interface, never on a concrete
/// implementation.
abstract class SessionStorage {
  /// Returns the current access token, or `null` if none is stored.
  Future<String?> getToken();

  /// Persists the access token used for authenticated requests.
  Future<void> saveToken(String token);

  /// Clears the stored access token (called on logout).
  Future<void> clearToken();

  /// Returns the stored refresh token, or `null` if none exists.
  Future<String?> getRefreshToken();

  /// Persists the refresh token.
  Future<void> saveRefreshToken(String token);

  /// Returns the expiry timestamp of the access token, or `null` if unset.
  Future<DateTime?> getTokenExpiry();

  /// Persists the expiry timestamp so the app can proactively refresh.
  Future<void> saveTokenExpiry(DateTime expiry);

  /// Returns `true` if an access token is currently stored.
  Future<bool> hasToken();

  /// Persists the authenticated user as a JSON map.
  Future<void> saveUser(Map<String, dynamic> userJson);

  /// Returns the stored user JSON, or `null` if none exists.
  Future<Map<String, dynamic>?> getUser();

  /// Clears the stored user (called on logout).
  Future<void> clearUser();
}
