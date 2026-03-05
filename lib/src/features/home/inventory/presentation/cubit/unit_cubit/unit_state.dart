import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/entities/unit_entity.dart';

part 'unit_state.freezed.dart';

@freezed
class UnitState with _$UnitState {
  const UnitState._();
  const factory UnitState.initial() = UnitStateInitial;
  const factory UnitState.loading() = UnitStateLoading;
  const factory UnitState.success({required List<UnitEntity> units}) =
      UnitStateSuccess;
  const factory UnitState.failure({required String message}) = UnitStateFailure;
}
