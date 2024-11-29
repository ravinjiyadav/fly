abstract class DeviceInfoService {
  String appVersion();

  String deviceId();

  Future<String> buildNumber();
}
