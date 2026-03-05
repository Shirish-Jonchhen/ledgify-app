part of 'send_resend_otp_cubit.dart';

@freezed
class SendResendOtpState with _$SendResendOtpState{
  const factory SendResendOtpState.initial() = _Initial;
  const factory SendResendOtpState.loading() = _Loading;
  const factory SendResendOtpState.noInternet() = _NoInternet;
  const factory SendResendOtpState.error({required String message}) = _Error;
  const factory SendResendOtpState.success({required String message, required OtpResponse response}) = _Success;
  const factory SendResendOtpState.resent({required String message, required OtpResponse response}) = _Resent;
}