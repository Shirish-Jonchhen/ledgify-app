import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/errors/app_error.dart';
import '../../../../../core/usecase/usecase.dart';
import '../repositories/party_repository.dart';

@lazySingleton
class DeletePartyUseCase extends UseCase<Unit, String> {
  final PartyRepository _repository;

  DeletePartyUseCase(this._repository);

  @override
  Future<Either<AppError, Unit>> call(String params) async {
    return _repository.deleteParty(params);
  }
}
