import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/errors/app_error.dart';
import '../../../../../core/usecase/usecase.dart';
import '../entities/unit_entity.dart';
import '../repositories/unit_repository.dart';

@lazySingleton
class GetUnitsUseCase extends UseCase<List<UnitEntity>, NoParams> {
  final UnitRepository _repository;

  GetUnitsUseCase(this._repository);

  @override
  Future<Either<AppError, List<UnitEntity>>> call(NoParams params) async {
    return _repository.fetchUnits();
  }
}
