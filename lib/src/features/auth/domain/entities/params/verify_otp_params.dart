import 'package:equatable/equatable.dart';

class VerifyOtpParams extends Equatable {
  final String verificationId;
  final String code;

  const VerifyOtpParams({
    required this.verificationId,
    required this.code,
  });

  @override
  List<Object?> get props => [verificationId, code];
}