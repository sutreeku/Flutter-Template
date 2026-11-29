import 'package:komandor_start/features/auth/domain/auth_tokens.dart';
import 'package:komandor_start/shared/storage/secure_storage.dart';

class TokenStorage {
  TokenStorage(this._storage);

  static const _accessKey = 'auth.access_token';
  static const _refreshKey = 'auth.refresh_token';

  final SecureStorage _storage;

  Future<AuthTokens?> read() async {
    final access = await _storage.read(key: _accessKey);
    final refresh = await _storage.read(key: _refreshKey);
    if (access == null || access.isEmpty) {
      return null;
    }
    return AuthTokens(
      accessToken: access,
      refreshToken: refresh ?? '',
    );
  }

  Future<void> write(AuthTokens tokens) async {
    await _storage.write(key: _accessKey, value: tokens.accessToken);
    await _storage.write(key: _refreshKey, value: tokens.refreshToken);
  }

  Future<void> clear() async {
    await _storage.delete(key: _accessKey);
    await _storage.delete(key: _refreshKey);
  }
}
