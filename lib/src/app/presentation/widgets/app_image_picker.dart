import 'package:ledgify/l10n/app_localizations.dart';
import 'package:ledgify/src/core/utils/snackbar_utils.dart';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ledgify/src/core/extensions/space_extension.dart';
import 'package:ledgify/src/core/theme/app_colors.dart';
import 'package:ledgify/src/core/theme/app_styles.dart';

class AppImagePicker extends StatefulWidget {
  final Function(Uint8List?) onImagePicked;
  final Uint8List? initialImage;
  final String? label;

  const AppImagePicker({
    super.key,
    required this.onImagePicked,
    this.initialImage,
    this.label,
  });

  @override
  State<AppImagePicker> createState() => _AppImagePickerState();
}

class _AppImagePickerState extends State<AppImagePicker> {
  Uint8List? _imageBytes;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _imageBytes = widget.initialImage;
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: source,
        maxWidth: 720, // Restrict max width for faster sync
        maxHeight: 720, // Restrict max height for faster sync
        imageQuality: 60, // Compress quality
      );

      if (pickedFile != null) {
        final rawBytes = await pickedFile.readAsBytes();
        Uint8List bytes = rawBytes;
        try {
          final compressed = await FlutterImageCompress.compressWithList(
            rawBytes,
            minWidth: 720,
            minHeight: 720,
            quality: 60,
          );
          if (compressed.isNotEmpty && compressed.length < rawBytes.length) {
            bytes = Uint8List.fromList(compressed);
          }
        } catch (e) {
          debugPrint('Image compress failed, using original bytes: $e');
        }
        setState(() {
          _imageBytes = bytes;
        });
        widget.onImagePicked(bytes);
      }
    } catch (e) {
      debugPrint("Error picking image: $e");
      if (mounted) {
        SnackBarUtils.error(
          context,
          AppLocalizations.of(context)!.failedToPickImage,
        );
      }
    }
  }

  void _removeImage() {
    setState(() {
      _imageBytes = null;
    });
    widget.onImagePicked(null);
  }

  void _showSourceSheet() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      backgroundColor: isDark ? AppColors.darkSurface : Colors.white,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(
                Icons.camera_alt_rounded,
                color: isDark ? Colors.white : AppColors.textPrimary,
              ),
              title: Text(
                AppLocalizations.of(context)!.takePhoto,
                style: AppStyles.text16PxMedium(context).copyWith(
                  color: isDark ? Colors.white : AppColors.textPrimary,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
                _pickImage(ImageSource.camera);
              },
            ),
            ListTile(
              leading: Icon(
                Icons.photo_library_rounded,
                color: isDark ? Colors.white : AppColors.textPrimary,
              ),
              title: Text(
                AppLocalizations.of(context)!.chooseFromGallery,
                style: AppStyles.text16PxMedium(context).copyWith(
                  color: isDark ? Colors.white : AppColors.textPrimary,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
                _pickImage(ImageSource.gallery);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final label = widget.label ?? AppLocalizations.of(context)!.attachmentLabel;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppStyles.text14PxMedium(
            context,
          ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
        ),
        8.height,
        if (_imageBytes != null)
          Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),

                  border: Border.all(
                    color: isDark
                        ? AppColors.darkBorder
                        : AppColors.borderLight,
                    style: BorderStyle.solid,
                    width: 1,
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),

                  child: Image.memory(
                    _imageBytes!,
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: GestureDetector(
                  onTap: _removeImage,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.black54,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.close,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
              ),
            ],
          )
        else
          GestureDetector(
            onTap: _showSourceSheet,
            child: Container(
              height: 120,
              width: double.infinity,
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkSurface : AppColors.whiteColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isDark ? AppColors.darkBorder : AppColors.borderLight,
                  style: BorderStyle.solid,
                  width: 1,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.add_a_photo_rounded,
                    size: 32,
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.textSecondary,
                  ),
                  8.height,
                  Text(
                    AppLocalizations.of(context)!.tapToAddImage,
                    style: AppStyles.text14PxRegular(context).copyWith(
                      color: isDark
                          ? AppColors.darkTextSecondary
                          : AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
