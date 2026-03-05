import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/errors/app_error.dart';
import '../../../../../core/usecase/usecase.dart';
import '../entities/party_entity.dart';
import '../repositories/party_repository.dart';

@lazySingleton
class UpdatePartyUseCase extends UseCase<PartyEntity, PartyEntity> {
  final PartyRepository _repository;

  UpdatePartyUseCase(this._repository);

  @override
  Future<Either<AppError, PartyEntity>> call(PartyEntity params) async {
    return _repository.updateParty(params);
  }
}
