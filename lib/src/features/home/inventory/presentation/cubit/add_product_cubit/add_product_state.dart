import 'package:freezed_annotation/freezed_annotation.dart';

part 'add_product_state.freezed.dart';

@freezed
class AddProductState with _$AddProductState {
  const AddProductState._();
  const factory AddProductState.initial() = AddProductStateInitial;
  const factory AddProductState.loading() = AddProductStateLoading;
  const factory AddProductState.success() = AddProductStateSuccess;
  const factory AddProductState.failure({required String message}) = AddProductStateFailure;
}
