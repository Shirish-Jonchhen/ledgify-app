import 'package:dartz/dartz.dart';

import '../../../../../core/errors/app_error.dart';
import '../entities/dashboard_data.dart';

abstract class DashboardRepository {
  Future<Either<AppError, DashboardData>> fetchDashboardData();
}
