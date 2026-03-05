import 'package:ledgify/src/core/utils/snackbar_utils.dart';
import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ledgify/src/core/extensions/padding_extension.dart';
import 'package:ledgify/src/core/extensions/space_extension.dart';

import 'package:ledgify/src/core/helper/assets_helper.dart';
import 'package:ledgify/src/core/helper/database_helper.dart';
import 'package:ledgify/src/core/helper/storage_helper.dart';
import 'package:ledgify/src/core/routes/app_router.dart';
import 'package:ledgify/src/core/theme/app_styles.dart';
import 'package:ledgify/src/core/utils/session_manager.dart';
import 'package:ledgify/src/features/auth/data/model/auth_response/auth_response.dart';
import 'package:ledgify/src/features/auth/presentation/cubit/fetch_db_cubit/fetch_db_cubit.dart';
import 'package:lottie/lottie.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart' as p;

import '../../../../core/theme/app_colors.dart';

@RoutePage()
class DownloadingProfilePage extends StatefulWidget {
  const DownloadingProfilePage({super.key, required this.authResponse});

  final AuthResponse authResponse;

  @override
  State<DownloadingProfilePage> createState() => _DownloadingProfilePageState();
}

class _DownloadingProfilePageState extends State<DownloadingProfilePage> {
  double _currentProgress = 0;

  @override
  void initState() {
    super.initState();
    context.read<FetchDbCubit>().fetchDb();
  }

  void _handleDownloadError(String message) {
    if (!mounted) return;
    SnackBarUtils.success(context, message);
    context.router.replaceAll([const LoginRoute()]);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return BlocListener<FetchDbCubit, FetchDbState>(
      listener: (context, state) {
        state.when(
          initial: () {},
          loading: (progress) {
            print(progress);
            setState(() {
              _currentProgress = progress;
            });
          },
          noInternet: () {
            _handleDownloadError(
              'No internet connection. Please try again.',
            );
          },
          error: (message) {
            debugPrint(message);
            _handleDownloadError(
              'There was an issue downloading your profile. Please try again.',
            );
          },
          success: (message, response) async {
            try {
              await SessionManager.closeDatabase();

              final dbPath = p.join(await getDatabasesPath(), 'exported.db');

              final destFile = File(dbPath);
              final sourcePath = response.path;

              // ✅ Ensure parent directories exist
              await destFile.parent.create(recursive: true);

              if (sourcePath != destFile.path) {
                if (await destFile.exists()) {
                  await destFile.delete();
                }
                await File(sourcePath).copy(destFile.path);
              }

              debugPrint('✅ DB copied to: ${destFile.path}');
              debugPrint('Source DB path: $sourcePath');
              debugPrint('Parent exists: ${await destFile.parent.exists()}');

              final tables = await DatabaseHelper.rawQuery(
                "SELECT name FROM sqlite_master WHERE type='table' ORDER BY name",
              );
              debugPrint('Local DB tables: $tables');

              await StorageHelper.saveUserId(
                userId: widget.authResponse.user.id,
              );

              if (await SessionManager.isNewUser()) {
                await StorageHelper.saveCompanyId(
                  companyId: widget.authResponse.user.organizations.first.id,
                );
                context.router.replaceAll([ProfileSetupRoute()]);
              } else {
                context.router.replaceAll([SelectCompanyRoute()]);
              }

              setState(() => _currentProgress = 100);
            } catch (e, st) {
              debugPrint('DB copy failed: $e\n$st');
              _handleDownloadError(
                'There was an issue downloading your profile. Please try again.',
              );
            }
          },
        );
      },
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        body: Padding(
          padding: 20.padHor,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Lottie.asset(AssetsHelper.downloadingData),
                15.height,
                Text(
                  "Preparing your profile (${_currentProgress.toStringAsFixed(0)}%)",
                  style: AppStyles.text24PxSemiBold(context).copyWith(
                    color: isDark ? Colors.white : AppColors.textPrimary,
                  ),
                  textAlign: TextAlign.center,
                ),
                15.height,
                Padding(
                  padding: 20.padHor,
                  child: Text(
                    "Please stay calm — we’re getting your profile ready for offline use. This process may take a few minutes as we securely prepare and sync your data. Kindly avoid closing the app or switching to another application until the setup is complete. ",
                    style: AppStyles.text12PxRegular(context).copyWith(
                      color: isDark
                          ? AppColors.darkTextSecondary
                          : AppColors.textSecondary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),

                // AppButton(
                //   onPressed: () async {
                //     print(await StorageHelper(FlutterSecureStorage()).getToken());
                //   },
                //   title: "token",
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
