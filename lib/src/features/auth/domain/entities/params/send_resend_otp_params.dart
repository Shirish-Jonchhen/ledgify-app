import 'package:equatable/equatable.dart';

class SendOrResendOtpParams extends Equatable {
  final String phoneNumber;
  final int? resendToken;

  const SendOrResendOtpParams({
    required this.phoneNumber,
    this.resendToken,
  });

  @override
  List<Object?> get props => [phoneNumber, resendToken];
}