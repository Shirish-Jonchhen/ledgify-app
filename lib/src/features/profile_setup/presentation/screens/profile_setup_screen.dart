import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ledgify/src/app/presentation/widgets/app_gradient_linear_progress_indicator.dart';
import 'package:ledgify/src/app/presentation/widgets/app_hollow_button.dart';
import 'package:ledgify/src/app/presentation/widgets/app_button.dart';
import 'package:ledgify/src/app/presentation/widgets/app_text_field.dart';
import 'package:ledgify/src/core/extensions/padding_extension.dart';
import 'package:ledgify/src/core/extensions/space_extension.dart';
import 'package:ledgify/src/core/extensions/text_style_extension.dart';
import 'package:ledgify/src/core/helper/assets_helper.dart';
import 'package:ledgify/src/core/helper/database_helper.dart';
import 'package:ledgify/src/core/helper/storage_helper.dart';
import 'package:ledgify/src/core/routes/app_router.dart';
import 'package:ledgify/src/core/utils/utilities.dart';
import 'package:ledgify/src/features/auth/data/model/auth_response/auth_response.dart';
import 'package:ledgify/src/features/profile_setup/presentation/cubit/profile_setup_cubit/profile_setup_cubit.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_styles.dart';

@RoutePage()
class ProfileSetupPage extends StatefulWidget {
  const ProfileSetupPage({super.key});

  @override
  State<ProfileSetupPage> createState() => _ProfileSetupPageState();
}

class _ProfileSetupPageState extends State<ProfileSetupPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  void _goNext() {
    FocusScope.of(context).unfocus(); // Hide keyboard if open

    if (_currentPage == 0) {
      // Validate Name Field
      if (_nameController.text.trim().isEmpty) {
        Utilities.showSnackBar(
          message: "Name is Required",
          context: context,
          isError: true,
        );
        return; // Stop navigation
      }

      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else if (_currentPage == 1) {
      // Validate Company Name Field
      if (_companyController.text.trim().isEmpty) {
        Utilities.showSnackBar(
          message: "Company Name is Required",
          context: context,
          isError: true,
        );

        return;
      }

      // Submit setup profile
      context.read<ProfileSetupCubit>().setUpProfile(
        name: _nameController.text.trim(),
        companyName: _companyController.text.trim(),
      );
      print("✅ Profile setup completed");
    }
  }

  void _goBack() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  //full name
  final FocusNode _focusNodeName = FocusNode();
  bool _isNameFocused = false;
  final TextEditingController _nameController = TextEditingController();

  //company name
  final FocusNode _focusNodeCompany = FocusNode();
  bool _isCompanyFocused = false;
  final TextEditingController _companyController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _focusNodeName.addListener(() {
      setState(() {
        _isNameFocused = _focusNodeName.hasFocus;
      });
    });

    _focusNodeCompany.addListener(() {
      setState(() {
        _isCompanyFocused = _focusNodeCompany.hasFocus;
      });
    });
  }

  @override
  void dispose() {
    _focusNodeName.dispose();
    _nameController.dispose();
    _focusNodeCompany.dispose();
    _companyController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileSetupCubit, ProfileSetupState>(
      listener: (context, state) {
        state.when(
          initial: () {},
          loading: () {
            LoaderHelper.show(context);
          },
          error: (message) {
            // print(context.router.is);
            LoaderHelper.hide();
            context.router.replace(LoginRoute());
            print("Something went Wrong");
          },
          success: (message, response) async {
            LoaderHelper.hide();

            List<Map<String, dynamic>> users = await DatabaseHelper.getAll(
              'users',
            );
            List<Map<String, dynamic>> orgs = await DatabaseHelper.getAll(
              'organizations',
            );

            String userId = users.first['id'];
            String orgId = orgs.first['id'];

            await StorageHelper.saveUserId(userId: userId);
            await StorageHelper.saveCompanyId(companyId: orgId);

            context.router.replaceAll([const BottomNavbarRoute()]);
          },
        );
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              20.height,
              Padding(
                padding: 16.padHor,
                child: AppGradientLinearProgressIndicator(
                  value: (_currentPage + 1) / 2,
                  gradient: AppColors.primaryGradient,
                  backgroundColor: AppColors.borderLight,
                  animationDuration: Duration(milliseconds: 300),
                ),
              ),
              18.height,
              Expanded(
                child: PageView(
                  physics: NeverScrollableScrollPhysics(), // allow swipe
                  controller: _pageController,
                  onPageChanged: (index) {
                    setState(() {
                      _currentPage = index;
                    });
                  },
                  children: [_namePage(), _companyPage()],
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: Padding(
          padding: 20.padAll,
          child: SizedBox(
            height: 60,
            child: Row(
              children: [
                Expanded(
                  child: AppHollowButton(
                    onPressed: _goBack,
                    title: "Back",
                    isDisabled: _currentPage == 0,

                    borderColor: AppColors.textPrimary,
                  ),
                ),
                20.width,
                Expanded(
                  child: AppButton(
                    onPressed: _goNext,
                    title: _currentPage == 0 ? "Next" : "Continue",
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _namePage() {
    return Padding(
      padding: 20.padHor,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Welcome to Ledgify!\nLet’s setup your profile',
            style: AppStyles.text24PxSemiBold(context).textColor,
          ),
          8.height,
          Text(
            "Please enter your full name to continue",
            style: AppStyles.text12PxRegular(context).secondaryTextColor,
          ),
          8.height,
          AppTextField(
            focusNode: _focusNodeName,
            isFocused: _isNameFocused,
            hintText: "Eg. John Doe",
            controller: _nameController,
            keyboardType: TextInputType.text,
            maxLines: 1,
            onChanged: (value) {
              print("Name: $value");
            },
            iconData: Padding(
              padding: 0.padSymmetric(horizontal: 16, vertical: 14),
              child: SvgPicture.asset(
                AssetsHelper.personIc,
                height: 24,
                width: 24,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _companyPage() {
    return Padding(
      padding: 20.padHor,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Nice, now let’s setup \nYour Company profile',
            style: AppStyles.text24PxSemiBold(context).textColor,
          ),
          8.height,
          Text(
            "Please Enter your company/organization name to continue",
            style: AppStyles.text12PxRegular(context).secondaryTextColor,
          ),
          8.height,
          AppTextField(
            focusNode: _focusNodeCompany,
            isFocused: _isCompanyFocused,
            hintText: "Eg. Default Company",
            controller: _companyController,
            keyboardType: TextInputType.text,
            maxLines: 1,
            onChanged: (value) {
              print("Company: $value");
            },
            iconData: Padding(
              padding: 0.padSymmetric(horizontal: 16, vertical: 14),
              child: SvgPicture.asset(
                AssetsHelper.companyIcon,
                height: 24,
                width: 24,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
