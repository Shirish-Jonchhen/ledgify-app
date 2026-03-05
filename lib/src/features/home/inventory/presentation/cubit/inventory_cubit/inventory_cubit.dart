import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:ledgify/src/core/errors/app_error.dart';
import 'package:ledgify/src/core/usecase/usecase.dart';
import 'package:ledgify/src/features/home/inventory/domain/usecases/delete_product_usecase.dart';
import 'package:ledgify/src/features/home/inventory/domain/usecases/get_products_usecase.dart';

import 'inventory_state.dart';

@injectable
class InventoryCubit extends Cubit<InventoryState> {
  final GetProductsUseCase _useCase;
  final DeleteProductUseCase _deleteProductUseCase;

  InventoryCubit(this._useCase, this._deleteProductUseCase)
      : super(const InventoryState.initial());

  Future<void> loadProducts() async {
    emit(const InventoryState.loading());
    final result = await _useCase(const NoParams());
    emit(
      result.fold(
        (error) => InventoryState.failure(message: _mapError(error)),
        (products) => InventoryState.success(products: products),
      ),
    );
  }

  Future<Either<AppError, Unit>> deleteProduct(String id) async {
    final result = await _deleteProductUseCase(id);
    await result.fold(
      (error) async {
        // no state change; the caller handles the error message
      },
      (_) async {
        await loadProducts();
      },
    );
    return result;
  }

  String _mapError(AppError error) => error.when(
        serverError: (message) => message,
        noInternet: () => 'No internet connection',
      );
}
