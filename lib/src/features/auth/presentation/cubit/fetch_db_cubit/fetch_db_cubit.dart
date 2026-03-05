import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:ledgify/src/core/errors/app_error.dart';
import 'package:ledgify/src/core/usecase/usecase.dart';
import 'package:ledgify/src/features/auth/domain/entities/params/fetch_db_params.dart';
import 'package:ledgify/src/features/auth/domain/entities/usecase/fetch_db_usecase.dart';

part 'fetch_db_state.dart';

part 'fetch_db_cubit.freezed.dart';

@injectable
class FetchDbCubit extends Cubit<FetchDbState> {
  final FetchDbUseCase _useCase;

  FetchDbCubit(this._useCase) : super(const FetchDbState.initial());

  Future<void> fetchDb() async {
    emit(const FetchDbState.loading());
    final response = await _useCase.call(
      FetchDbParams(
        onProgress: (progress) {
          emit(FetchDbState.loading(progress: progress));
        },
      ),
    );
    emit(
      response.fold(
        (l) => l.when(
          serverError: (message) => FetchDbState.error(message: message),
          noInternet: () => const FetchDbState.noInternet(),
        ),
        (r) {
          print('Login State emitted');
          return FetchDbState.success(message: r.message!, response: r.data!);
        },
      ),
    );
  }
}
