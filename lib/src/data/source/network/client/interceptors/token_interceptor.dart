import 'package:dio/dio.dart';
import 'package:taskit/src/logger/dc_logger.dart';

import '../../../local/boxes/token/token_box.dart';
import '../../repository/auth_repository.dart';
import '../app_config_service.dart';
import '../device_info_service.dart';
import '../dio_http_service.dart';
import '../error/error_parser.dart';

class TokenInterceptor extends Interceptor {
  TokenInterceptor({
    required this.tokenBox,
    required this.deviceInfoService,
    required this.appConfigService,
  });

  final TokenBox tokenBox;
  final DeviceInfoService deviceInfoService;
  final AppConfigService appConfigService;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers.addAll({'DEVICE-ID': deviceInfoService.deviceId()});
    options.headers
        .addAll({'Authorization': 'Bearer ${tokenBox.accessToken()}'});

    logD(
      'REQUEST[\nMethod: => ${options.method}]\nPATH: => '
      '${options.path}\nHeaders: => ${options.headers}',
    );
    return super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final statusCode = err.response?.statusCode;
    if (statusCode == 401) {
      logD('401 code refresh token');
      final httpService = DioHttpService(
        appConfigService: appConfigService,
      );

      final authRepo = AuthRepository(
        httpService: httpService,
        appConfigService: appConfigService,
      );

      authRepo
          .refreshAccessToken(refreshToken: tokenBox.refreshToken())
          .then((value) async {
        await tokenBox.saveAccessToken(value.accessToken);
        logD('Refreshed Token Saved');
        // retry the last api
        final requestOptions = err.requestOptions;
        final headers = requestOptions.headers;
        headers['Authorization'] = 'Bearer ${value.accessToken}';
        headers['accept'] = 'application/json';
        headers['content-type'] = 'application/json';
        logD(
          'After Refresh Token updated Headers: => $headers',
        );

        final responseResolveHttpService = DioHttpService(
          appConfigService: appConfigService,
        );

        logD('Response resolve http service');

        await responseResolveHttpService.dio
            .fetch(requestOptions)
            .then((value) {
          logD('Refreshed api ${value.requestOptions} ${value.headers}');

          return handler.resolve(value);
        }).onError((error, stackTrace) {
          logE(ErrorParser.parseAsSingleMessage(error), stackTrace: stackTrace);
          super.onError(err, handler);
        });
      }).onError((error, stackTrace) {
        logD('Error while refreshing token, Need a logout Now!');
        logE(ErrorParser.parseAsSingleMessage(error), stackTrace: stackTrace);
        super.onError(err, handler);
      });
    } else if (statusCode == 403) {
      logD('Forbidden do a logout');
      super.onError(err, handler);
    } else {
      super.onError(err, handler);
    }
  }
}
