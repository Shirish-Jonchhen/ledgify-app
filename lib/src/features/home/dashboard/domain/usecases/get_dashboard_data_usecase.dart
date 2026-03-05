import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:ledgify/src/core/errors/app_error.dart';
import 'package:ledgify/src/core/usecase/usecase.dart';


import '../entities/dashboard_data.dart';
import '../repositories/dashboard_repository.dart';

@lazySingleton
class GetDashboardDataUseCase extends UseCase<DashboardData, NoParams> {
  final DashboardRepository _repository;

  GetDashboardDataUseCase(this._repository);

  @override
  Future<Either<AppError, DashboardData>> call(NoParams params) async {
    return _repository.fetchDashboardData();
  }
}
