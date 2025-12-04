import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:widegts/services/app_exceptions.dart';

class NetworkService {
  final Connectivity _connectivity = Connectivity();

  Future<void> checkInternetOrThrow() async {
    var result = await _connectivity.checkConnectivity();
    if (result == ConnectivityResult.none) {
      throw FetchDataException(
        "No Internet connection. Please check Wi-Fi or mobile data.",
      );
    }
  }

  Stream<bool> get onInternetChanged {
    return _connectivity.onConnectivityChanged.map(
      (result) => result != ConnectivityResult.none,
    );
  }
}
