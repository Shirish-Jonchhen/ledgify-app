import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:ledgify/src/core/usecase/usecase.dart';

import '../../../../../core/errors/app_error.dart';
import '../entities/product_creation_payload.dart';
import '../entities/product_entity.dart';
import '../repositories/inventory_repository.dart';

@lazySingleton
class AddProductUseCase extends UseCase<ProductEntity, ProductCreationPayload> {
  final InventoryRepository _repository;

  AddProductUseCase(this._repository);

  @override
  Future<Either<AppError, ProductEntity>> call(ProductCreationPayload params) async {
    return _repository.addProduct(params);
  }
}
