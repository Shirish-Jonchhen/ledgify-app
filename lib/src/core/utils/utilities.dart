import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:ledgify/src/core/helper/assets_helper.dart';
import 'package:lottie/lottie.dart';
import 'package:ledgify/src/core/utils/snackbar_utils.dart';

class Utilities {
  static Future<String> getDeviceId() async {
    final DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    if (Platform.isAndroid) {
      final AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      return androidInfo.id; // Unique ID on Android
    } else if (Platform.isIOS) {
      final IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      return iosInfo.identifierForVendor ?? 'ios-device'; // Unique ID on iOS
    }
    return 'unknown-device';
  }

  static void showSnackBar({
    required String message,
    bool isError = false,
    required BuildContext context,
  }) {
    SnackBarUtils.show(context, message, isError: isError);
  }

  static void showDefaultLoader({required BuildContext context}) {
    showDialog(
      context: context,
      builder: (context) {
        return Center(
          child: Lottie.asset(
            AssetsHelper.defaultLoading,
            height: 200,
            width: 200,
          ),
        );
      },
      barrierDismissible: false,
      barrierColor: Color(0x80EAEAEA),
    );
  }
}

class LoaderHelper {
  static OverlayEntry? _entry;

  static void show(BuildContext context, {String? message}) {
    if (_entry != null) return;
    final overlay = Overlay.of(context, rootOverlay: true);
    if (overlay == null) return;

    _entry = OverlayEntry(
      builder: (context) {
        return Stack(
          children: [
            ModalBarrier(
              color: Colors.black.withValues(alpha: 0.35),
              dismissible: false,
            ),
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Lottie.asset(
                    AssetsHelper.defaultLoading,
                    height: 180,
                    width: 180,
                  ),
                  if (message != null) ...[
                    const SizedBox(height: 16),
                    Material(
                      color: Colors.transparent,
                      child: Text(
                        message,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        );
      },
    );

    overlay.insert(_entry!);
  }

  static void hide() {
    _entry?.remove();
    _entry = null;
  }
}
