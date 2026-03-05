import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/errors/app_error.dart';
import '../../../../../core/usecase/usecase.dart';
import '../repositories/unit_repository.dart';

@lazySingleton
class DeleteUnitUseCase extends UseCase<Unit, String> {
  final UnitRepository _repository;

  DeleteUnitUseCase(this._repository);

  @override
  Future<Either<AppError, Unit>> call(String params) async {
    return _repository.deleteUnit(params);
  }
}
