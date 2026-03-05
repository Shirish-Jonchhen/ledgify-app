import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:ledgify/src/core/errors/app_error.dart';
import 'package:ledgify/src/features/home/parties/domain/entities/party_entity.dart';
import 'package:ledgify/src/features/home/parties/domain/usecases/add_party_usecase.dart';
import 'package:ledgify/src/features/home/parties/domain/usecases/update_party_usecase.dart';


import 'add_party_state.dart';

@injectable
class AddPartyCubit extends Cubit<AddPartyState> {
  final AddPartyUseCase _useCase;
  final UpdatePartyUseCase _updateUseCase;

  AddPartyCubit(this._useCase, this._updateUseCase)
      : super(const AddPartyState.initial());

  Future<void> addParty(PartyEntity party) async {
    print("result of party add");

    emit(const AddPartyState.loading());
    final result = await _useCase(party);
    print(result);
    emit(
      result.fold(
        (error) => AddPartyState.failure(message: _mapError(error)),
        (_) => const AddPartyState.success(),
      ),
    );
  }

  Future<void> updateParty(PartyEntity party) async {
    emit(const AddPartyState.loading());
    final result = await _updateUseCase(party);
    emit(
      result.fold(
        (error) => AddPartyState.failure(message: _mapError(error)),
        (_) => const AddPartyState.success(),
      ),
    );
  }

  String _mapError(AppError error) => error.when(
        serverError: (message) => message,
        noInternet: () => 'No internet connection',
      );
}
