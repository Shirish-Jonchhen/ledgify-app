import 'package:dartz/dartz.dart';
import '../../../../core/errors/app_error.dart';
import '../../../../core/usecase/usecase.dart';
import '../../../../core/helper/storage_helper.dart';
import '../entities/sync_response.dart';
import '../repositories/sync_repository.dart';

class PerformSyncUseCase extends UseCase<SyncResponse, NoParams> {
  final SyncRepository _repository;

  PerformSyncUseCase(this._repository);

  @override
  Future<Either<AppError, SyncResponse>> call(NoParams params) async {
    return _repository.syncDatabase(
      lastSyncedAt: await StorageHelper.getLastSyncTimestamp,
    );
  }
}
