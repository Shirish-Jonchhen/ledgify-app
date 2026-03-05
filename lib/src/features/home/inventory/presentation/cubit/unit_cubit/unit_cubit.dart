import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:ledgify/src/core/errors/app_error.dart';
import 'package:ledgify/src/core/usecase/usecase.dart';
import 'package:ledgify/src/features/home/inventory/domain/usecases/delete_unit_usecase.dart';
import 'package:ledgify/src/features/home/inventory/domain/usecases/get_units_usecase.dart';

import 'unit_state.dart';

@injectable
class UnitCubit extends Cubit<UnitState> {
  final GetUnitsUseCase _useCase;
  final DeleteUnitUseCase _deleteUnitUseCase;

  UnitCubit(this._useCase, this._deleteUnitUseCase)
      : super(const UnitState.initial());

  Future<void> loadUnits() async {
    emit(const UnitState.loading());
    final result = await _useCase(const NoParams());
    emit(
      result.fold(
        (error) => UnitState.failure(message: _mapError(error)),
        (units) => UnitState.success(units: units),
      ),
    );
  }

  Future<Either<AppError, Unit>> deleteUnit(String id) async {
    final result = await _deleteUnitUseCase(id);
    await result.fold(
      (error) async {},
      (_) async => loadUnits(),
    );
    return result;
  }

  String _mapError(AppError error) => error.when(
        serverError: (message) => message,
        noInternet: () => 'No internet connection',
      );
}
