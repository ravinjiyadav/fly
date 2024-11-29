abstract class TokenBox {
  String accessToken();

  String refreshToken();

  Future<void> removeAccessToken();

  Future<void> removeRefreshToken();

  Future<void> saveAccessToken(String token);

  Future<void> saveRefreshToken(String token);

  Future<void> clear();
}
