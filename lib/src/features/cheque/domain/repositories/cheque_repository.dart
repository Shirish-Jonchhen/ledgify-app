import 'package:dartz/dartz.dart';
import '../../../../core/errors/app_error.dart';
import '../entities/cheque_entity.dart';

abstract class ChequeRepository {
  Future<Either<AppError, List<ChequeEntity>>> getAllCheques();

  Future<Either<AppError, void>> processCheque(
    String chequeId, {
    required String action,
    String? destinationBankId,
  });
}
