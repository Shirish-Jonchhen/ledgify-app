part of 'fetch_db_cubit.dart';



@freezed
class FetchDbState with _$FetchDbState{
  const factory FetchDbState.initial() = _Initial;
  const factory FetchDbState.loading({@Default(0) double progress}) = _Loading;
  const factory FetchDbState.noInternet() = _NoInternet;
  const factory FetchDbState.error({required String message}) = _Error;
  const factory FetchDbState.success({required String message, required File response}) = _Success;
}