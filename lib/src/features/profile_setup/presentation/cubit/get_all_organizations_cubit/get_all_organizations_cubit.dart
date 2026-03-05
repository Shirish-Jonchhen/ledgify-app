import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:ledgify/src/core/errors/app_error.dart';
import 'package:ledgify/src/core/usecase/usecase.dart';
import 'package:ledgify/src/features/profile_setup/domain/entities/params/profile_setup_params.dart';
import 'package:ledgify/src/features/profile_setup/domain/entities/usecase/get_all_organizations_usecase.dart';
import 'package:ledgify/src/features/profile_setup/domain/entities/usecase/profile_setup_usecase.dart';

import '../../../../auth/data/model/auth_response/auth_response.dart';

part 'get_all_organizations_state.dart';

part 'get_all_organizations_cubit.freezed.dart';

@injectable
class GetAllOrganizationsCubit extends Cubit<GetAllOrganizationsState> {
  final GetAllOrganizationsUseCase _useCase;

  GetAllOrganizationsCubit(this._useCase)
    : super(const GetAllOrganizationsState.initial());

  Future<void> getAllOrganizations() async {
    emit(const GetAllOrganizationsState.loading());
    final response = await _useCase.call(NoParams());
    emit(
      response.fold(
        (l) => l.when(
          serverError: (message) =>
              GetAllOrganizationsState.error(message: message),
          noInternet: () => const GetAllOrganizationsState.error(
            message: "No Internet Connection",
          ),
        ),
        (r) {
          return GetAllOrganizationsState.success(
            message: r.message!,
            response: r.data!,
          );
        },
      ),
    );
  }
}
