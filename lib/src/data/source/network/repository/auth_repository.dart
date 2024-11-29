import 'dart:convert';
import 'package:taskit/src/data/models/auth/refresh_access_token_response.dart';

import '../api/auth_api.dart';
import '../client/app_config_service.dart';
import '../client/endpoints/endpoints.dart';
import '../client/http_service.dart';

class AuthRepository implements AuthApi {
  AuthRepository({
    required this.httpService,
    required this.appConfigService,
  });

  final HttpService httpService;
  final AppConfigService appConfigService;

  @override
  Future<RefreshAccessTokenResponse> refreshAccessToken({
    required String refreshToken,
  }) {
    return httpService
        .post(
          Endpoints.auth.refreshAccessToken,
          data: jsonEncode({'refreshToken': refreshToken}),
        )
        .then((value) => value as Map<String, dynamic>)
        .then(RefreshAccessTokenResponse.fromJson);
  }
}
