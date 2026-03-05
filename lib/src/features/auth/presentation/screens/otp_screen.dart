import 'dart:async';

import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ledgify/src/app/presentation/widgets/app_gradient_otp_field.dart';
import 'package:ledgify/src/core/extensions/padding_extension.dart';
import 'package:ledgify/src/core/extensions/space_extension.dart';

import 'package:ledgify/src/core/routes/app_router.dart';
import 'package:ledgify/src/features/auth/presentation/cubit/login_cubit/login_cubit.dart';
import 'package:ledgify/src/features/auth/presentation/cubit/verify_otp_cubit/verify_otp_cubit.dart';

import '../../../../app/presentation/widgets/app_button.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_styles.dart';
import '../../../../core/utils/utilities.dart';
import '../../data/model/otp_response/otp_response.dart';
import '../cubit/send_resend_otp_cubit/send_resend_otp_cubit.dart';

@RoutePage()
class OtpPage extends StatefulWidget {
  const OtpPage({
    super.key,
    required this.otpResponse,
    required this.phoneNumber,
  });

  final OtpResponse otpResponse;
  final String phoneNumber;

  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  Timer? _timer;
  int _start = 45; // initial countdown seconds
  bool _canResend = false;

  String _otp = "";

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    setState(() {
      _canResend = false;
      _start = 38; // reset countdown if needed
    });

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_start == 0) {
        setState(() {
          _canResend = true;
        });
        timer.cancel();
      } else {
        setState(() {
          _start--;
        });
      }
    });
  }

  void _resendOtp() {
    if (!_canResend) return;

    // Call your Cubit/Bloc to resend OTP
    context.read<SendResendOtpCubit>().sendOrResendOtp(
      phoneNumber: widget.phoneNumber,
      resendToken: widget.otpResponse.resendToken,
      resend: true,
    );

    // Restart the timer
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return BlocListener<SendResendOtpCubit, SendResendOtpState>(
      listener: (context, state) {
        state.when(
          error: (message) {
            LoaderHelper.hide();
            Utilities.showSnackBar(
              message: message,
              context: context,
              isError: true,
            );
          },
          noInternet: () {
            LoaderHelper.hide();
            Utilities.showSnackBar(
              message: "No Internet Connection",
              context: context,
              isError: true,
            );
          },
          loading: () {
            LoaderHelper.show(context);
          },
          resent: (message, response) {
            // context.router.maybePop();
            Utilities.showSnackBar(
              message: message,
              context: context,
              isError: false,
            );
            _startTimer();
          },
          initial: () {},
          success: (String message, OtpResponse response) {},
        );
      },
      child: BlocListener<VerifyOtpCubit, VerifyOtpState>(
        listener: (BuildContext context, VerifyOtpState state) {
          state.when(
            error: (message) {
              context.router.pop();
              Utilities.showSnackBar(
                message: message,
                context: context,
                isError: true,
              );
            },
            noInternet: () {
              LoaderHelper.hide();
              Utilities.showSnackBar(
                message: "No Internet Connection",
                context: context,
                isError: true,
              );
            },
            loading: () {
              LoaderHelper.show(context);
            },
            initial: () {},
            success: (String message, supabase.AuthResponse response) async {
              LoaderHelper.hide();
              final deviceId = await Utilities.getDeviceId();
              context.read<LoginCubit>().login(
                idToken: response.session?.accessToken ?? "NO TOKEN",
                deviceInfo: deviceId,
              );
              print(
                "ID Token: ${response.session?.accessToken ?? "No ID token found"}",
              );
            },
          );
        },
        child: BlocListener<LoginCubit, LoginState>(
          listener: (BuildContext context, LoginState state) {
            state.when(
              initial: () {},
              loading: () {
                LoaderHelper.show(context);
              },
              error: (message) {
                LoaderHelper.hide();
                Utilities.showSnackBar(
                  message: message,
                  context: context,
                  isError: true,
                );
              },
              noInternet: () {
                LoaderHelper.hide();
                Utilities.showSnackBar(
                  message: "No Internet Connection",
                  context: context,
                  isError: true,
                );
              },
              success: (message, response) async {
                LoaderHelper.hide();

                print("Token: ${response.token}");
                Utilities.showSnackBar(
                  message: message,
                  context: context,
                  isError: false,
                );
                context.router.push(
                  DownloadingProfileRoute(authResponse: response),
                );
              },
            );
          },
          child: Scaffold(
            backgroundColor: theme.scaffoldBackgroundColor,
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    46.height,
                    Text(
                      "Cool, Time to verify OTP",
                      style: AppStyles.text24PxSemiBold(context).copyWith(
                        color: isDark ? Colors.white : AppColors.textPrimary,
                      ),
                    ),
                    8.height,
                    Text(
                      "Please Enter the verification code sent to ${widget.phoneNumber}",
                      style: AppStyles.text12PxRegular(context).copyWith(
                        color: isDark
                            ? AppColors.darkTextSecondary
                            : AppColors.textSecondary,
                      ),
                    ),
                    8.height,
                    AppGradientOtpField(
                      activeGradient: AppColors.primaryGradient,
                      numberOfFields: 6,
                      borderWidth: 1.5,
                      fieldHeight: 60.h,
                      fieldWidth: 45.w,
                      onCompleted: (value) => _otp = value.trim(),
                      onChanged: (value) => _otp = value.trim(),
                    ),
                    8.height,
                    _canResend
                        ? GestureDetector(
                            onTap: _resendOtp,
                            child: Text(
                              "Resend OTP",
                              style: AppStyles.text12PxSemiBold(
                                context,
                              ).copyWith(color: AppColors.successColor),
                            ),
                          )
                        : Text(
                            "Resend OTP In ${_start}s",
                            style: AppStyles.text12PxRegular(context).copyWith(
                              color: isDark
                                  ? AppColors.darkTextSecondary
                                  : AppColors.textSecondary,
                            ),
                          ),
                  ],
                ),
              ),
            ),
            bottomNavigationBar: Padding(
              padding: 20.padAll,
              child: SizedBox(
                height: 100,
                child: Column(
                  children: [
                    RichText(
                      text: TextSpan(
                        style: AppStyles.text12PxRegular(context).copyWith(
                          color: isDark ? Colors.white : AppColors.textPrimary,
                        ),
                        children: [
                          TextSpan(
                            text: 'By continuing, you agree to our ',
                            style: AppStyles.text12PxMedium(context).copyWith(
                              color: isDark
                                  ? Colors.white
                                  : AppColors.textPrimary,
                            ),
                          ),
                          TextSpan(
                            text: 'Terms of Service ',
                            style: AppStyles.text12PxRegular(
                              context,
                            ).copyWith(color: AppColors.primaryColor),
                          ),
                          TextSpan(
                            text: '& ',
                            style: AppStyles.text12PxRegular(context).copyWith(
                              color: isDark
                                  ? Colors.white
                                  : AppColors.textPrimary,
                            ),
                          ),
                          TextSpan(
                            text: 'Privacy Policy',
                            style: AppStyles.text12PxRegular(
                              context,
                            ).copyWith(color: AppColors.primaryColor),
                          ),
                        ],
                      ),
                    ),
                    8.height,
                    AppButton(onPressed: _verifyOtp, title: "Verify Otp"),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _verifyOtp() {
    if (_otp.length != 6) {
      Utilities.showSnackBar(
        message: "Otp should be 6 digits",
        context: context,
        isError: true,
      );
      return;
    }

    context.read<VerifyOtpCubit>().VerifyOtp(
      verificationId: widget.otpResponse.verificationId,
      code: _otp,
    );
  }
}
