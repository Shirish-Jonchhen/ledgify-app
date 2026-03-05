import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ledgify/src/core/extensions/padding_extension.dart';
import 'package:ledgify/src/core/extensions/space_extension.dart';
import 'package:ledgify/src/core/extensions/text_style_extension.dart';
import 'package:ledgify/src/core/helper/storage_helper.dart';
import 'package:ledgify/src/core/routes/app_router.dart';
import 'package:ledgify/src/core/utils/utilities.dart';
import 'package:ledgify/src/features/profile_setup/presentation/cubit/get_all_organizations_cubit/get_all_organizations_cubit.dart';
import 'package:lottie/lottie.dart';

import '../../../../app/presentation/widgets/app_button.dart';
import '../../../../app/presentation/widgets/app_text_field.dart';
import '../../../../core/helper/assets_helper.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_styles.dart';
import '../../../auth/data/model/auth_response/auth_response.dart';

@RoutePage()
class SelectCompanyPage extends StatefulWidget {
  const SelectCompanyPage({super.key});

  @override
  State<SelectCompanyPage> createState() => _SelectCompanyPageState();
}

class _SelectCompanyPageState extends State<SelectCompanyPage> {
  List<Organization> organizations = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<GetAllOrganizationsCubit>().getAllOrganizations();
  }

  final TextEditingController _companySelectController =
      TextEditingController();

  Organization? _selectedCompany = null;

  // bool isError = false;
  // bool isLoading = false;

  Future<void> _selectCompany(BuildContext context) async {
    FocusScope.of(context).unfocus();
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final Organization? selected = await showDialog<Organization>(
      context: context,
      builder: (context) {
        return BlocBuilder<GetAllOrganizationsCubit, GetAllOrganizationsState>(
          builder: (context, state) {
            return AlertDialog(
              backgroundColor: isDark
                  ? AppColors.darkSurface
                  : AppColors.whiteColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              title: Text(
                'Select Company',
                style: AppStyles.text18PxSemiBold(context).copyWith(
                  color: isDark ? Colors.white : AppColors.textPrimary,
                ),
              ),
              content: SizedBox(
                width: double.maxFinite,
                child: state.maybeWhen(
                  loading: () => Lottie.asset(
                    AssetsHelper.defaultLoading,
                    height: 150,
                    width: 150,
                  ),
                  error: (message) => Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Oops! Something went wrong. We couldn’t load the companies this time. Please try again to fetch the company list.",
                        style: AppStyles.text12PxRegular(context).copyWith(
                          color: isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.negativeColor,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Spacer(),
                          SizedBox(
                            width: 100,
                            height: 40,
                            child: AppButton(
                              onPressed: () {
                                context
                                    .read<GetAllOrganizationsCubit>()
                                    .getAllOrganizations();
                              },
                              title: "Re-Try",
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  success: (message, response) => Column(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 4,
                    children: [
                      ...response.map((e) {
                        return Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: AppColors.borderLight),
                          ),
                          child: ListTile(
                            leading: SvgPicture.asset(
                              AssetsHelper.companyIcon,
                              height: 24,
                              width: 24,
                              colorFilter: isDark
                                  ? const ColorFilter.mode(
                                      Colors.white,
                                      BlendMode.srcIn,
                                    )
                                  : null,
                            ),
                            title: Text(
                              e.name,
                              style: AppStyles.text12PxSemiBold(context)
                                  .copyWith(
                                    color: isDark
                                        ? Colors.white
                                        : AppColors.textPrimary,
                                  ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            onTap: () => Navigator.pop(context, e),
                          ),
                        );
                      }).toList(),
                    ],
                  ),
                  orElse: () => const SizedBox(),
                ),
              ),
            );
          },
        );
      },
    );

    if (selected != null) {
      setState(() {
        _companySelectController.text = selected.name;
        _selectedCompany = selected;
        print(_selectedCompany?.id ?? "No Company Selected");
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              46.height,
              Text(
                "Perfect! now Select a Company/Organization to continue",
                style: AppStyles.text24PxSemiBold(context).copyWith(
                  color: isDark ? Colors.white : AppColors.textPrimary,
                ),
              ),
              8.height,

              Text(
                "Please select a company/organization to continue",
                style: AppStyles.text12PxRegular(context).copyWith(
                  color: isDark
                      ? AppColors.darkTextSecondary
                      : AppColors.textSecondary,
                ),
              ),
              8.height,
              AppTextField(
                focusNode: null,
                enableInteractiveSelection: false,
                isFocused: false,
                enabled: false,
                maxLines: 1,
                hintText: "Select a Company/Organization",
                controller: _companySelectController,
                keyboardType: TextInputType.phone,
                onChanged: (value) {
                  print("$value");
                },
                suffixIconData: Icons.keyboard_arrow_down_rounded,
                onTap: () => _selectCompany(context),
                iconData: Padding(
                  padding: 0.padSymmetric(horizontal: 16, vertical: 14),
                  child: SvgPicture.asset(
                    AssetsHelper.companyIcon,
                    height: 24,
                    width: 24,
                    colorFilter: isDark
                        ? const ColorFilter.mode(Colors.white, BlendMode.srcIn)
                        : null,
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
          height: 80,
          child: Column(
            children: [
              AppButton(
                onPressed: () async {
                  if (_selectedCompany == null) {
                    Utilities.showSnackBar(
                      message: 'Please Select a Company',
                      context: context,
                      isError: true,
                    );
                  } else {
                    await StorageHelper.saveCompanyId(
                      companyId: _selectedCompany!.id,
                    );
                    if (!mounted) {
                      return;
                    } else {
                      context.router.replace(BottomNavbarRoute());
                    }
                  }
                },
                title: "Continue",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
