part of 'verify_otp_cubit.dart';

@freezed
class VerifyOtpState with _$VerifyOtpState {
  const factory VerifyOtpState.initial() = _Initial;
  const factory VerifyOtpState.loading() = _Loading;
  const factory VerifyOtpState.noInternet() = _NoInternet;
  const factory VerifyOtpState.error({required String message}) = _Error;
  const factory VerifyOtpState.success({
    required String message,
    required supabase.AuthResponse response,
  }) = _Success;
}
