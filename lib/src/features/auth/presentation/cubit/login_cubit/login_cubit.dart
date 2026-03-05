import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import '../../../../../core/errors/app_error.dart';
import '../../../data/model/auth_response/auth_response.dart';
import '../../../domain/entities/params/login_params.dart';
import '../../../domain/entities/usecase/login_usecase.dart';

import '../../../data/model/otp_response/otp_response.dart';

part 'login_state.dart';
part 'login_cubit.freezed.dart';

@injectable
class LoginCubit extends Cubit<LoginState> {
  final LoginUseCase _useCase;

  LoginCubit(this._useCase) : super(const LoginState.initial());

  Future<void> login({
    required String idToken,
    required String deviceInfo,
  }) async {
    emit(const LoginState.loading());
    final response = await _useCase.call(
      LoginParams(idToken: idToken, deviceInfo: deviceInfo),
    );
    emit(
      response.fold(
            (l) => l.when(
          serverError: (message) => LoginState.error(message: message),
          noInternet: () => const LoginState.noInternet(),
        ),
            (r) {
          print('Login State emitted');
          return LoginState.success(
            message: r.message!,
            response: r.data!,
          );
        },
      ),
    );
  }
}
