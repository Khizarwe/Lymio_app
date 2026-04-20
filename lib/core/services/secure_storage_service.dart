/// Abstract interface for encrypted key-value storage.
///
/// All feature layers depend on this contract, never on a concrete
/// implementation. The concrete class lives in the data layer.
abstract class SecureStorageService {
  /// Returns the value associated with [key], or `null` if absent.
  Future<String?> read(String key);

  /// Persists [value] under [key], overwriting any existing entry.
  Future<void> write(String key, String value);

  /// Removes the entry for [key]. No-op if the key does not exist.
  Future<void> delete(String key);

  /// Removes all entries from storage.
  Future<void> deleteAll();
}
