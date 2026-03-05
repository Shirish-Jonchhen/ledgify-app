import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:ledgify/src/core/errors/app_error.dart';
import 'package:ledgify/src/features/home/inventory/domain/entities/product_creation_payload.dart';
import 'package:ledgify/src/features/home/inventory/domain/usecases/add_product_usecase.dart';
import 'package:ledgify/src/features/home/inventory/domain/usecases/update_product_usecase.dart';

import 'add_product_state.dart';

@injectable
class AddProductCubit extends Cubit<AddProductState> {
  final AddProductUseCase _addUseCase;
  final UpdateProductUseCase _updateUseCase;

  AddProductCubit(this._addUseCase, this._updateUseCase)
      : super(const AddProductState.initial());

  Future<void> addProduct(ProductCreationPayload product) async {
    print('AddProductCubit.addProduct -> ${product.name}');
    emit(const AddProductState.loading());
    final result = await _addUseCase(product);
    emit(
      result.fold(
        (error) => AddProductState.failure(message: _mapError(error)),
        (_) => const AddProductState.success(),
      ),
    );
  }

  Future<void> updateProduct(ProductCreationPayload product) async {
    print('AddProductCubit.updateProduct -> ${product.name}');
    emit(const AddProductState.loading());
    final result = await _updateUseCase(product);
    emit(
      result.fold(
        (error) => AddProductState.failure(message: _mapError(error)),
        (_) => const AddProductState.success(),
      ),
    );
  }

  String _mapError(AppError error) => error.when(
        serverError: (message) => message,
        noInternet: () => 'No internet connection',
      );
}
