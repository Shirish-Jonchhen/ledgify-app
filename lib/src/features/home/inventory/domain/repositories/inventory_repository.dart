import 'package:dartz/dartz.dart';
import 'package:ledgify/src/features/home/inventory/domain/entities/product_detail.dart';

import '../../../../../core/errors/app_error.dart';
import '../entities/product_creation_payload.dart';
import '../entities/product_entity.dart';

abstract class InventoryRepository {
  Future<Either<AppError, List<ProductEntity>>> fetchProducts();
  Future<Either<AppError, ProductDetail>> getProductDetail(String id);
  Future<Either<AppError, ProductEntity>> addProduct(ProductCreationPayload product);
  Future<Either<AppError, ProductEntity>> updateProduct(ProductCreationPayload product);
  Future<Either<AppError, Unit>> deleteProduct(String id);
}
