import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/errors/app_error.dart';
import '../../../../../core/usecase/usecase.dart';
import '../repositories/inventory_repository.dart';

@lazySingleton
class DeleteProductUseCase extends UseCase<Unit, String> {
  final InventoryRepository _repository;

  DeleteProductUseCase(this._repository);

  @override
  Future<Either<AppError, Unit>> call(String params) async {
    return _repository.deleteProduct(params);
  }
}
