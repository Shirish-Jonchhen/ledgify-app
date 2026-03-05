part of 'profile_setup_cubit.dart';


@freezed
class ProfileSetupState with _$ProfileSetupState{
  const factory ProfileSetupState.initial() = _Initial;
  const factory ProfileSetupState.loading() = _Loading;
  const factory ProfileSetupState.error({required String message}) = _Error;
  const factory ProfileSetupState.success({required String message, required bool response}) = _Success;
}