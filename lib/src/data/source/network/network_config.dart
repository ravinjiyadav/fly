import 'package:flutter/foundation.dart';

import 'client/app_config_service.dart';

AppConfigService appConfigService = _AppConfigServiceImpl();

class _AppConfigServiceImpl implements AppConfigService {
  static String backendUrl =
      kDebugMode || kProfileMode ? backendDevUrl : backendProdUrl;

  static String backendDevUrl = 'https://zoyo-be.vercel.app';
  static String backendProdUrl = 'https://zoyo-be.vercel.app';

  @override
  String baseUrl() => backendUrl;

  @override
  String googlePlaceApiKey() => 'AIzaSyB5KX_432ltnUHYUb0mXYN-2pBAodI7yr8';

  @override
  String crashReportingUrl() {
    return "";
  }
}
