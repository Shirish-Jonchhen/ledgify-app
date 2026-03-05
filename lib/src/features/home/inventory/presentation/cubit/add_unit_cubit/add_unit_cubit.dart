import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:ledgify/src/core/errors/app_error.dart';
import 'package:ledgify/src/features/home/inventory/domain/entities/unit_entity.dart';
import 'package:ledgify/src/features/home/inventory/domain/usecases/add_unit_usecase.dart';

import 'add_unit_state.dart';

@injectable
class AddUnitCubit extends Cubit<AddUnitState> {
  final AddUnitUseCase _useCase;

  AddUnitCubit(this._useCase) : super(const AddUnitState.initial());

  Future<void> addUnit(UnitEntity unit) async {
    emit(const AddUnitState.loading());
    final result = await _useCase(unit);
    emit(
      result.fold(
        (error) => AddUnitState.failure(message: _mapError(error)),
        (_) => const AddUnitState.success(),
      ),
    );
  }

  String _mapError(AppError error) => error.when(
        serverError: (message) => message,
        noInternet: () => 'No internet connection',
      );
}
