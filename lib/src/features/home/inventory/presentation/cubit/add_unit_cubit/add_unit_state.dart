import 'package:freezed_annotation/freezed_annotation.dart';

part 'add_unit_state.freezed.dart';

@freezed
class AddUnitState with _$AddUnitState {
  const AddUnitState._();
  const factory AddUnitState.initial() = AddUnitStateInitial;
  const factory AddUnitState.loading() = AddUnitStateLoading;
  const factory AddUnitState.success() = AddUnitStateSuccess;
  const factory AddUnitState.failure({required String message}) = AddUnitStateFailure;
}
