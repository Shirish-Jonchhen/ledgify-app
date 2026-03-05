import 'package:dartz/dartz.dart';

import '../../../../core/errors/app_error.dart';
import '../entities/sync_response.dart';

abstract class SyncRepository {
  Future<Either<AppError, SyncResponse>> syncDatabase({
    String? lastSyncedAt,
  });
}
