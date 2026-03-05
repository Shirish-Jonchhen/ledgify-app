import 'package:dartz/dartz.dart';

import '../../../../../core/errors/app_error.dart';
import '../entities/party_entity.dart';

abstract class PartyRepository {
  Future<Either<AppError, List<PartyEntity>>> fetchParties();
  Future<Either<AppError, PartyEntity>> addParty(PartyEntity party);
  Future<Either<AppError, PartyEntity>> updateParty(PartyEntity party);
  Future<Either<AppError, Unit>> deleteParty(String id);
}
