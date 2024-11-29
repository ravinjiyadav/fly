import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:taskit/src/logger/dc_logger.dart';
import 'package:taskit/src/utils/id_generator.dart';

import 'device_info_service.dart';

class DeviceInfoRetrieveService extends DeviceInfoService {
  DeviceInfoRetrieveService._();

  static final DeviceInfoRetrieveService _instance =
      DeviceInfoRetrieveService._();

  static DeviceInfoRetrieveService get instance => _instance;

  Future<void> init() async {
    await instance._initPlatformState();
    await instance._initAppVersion();
  }

  static final DeviceInfoPlugin deviceInfoPlugin = DeviceInfoPlugin();
  String? deviceName;
  String _deviceId = '';

  String _appVersion = 'v1.0.0';

  @override
  String deviceId() => _deviceId;

  Future<String> getIpAddress() async {
    if (kIsWeb) {
      return Future.value('');
    }
    for (final interface in await NetworkInterface.list()) {
      for (final address in interface.addresses) {
        if (!address.isLinkLocal) {
          return address.address;
        }
      }
    }

    return '';
  }

  Future<void> _initPlatformState() async {
    try {
      if (kIsWeb) {
        final webDeviceId = IdGenerator.v1();
        _deviceId = webDeviceId;
        return;
      }

      _deviceId = await IdGenerator.udid();
    } catch (e) {
      logE('Error on device info');
    }
  }

  @override
  String appVersion() {
    return _appVersion;
  }

  Future<void> _initAppVersion() async {
    final packageInfo = await PackageInfo.fromPlatform();
    _appVersion = packageInfo.version;
  }

  @override
  Future<String> buildNumber() async {
    final packageInfo = await PackageInfo.fromPlatform();
    return packageInfo.buildNumber;
  }
}
