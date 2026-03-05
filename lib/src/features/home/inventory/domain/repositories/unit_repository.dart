import 'package:dartz/dartz.dart';

import '../../../../../core/errors/app_error.dart';
import '../entities/unit_entity.dart';

abstract class UnitRepository {
  Future<Either<AppError, List<UnitEntity>>> fetchUnits();
  Future<Either<AppError, UnitEntity>> addUnit(UnitEntity unit);
  Future<Either<AppError, Unit>> deleteUnit(String id);
}
