import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:ledgify/src/core/usecase/usecase.dart';

import '../../../../../core/errors/app_error.dart';
import '../entities/unit_entity.dart';
import '../repositories/unit_repository.dart';

@lazySingleton
class AddUnitUseCase extends UseCase<UnitEntity, UnitEntity> {
  final UnitRepository _repository;

  AddUnitUseCase(this._repository);

  @override
  Future<Either<AppError, UnitEntity>> call(UnitEntity params) async {
    return _repository.addUnit(params);
  }
}
