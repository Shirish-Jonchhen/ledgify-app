
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:ledgify/src/core/errors/app_error.dart';
import 'package:ledgify/src/features/profile_setup/domain/entities/params/profile_setup_params.dart';
import 'package:ledgify/src/features/profile_setup/domain/entities/usecase/profile_setup_usecase.dart';

part 'profile_setup_state.dart';
part 'profile_setup_cubit.freezed.dart';

@injectable
class ProfileSetupCubit extends Cubit<ProfileSetupState> {
  final ProfileSetupUseCase _useCase;

  ProfileSetupCubit(this._useCase) : super(const ProfileSetupState.initial());

  Future<void> setUpProfile({
    required String name,
    required String companyName,
  }) async {
    emit(const ProfileSetupState.loading());
    final response = await _useCase.call(
      ProfileSetupParams(name: name, companyName: companyName),
    );
    emit(
      response.fold(
            (l) => l.when(
          serverError: (message) => ProfileSetupState.error(message: message),
          noInternet: () => const ProfileSetupState.error(message: "No Internet Connection"),
        ),
            (r) {
          return ProfileSetupState.success(
            message: r.message!,
            response: r.data!,
          );
        },
      ),
    );
  }
}
