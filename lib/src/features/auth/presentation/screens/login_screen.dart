import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ledgify/src/app/presentation/widgets/app_text_field.dart';
import 'package:ledgify/src/core/extensions/padding_extension.dart';
import 'package:ledgify/src/core/extensions/space_extension.dart';

import 'package:ledgify/src/core/routes/app_router.dart';
import 'package:ledgify/src/core/theme/app_styles.dart';
import 'package:ledgify/src/core/utils/utilities.dart';
import 'package:ledgify/src/features/auth/presentation/cubit/send_resend_otp_cubit/send_resend_otp_cubit.dart';

import '../../../../app/presentation/widgets/app_button.dart';
import '../../../../core/theme/app_colors.dart';

@RoutePage()
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String _selectedCode = '+977';
  final List<String> _countryCodes = ['+977'];
  final FocusNode _focusNodePhone = FocusNode();
  bool _isPhoneFocused = false;
  final TextEditingController _phoneController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _focusNodePhone.addListener(() {
      setState(() {
        _isPhoneFocused = _focusNodePhone.hasFocus;
      });
    });
  }

  @override
  void dispose() {
    _focusNodePhone.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return BlocListener<SendResendOtpCubit, SendResendOtpState>(
      listener: (context, state) {
        state.when(
          resent: (message, response) {},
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
          success: (message, response) {
            LoaderHelper.hide();
            context.router.push(
              OtpRoute(
                otpResponse: response,
                phoneNumber: "$_selectedCode${_phoneController.text.trim()}",
              ),
            );
            Utilities.showSnackBar(
              message: message,
              context: context,
              isError: false,
            );
          },
          initial: () {},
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
                  "Let’s Get Started with your Phone Number",
                  style: AppStyles.text24PxSemiBold(context).copyWith(
                    color: isDark ? Colors.white : AppColors.textPrimary,
                  ),
                ),
                8.height,
                Text(
                  "Please Enter your phone number to continue",
                  style: AppStyles.text12PxRegular(context).copyWith(
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.textSecondary,
                  ),
                ),
                8.height,
                AppTextField(
                  focusNode: _focusNodePhone,
                  isFocused: _isPhoneFocused,
                  hintText: "98xxxxxxxx",
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  onChanged: (value) {
                    print("$_selectedCode$value");
                  },
                  iconData: Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        dropdownColor: isDark
                            ? AppColors.darkSurface
                            : Colors.white,
                        value: _countryCodes.contains(_selectedCode)
                            ? _selectedCode
                            : _countryCodes.first,
                        icon: Icon(
                          Icons.keyboard_arrow_down_rounded,
                          size: 16,
                          color: isDark ? Colors.white : AppColors.textPrimary,
                        ),
                        items: _countryCodes
                            .map(
                              (code) => DropdownMenuItem<String>(
                                value: code,
                                child: Text(
                                  code,
                                  style: AppStyles.text14PxSemiBold(context)
                                      .copyWith(
                                        color: isDark
                                            ? Colors.white
                                            : AppColors.textPrimary,
                                      ),
                                ),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          if (value == null) return;
                          setState(() {
                            _selectedCode = value;
                          });
                        },
                      ),
                    ),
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
                          color: isDark ? Colors.white : AppColors.textPrimary,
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
                          color: isDark ? Colors.white : AppColors.textPrimary,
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
                AppButton(onPressed: _onLogin, title: "Login"),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _onLogin() {
    _focusNodePhone.unfocus();
    if (_phoneController.text.trim().length != 10) {
      Utilities.showSnackBar(
        message: "Invalid  Phone Number",
        context: context,
        isError: true,
      );

      return;
    }

    String phoneNumber = '$_selectedCode${_phoneController.text.trim()}';
    context.read<SendResendOtpCubit>().sendOrResendOtp(
      phoneNumber: phoneNumber,
    );
  }
}
