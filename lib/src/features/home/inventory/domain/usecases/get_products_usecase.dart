import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/errors/app_error.dart';
import '../../../../../core/usecase/usecase.dart';
import '../entities/product_entity.dart';
import '../repositories/inventory_repository.dart';

@lazySingleton
class GetProductsUseCase extends UseCase<List<ProductEntity>, NoParams> {
  final InventoryRepository _repository;

  GetProductsUseCase(this._repository);

  @override
  Future<Either<AppError, List<ProductEntity>>> call(NoParams params) async {
    return _repository.fetchProducts();
  }
}
