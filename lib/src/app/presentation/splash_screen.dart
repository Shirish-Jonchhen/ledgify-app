import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:ledgify/src/core/helper/assets_helper.dart';
import 'package:ledgify/src/core/helper/storage_helper.dart';
import 'package:ledgify/src/core/routes/app_router.dart';
import 'package:ledgify/src/core/utils/session_manager.dart';

import '../../core/theme/app_colors.dart';

@RoutePage()
class SplashScreenPage extends StatefulWidget {
  const SplashScreenPage({super.key});

  @override
  State<SplashScreenPage> createState() => _SplashScreenPageState();
}

class _SplashScreenPageState extends State<SplashScreenPage> {
  double _opacity = 0.0;
  double _scale = 0.8;

  @override
  void initState() {
    super.initState();
    _animateLogo();
    _runStartupLogic();
  }

  void _animateLogo() async {
    await Future.delayed(const Duration(milliseconds: 200));
    if (mounted) {
      setState(() {
        _opacity = 1.0;
        _scale = 1.0;
      });
    }
  }

  void _runStartupLogic() async {
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;

    try {
      final isLoggedIn = await SessionManager.isLoggedIn();
      if (!mounted) return;
      if (!isLoggedIn) {
        context.router.replace(const OnBoardingScreenRoute());
        return;
      }

      final isNewUser = await SessionManager.isNewUser();
      if (!mounted) return;
      if (isNewUser) {
        context.router.replace(const ProfileSetupRoute());
        return;
      }

      final selectedCompanyId = await StorageHelper.getCompanyId;
      if (!mounted) return;
      if (selectedCompanyId == null || selectedCompanyId.isEmpty) {
        context.router.push(const SelectCompanyRoute());
      } else {
        context.router.replace(const BottomNavbarRoute());
      }
    } catch (error) {
      if (!mounted) return;
      debugPrint('Splash startup error: $error');
      context.router.replace(const OnBoardingScreenRoute());
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : Colors.white,
      body: Center(
        child: AnimatedScale(
          scale: _scale,
          duration: const Duration(milliseconds: 800),
          curve: Curves.elasticOut,
          child: AnimatedOpacity(
            opacity: _opacity,
            duration: const Duration(milliseconds: 1000),
            child: Image.asset(AssetsHelper.appLogo, height: 200, width: 200),
          ),
        ),
      ),
    );
  }
}
