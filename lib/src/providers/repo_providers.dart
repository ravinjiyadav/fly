import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskit/src/data/source/network/api/entry_api.dart';
import 'package:taskit/src/data/source/network/client/device_info_retrieve_service.dart';
import 'package:taskit/src/data/source/network/repository/entry_repository.dart';

import '../data/source/network/client/dio_http_service.dart';
import '../data/source/network/client/interceptors/token_interceptor.dart';
import '../data/source/network/network_config.dart';
import 'box_providers.dart';

final dioHttpServiceProvider = Provider<DioHttpService>((ref) {
  return DioHttpService(
    appConfigService: appConfigService,
    interceptors: [
      TokenInterceptor(
        tokenBox: ref.watch(tokenBoxProvider),
        deviceInfoService: DeviceInfoRetrieveService.instance,
        appConfigService: appConfigService,
      ),
    ],
  );
});

final entryRepoProvider = Provider.autoDispose<EntryApi>((ref) {
  return EntryRepository(
    ref: ref,
    appConfigService: appConfigService,
    httpService: ref.watch(dioHttpServiceProvider),
  );
});
