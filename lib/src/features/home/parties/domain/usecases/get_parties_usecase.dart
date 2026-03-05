import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/errors/app_error.dart';
import '../../../../../core/usecase/usecase.dart';
import '../entities/party_entity.dart';
import '../repositories/party_repository.dart';

@lazySingleton
class GetPartiesUseCase extends UseCase<List<PartyEntity>, NoParams> {
  final PartyRepository _repository;

  GetPartiesUseCase(this._repository);

  @override
  Future<Either<AppError, List<PartyEntity>>> call(NoParams params) async {
    return _repository.fetchParties();
  }
}
