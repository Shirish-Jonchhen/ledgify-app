import 'package:equatable/equatable.dart';

class LoginParams extends Equatable {
  final String idToken;
  final String deviceInfo;

  const LoginParams({
    required this.idToken,
    required this.deviceInfo,
  });

  @override
  List<Object?> get props => [idToken, deviceInfo];
}