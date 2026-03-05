import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:ledgify/src/core/errors/app_error.dart';
import 'package:ledgify/src/core/usecase/usecase.dart';
import 'package:ledgify/src/features/home/parties/domain/usecases/add_party_usecase.dart';
import 'package:ledgify/src/features/home/parties/domain/usecases/delete_party_usecase.dart';
import 'package:ledgify/src/features/home/parties/domain/usecases/get_parties_usecase.dart';
import 'package:ledgify/src/features/home/parties/domain/entities/party_entity.dart';

import 'party_state.dart';

@injectable
class PartyCubit extends Cubit<PartyState> {
  final GetPartiesUseCase _useCase;
  final DeletePartyUseCase _deletePartyUseCase;
  final AddPartyUseCase _addPartyUseCase;

  PartyCubit(this._useCase, this._deletePartyUseCase, this._addPartyUseCase)
    : super(const PartyState.initial());

  Future<void> loadParties() async {
    emit(const PartyState.loading());
    final result = await _useCase(const NoParams());
    emit(
      result.fold(
        (error) => PartyState.failure(message: _mapError(error)),
        (parties) => PartyState.success(parties: parties),
      ),
    );
  }

  Future<Either<AppError, Unit>> deleteParty(String id) async {
    final result = await _deletePartyUseCase(id);
    await result.fold((error) async {}, (_) async => loadParties());
    return result;
  }

  Future<Either<AppError, PartyEntity>> addParty(PartyEntity party) async {
    final result = await _addPartyUseCase(party);
    await result.fold((error) async {}, (_) async => loadParties());
    return result;
  }

  String _mapError(AppError error) => error.when(
    serverError: (message) => message,
    noInternet: () => 'No internet connection',
  );
}
