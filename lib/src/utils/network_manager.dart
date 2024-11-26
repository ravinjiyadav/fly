import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';

/// This class checks if the device has internet connectivity or not
class NetworkManager {
  static final NetworkManager shared = NetworkManager._internal();

  NetworkManager._internal();

  factory NetworkManager() {
    return shared;
  }

  final StreamController<bool?> _onInternetConnected =
      StreamController.broadcast();

  Stream<bool?> get internetConnectionStream => _onInternetConnected.stream;
  final Connectivity connectivity = Connectivity();
  bool isInternetConnected = false;

  // Initialize Network Manager
  initialiseNetworkManager() async {
    List<ConnectivityResult> result = await connectivity.checkConnectivity();
    await _checkStatus(result);
    connectivity.onConnectivityChanged.listen((result) {
      _checkStatus(result);
    });
  }

  // Check if the device is connected to the internet
  Future<bool?> isConnected() async {
    List<ConnectivityResult> result = await connectivity.checkConnectivity();
    return await _checkStatus(result);
  }

  // Check the current network status and return connectivity status
  Future<bool?> _checkStatus(List<ConnectivityResult> results) async {
    bool isInternet = false; // Default to no internet

    for (var result in results) {
      switch (result) {
        case ConnectivityResult.wifi:
          isInternet = true; // Wi-Fi is available
          break;
        case ConnectivityResult.mobile:
          isInternet = true; // Mobile network is available
          break;
        case ConnectivityResult.ethernet:
          isInternet = true; // Ethernet is available
          break;
        case ConnectivityResult.vpn:
          isInternet = await isVpnActive(); // Check if VPN is active
          break;
        case ConnectivityResult.none:
          isInternet = false; // No network available
          break;
        default:
          isInternet = false;
          break;
      }

      if (isInternet) break; // If we find a connection, stop checking further
    }

    if (isInternet) {
      bool? actualConnection = await _updateConnectionStatus();
      isInternet = actualConnection ?? false;
    }

    if (isInternetConnected != isInternet) {
      isInternetConnected = isInternet;
      _onInternetConnected.sink.add(isInternet);
    }

    return isInternet;
  }

  // Check if VPN is active
  Future<bool> isVpnActive() async {
    bool isVpnActive = false;
    try {
      List<NetworkInterface> interfaces = await NetworkInterface.list(
        includeLoopback: false,
        type: InternetAddressType.any,
      );

      // Look for VPN-like interfaces
      isVpnActive = interfaces.any((interface) =>
          interface.name.contains("tun") ||
          interface.name.contains("ppp") ||
          interface.name.contains("pptp"));
    } catch (e) {
      isVpnActive = false;
    }
    return isVpnActive;
  }

  // Check actual internet connectivity by trying to resolve an address
  Future<bool?> _updateConnectionStatus() async {
    bool? isConnected;
    try {
      final List<InternetAddress> result =
          await InternetAddress.lookup('google.com');
      if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
        isConnected = true;
      }
    } on SocketException catch (_) {
      isConnected = false;
      return false;
    }
    return isConnected;
  }

  // Dispose stream to prevent memory leaks
  disposeStream() {
    _onInternetConnected.close();
  }
}
