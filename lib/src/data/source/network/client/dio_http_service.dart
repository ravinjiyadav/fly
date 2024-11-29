import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:taskit/src/data/models/error/api_error.dart';
import 'package:taskit/src/logger/dc_logger.dart';

import 'app_config_service.dart';
import 'error/app_exception.dart';
import 'http_service.dart';
import 'interceptors/loggy_dio_interceptor.dart';
import 'interceptors/retry_on_connection_change_interceptor.dart';

/// Http service implementation using the Dio package
///
/// See https://pub.dev/packages/dio
class DioHttpService implements HttpService {
  /// The Dio Http client

  /// Creates new instance of [DioHttpService]
  DioHttpService({
    required this.appConfigService,
    Dio? dioOverride,
    List<Interceptor> interceptors = const [],
  }) {
    dio = dioOverride ?? Dio(baseOptions);
    if (interceptors.isNotEmpty) {
      dio.interceptors.addAll(interceptors);
    }

    dio.interceptors.add(RetryOnConnectionChangeInterceptor(dio: dio));

    dio.interceptors
        .add(LoggyDioInterceptor(requestBody: true, requestHeader: true));
  }

  final AppConfigService appConfigService;
  late final Dio dio;

  /// The Dio base options
  BaseOptions get baseOptions => BaseOptions(
        baseUrl: baseUrl,
        headers: headers,
      );

  @override
  String get baseUrl => appConfigService.baseUrl();

  @override
  Map<String, String> headers = {
    'accept': 'application/json',
    'content-type': 'application/json',
    'Access-Control-Allow-Origin': '*',
  };

  @override
  Future<dynamic> get(
    String path, {
    Map<String, dynamic>? queryParameters,
    bool forceRefresh = false,
    CancelToken? cancelToken,
  }) async {
    return callApi(
      dio.get(
        path,
        queryParameters: queryParameters,
        cancelToken: cancelToken,
      ),
    );
  }

  @override
  Future<dynamic> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    CancelToken? cancelToken,
  }) async {
    return callApi(
      dio.post<dynamic>(
        path,
        data: data,
        queryParameters: queryParameters,
        cancelToken: cancelToken,
        options: Options(headers: headers),
      ),
    );
  }

  @override
  Future<dynamic> delete(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    CancelToken? cancelToken,
  }) {
    return callApi(
      dio.delete<dynamic>(
        path,
        data: data,
        queryParameters: queryParameters,
        cancelToken: cancelToken,
        options: Options(headers: headers),
      ),
    );
  }

  @override
  Future<dynamic> put(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    CancelToken? cancelToken,
  }) {
    return callApi(
      dio.put<dynamic>(
        path,
        data: data,
        queryParameters: queryParameters,
        cancelToken: cancelToken,
        options: Options(headers: headers),
      ),
    );
  }

  @override
  Future<dynamic> patch(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    CancelToken? cancelToken,
  }) {
    return callApi(
      dio.patch<dynamic>(
        path,
        data: data,
        queryParameters: queryParameters,
        cancelToken: cancelToken,
        options: Options(headers: headers),
      ),
    );
  }

  Future<dynamic> callApi(
    Future<Response<dynamic>> api,
  ) async {
    try {
      final response = await api;
      if (response.statusCode == 200 || response.statusCode == 201) {
        return Future.value(response.data);
      } else {
        return Future.error(parseHttpException(response));
      }
    } on DioException catch (e) {
      return Future.error(parseDioError(e));
    }
  }

  dynamic parseDioError(DioException error) {
    logD(
      'Parse Error => message =>${error.message}\n error =>${error.error} \n'
      ' type=>${error.type}\n '
      'socket exception = ${error.error is SocketException}',
    );

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return AppException.error('Connection Time out');
      case DioExceptionType.sendTimeout:
        return AppException.error('Send Time out');
      case DioExceptionType.receiveTimeout:
        return AppException.error('Receive Time out');
      case DioExceptionType.cancel:
        return RequestCanceledException();
      case DioExceptionType.badResponse:
        return ApiError.fromJson(error.response!.data);
      case DioExceptionType.unknown:
        if (error.error is SocketException) {
          return AppException.noInternet(requestOptions: error.requestOptions);
        }
        return AppException.error('Error Occurred!!');

      case DioExceptionType.badCertificate:
        return AppException.error('Bad Certificate Error');
      case DioExceptionType.connectionError:
        return AppException.error('Connection Error');
    }
  }

  dynamic parseHttpException(Response? response) {
    logD('parseHttpException $response');
    if (response == null) {
      return AppException.error('Error occurred!!');
    }
    switch (response.statusCode) {
      case 400:
        return AppException.error(response.data.toString());
      case 401:
      case 403:
        return AppException.error(response.data.toString());
      case 422:
        return ApiError.fromJson(response.data);
      case 500:
        return AppException.error(
          'Error occurred while Communication with Server with StatusCode'
          ' : ${response.statusCode}',
        );
      default:
        return ApiError.fromJson(response.data);
    }
  }
}
