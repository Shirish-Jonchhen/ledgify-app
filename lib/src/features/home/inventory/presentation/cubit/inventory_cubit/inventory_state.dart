import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/entities/product_entity.dart';

part 'inventory_state.freezed.dart';

@freezed
class InventoryState with _$InventoryState {
  const InventoryState._();
  const factory InventoryState.initial() = InventoryStateInitial;
  const factory InventoryState.loading() = InventoryStateLoading;
  const factory InventoryState.success({required List<ProductEntity> products}) = InventoryStateSuccess;
  const factory InventoryState.failure({required String message}) = InventoryStateFailure;
}
