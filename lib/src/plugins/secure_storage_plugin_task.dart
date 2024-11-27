import 'package:app_manager/app_manager.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

FlutterSecureStorage secureStorageManager = const FlutterSecureStorage();

class SecureStoragePluginTask implements PluginTask {
  @override
  Future<void> invoke() async {
    const iosOptions =
        IOSOptions(accessibility: KeychainAccessibility.first_unlock);

    secureStorageManager = FlutterSecureStorage(
      aOptions: _getAndroidOptions(),
      iOptions: iosOptions,
    );
  }

  AndroidOptions _getAndroidOptions() => const AndroidOptions(
        encryptedSharedPreferences: true,
      );
}
