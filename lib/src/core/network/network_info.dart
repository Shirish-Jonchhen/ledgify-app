import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

abstract class NetworkInfo {
  Future<bool> get isConnected;

  /// Synchronous cached connectivity flag used for immediate checks.
  bool get isConnectedSync;

  /// Stream of connectivity changes emitting the latest connection state.
  Stream<bool> get onStatusChange;
}

@LazySingleton(as: NetworkInfo)
class NetworkInfoImpl implements NetworkInfo {
  final InternetConnectionChecker connectionChecker;
  bool _hasConnection = true; // optimistic default

  NetworkInfoImpl(this.connectionChecker) {
    connectionChecker.hasConnection.then((value) => _hasConnection = value);
    connectionChecker.onStatusChange.listen((status) {
      _hasConnection = status == InternetConnectionStatus.connected;
    });
  }

  @override
  Future<bool> get isConnected => connectionChecker.hasConnection;

  @override
  bool get isConnectedSync => _hasConnection;

  @override
  Stream<bool> get onStatusChange => connectionChecker.onStatusChange
      .map((status) => status == InternetConnectionStatus.connected);
}
