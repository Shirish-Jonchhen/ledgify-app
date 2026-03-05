import 'package:bloc/bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import '../../../../../core/errors/app_error.dart';
import '../../../domain/entities/params/verify_otp_params.dart';
import '../../../domain/entities/usecase/verify_otp_usecase.dart';

import '../../../data/model/otp_response/otp_response.dart';

part 'verify_otp_state.dart';
part 'verify_otp_cubit.freezed.dart';

@injectable
class VerifyOtpCubit extends Cubit<VerifyOtpState> {
  final VerifyOtpUseCase _useCase;

  VerifyOtpCubit(this._useCase) : super(const VerifyOtpState.initial());

  Future<void> VerifyOtp({
    required String verificationId,
    required String code,
  }) async {
    emit(const VerifyOtpState.loading());
    final response = await _useCase.call(
      VerifyOtpParams(verificationId: verificationId, code: code),
    );
    emit(
      response.fold(
        (l) => l.when(
          serverError: (message) => VerifyOtpState.error(message: message),
          noInternet: () => const VerifyOtpState.noInternet(),
        ),
        (r) {
          print('Login State emitted');
          return VerifyOtpState.success(message: r.message!, response: r.data!);
        },
      ),
    );
  }
}
