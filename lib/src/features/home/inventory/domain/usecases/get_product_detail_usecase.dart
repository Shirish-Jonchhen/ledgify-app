import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:ledgify/src/core/errors/app_error.dart';
import 'package:ledgify/src/core/usecase/usecase.dart';

import '../entities/product_detail.dart';
import '../repositories/inventory_repository.dart';

@lazySingleton
class GetProductDetailUseCase extends UseCase<ProductDetail, String> {
  final InventoryRepository _repository;

  GetProductDetailUseCase(this._repository);

  @override
  Future<Either<AppError, ProductDetail>> call(String params) async {
    return _repository.getProductDetail(params);
  }
}
