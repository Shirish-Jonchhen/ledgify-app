import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/cheque_entity.dart';

part 'cheque_state.freezed.dart';

@freezed
class ChequeState with _$ChequeState {
  const factory ChequeState.initial() = _Initial;
  const factory ChequeState.loading() = _Loading;
  const factory ChequeState.success({required List<ChequeEntity> cheques}) =
      _Success;
  const factory ChequeState.failure({required String message}) = _Failure;
}
