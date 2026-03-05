import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:ledgify/src/app/presentation/widgets/app_gradient_dots_indicator.dart';
import 'package:ledgify/src/core/extensions/padding_extension.dart';
import 'package:ledgify/src/core/extensions/space_extension.dart';
import 'package:ledgify/src/core/extensions/text_style_extension.dart';

import '../../../../app/presentation/widgets/app_button.dart';
import '../../../../core/helper/assets_helper.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_styles.dart';

@RoutePage()
class OnBoardingScreenPage extends StatefulWidget {
  const OnBoardingScreenPage({super.key});

  @override
  State<OnBoardingScreenPage> createState() => _OnBoardingScreenPageState();
}

class _OnBoardingScreenPageState extends State<OnBoardingScreenPage> {
  int currentIndex = 0;

  List<String> pageImages = [
    AssetsHelper.onBoardingOne,
    AssetsHelper.onBoardingTwo,
    AssetsHelper.onBoardingThree,
  ];

  List<Map<String, String>> pageContents = [
    {
      "title": "All Your Business in One App",
      "description":
          "Track sales, purchases, expenses, and payments — all from one place. Simplify your daily business operations with real-time insights and easy navigation.",
    },
    {
      "title": "Smarter Way to Handle Transactions",
      "description":
          "Record every sale, purchase, or expense in seconds. Get instant cash flow summaries and powerful analytics to make better decisions.",
    },
    {
      "title": "Your Business, Anytime, Anywhere",
      "description":
          "Access your data securely across devices. Sync offline records, manage sub-users, and stay on top of your organization — wherever you are.",
    },
  ];

  final PageController _pageController = PageController();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return Scaffold(
      body: Padding(
        padding: 20.padAll,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 540, // Set your desired height
              child: PageView.builder(
                controller: _pageController,
                physics: NeverScrollableScrollPhysics(),
                itemCount: 3,
                itemBuilder: (context, index) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Image.asset(
                          pageImages[index],
                          // Replace with your image path
                          height: 390,
                          width: 390,
                          fit: BoxFit.cover, // Optional, controls scaling
                        ),
                      ),
                      Text(
                        pageContents[index]['title'] ?? '',
                        style: AppStyles.text24PxSemiBold(context).copyWith(
                          color: isDark ? Colors.white : AppColors.textPrimary,
                        ),
                      ),
                      8.height,
                      Text(
                        pageContents[index]['description'] ?? '',
                        style: AppStyles.text12PxRegular(context).copyWith(
                          color: isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.textSecondary,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),

            15.height,

            AppGradientDotsIndicator(
              dotsCount: 3,
              currentIndex: currentIndex,
              activeGradient: AppColors.primaryGradient,
              activeBorderRadius: BorderRadius.circular(5),
              activeDotSize: const Size(32, 6),
              dotSize: const Size(16, 6),
              duration: Duration(milliseconds: 200),
              curve: Curves.easeInToLinear,
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: 20.padAll,

        child: AppButton(
          title: currentIndex < 2 ? "Next" : "Get Started",
          onPressed: currentIndex < 2
              ? () {
                  setState(() {
                    if (currentIndex < 2) {
                      currentIndex++;
                    } else {
                      currentIndex = 0;
                    }
                  });

                  _pageController.animateToPage(
                    currentIndex,
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                }
              : () {
                  // StorageHelper.setInitiallyLoggedIn(true);
                  context.router.replace(LoginRoute());
                },
        ),
      ),
    );
  }
}
