import 'package:taskit/src/data/models/auth/refresh_access_token_response.dart';

mixin AuthApi {
  // login

  // forgot password

  Future<RefreshAccessTokenResponse> refreshAccessToken({
    required String refreshToken,
  });
}
