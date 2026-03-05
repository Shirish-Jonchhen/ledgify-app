import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import '../../../../../core/errors/app_error.dart';
import '../../../domain/entities/params/send_resend_otp_params.dart';
import '../../../domain/entities/usecase/send_resend_otp_usecase.dart';

import '../../../data/model/otp_response/otp_response.dart';

part 'send_resend_otp_state.dart';

part 'send_resend_otp_cubit.freezed.dart';

@injectable
class SendResendOtpCubit extends Cubit<SendResendOtpState> {
  final SendOrResendOtpUseCase _useCase;

  SendResendOtpCubit(this._useCase) : super(const SendResendOtpState.initial());

  Future<void> sendOrResendOtp({
    required String phoneNumber,
    int? resendToken,
    bool resend = false
  }) async {
    emit(const SendResendOtpState.loading());
    final response = await _useCase.call(
      SendOrResendOtpParams(phoneNumber: phoneNumber, resendToken: resendToken),
    );
    emit(
      response.fold(
        (l) => l.when(
          serverError: (message) => SendResendOtpState.error(message: message),
          noInternet: () => const SendResendOtpState.noInternet(),
        ),
        (r) {
          print('Login State emitted');
          if(resend){
            return SendResendOtpState.resent(
              message: r.message!,
              response: r.data!,
            );
          }else {
            return SendResendOtpState.success(
              message: r.message!,
              response: r.data!,
            );
          }
        },
      ),
    );
  }
}
