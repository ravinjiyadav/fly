import '../../local_store.dart';
import 'token_box.dart';
import 'token_box_key.dart';

class TokenBoxImpl implements TokenBox {
  factory TokenBoxImpl.init({required LocalStore store}) {
    return TokenBoxImpl._(store);
  }

  const TokenBoxImpl._(this.localStore);

  final LocalStore localStore;

  @override
  String accessToken() {
    return localStore.getString(TokenBoxKey.accessToken.name) ?? '';
  }

  @override
  Future<void> clear() {
    return localStore.clear();
  }

  @override
  String refreshToken() {
    return localStore.getString(TokenBoxKey.refreshToken.name) ?? '';
  }

  @override
  Future<void> removeAccessToken() {
    return localStore.remove(TokenBoxKey.accessToken.name);
  }

  @override
  Future<void> removeRefreshToken() {
    return localStore.remove(TokenBoxKey.refreshToken.name);
  }

  @override
  Future<void> saveAccessToken(String token) {
    return localStore.putString(TokenBoxKey.accessToken.name, token);
  }

  @override
  Future<void> saveRefreshToken(String token) {
    return localStore.putString(TokenBoxKey.refreshToken.name, token);
  }
}
