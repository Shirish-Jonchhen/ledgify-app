import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/app_error.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/cheque_entity.dart';
import '../repositories/cheque_repository.dart';

@lazySingleton
class GetChequesUseCase extends UseCase<List<ChequeEntity>, NoParams> {
  final ChequeRepository _repository;

  GetChequesUseCase(this._repository);

  @override
  Future<Either<AppError, List<ChequeEntity>>> call(NoParams params) {
    return _repository.getAllCheques();
  }
}
