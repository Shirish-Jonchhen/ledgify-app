import 'package:ledgify/src/core/helper/date_helper.dart';
import 'dart:convert';
import 'dart:typed_data';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ledgify/src/core/databse_repositories/sync_logger.dart';
import 'package:ledgify/src/core/extensions/space_extension.dart';
import 'package:ledgify/src/core/helper/database_helper.dart';
import 'package:ledgify/src/core/theme/app_colors.dart';
import 'package:ledgify/src/core/theme/app_styles.dart';
import 'package:ledgify/l10n/app_localizations.dart';
import 'package:ledgify/src/app/presentation/widgets/app_text_field.dart';
import 'package:ledgify/src/core/utils/utilities.dart';

@RoutePage()
class MyAccountPage extends StatefulWidget {
  const MyAccountPage({super.key});

  @override
  State<MyAccountPage> createState() => _MyAccountPageState();
}

class _MyAccountPageState extends State<MyAccountPage> {
  Map<String, dynamic>? _userData;
  bool _isLoading = true;
  final ImagePicker _picker = ImagePicker();
  final TextEditingController _nameController = TextEditingController();
  final FocusNode _nameFocusNode = FocusNode();
  bool _isNameFocused = false;

  @override
  void initState() {
    super.initState();
    _fetchUserData();
    _nameFocusNode.addListener(() {
      setState(() {
        _isNameFocused = _nameFocusNode.hasFocus;
      });
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _nameFocusNode.dispose();
    super.dispose();
  }

  Future<void> _fetchUserData() async {
    try {
      final users = await DatabaseHelper.query('users', limit: 1);
      if (users.isNotEmpty) {
        setState(() {
          _userData = users.first;
          _isLoading = false;
        });
      } else {
        setState(() => _isLoading = false);
      }
    } catch (e) {
      debugPrint('Error fetching user data: $e');
      setState(() => _isLoading = false);
    }
  }

  Future<void> _pickProfileImage() async {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    await showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      backgroundColor: isDark ? const Color(0xFF1A2139) : Colors.white,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(
                Icons.camera_alt_rounded,
                color: AppColors.primaryBlue,
              ),
              title: Text(
                AppLocalizations.of(context)!.takePhoto,
                style: AppStyles.text16PxMedium(context),
              ),
              onTap: () {
                Navigator.pop(context);
                _onPickImage(ImageSource.camera);
              },
            ),
            ListTile(
              leading: Icon(
                Icons.photo_library_rounded,
                color: AppColors.primaryBlue,
              ),
              title: Text(
                AppLocalizations.of(context)!.chooseFromGallery,
                style: AppStyles.text16PxMedium(context),
              ),
              onTap: () {
                Navigator.pop(context);
                _onPickImage(ImageSource.gallery);
              },
            ),
            if (_userData?['avatar'] != null)
              ListTile(
                leading: const Icon(
                  Icons.delete_outline_rounded,
                  color: Colors.red,
                ),
                title: Text(
                  AppLocalizations.of(context)!.removePhoto,
                  style: AppStyles.text16PxMedium(
                    context,
                  ).copyWith(color: Colors.red),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _savePhoto(null);
                },
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _onPickImage(ImageSource source) async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: source,
        maxWidth: 512,
        maxHeight: 512,
        imageQuality: 50,
      );

      if (pickedFile != null) {
        final rawBytes = await pickedFile.readAsBytes();
        Uint8List bytes = rawBytes;
        try {
          final compressed = await FlutterImageCompress.compressWithList(
            rawBytes,
            minWidth: 512,
            minHeight: 512,
            quality: 50,
          );
          if (compressed.isNotEmpty && compressed.length < rawBytes.length) {
            bytes = Uint8List.fromList(compressed);
          }
        } catch (e) {
          debugPrint('Image compress failed: $e');
        }
        await _savePhoto(bytes);
      }
    } catch (e) {
      debugPrint("Error picking image: $e");
    }
  }

  Future<void> _editName() async {
    if (_userData == null) return;
    _nameController.text = _userData!['name'] ?? '';
    final isDark = Theme.of(context).brightness == Brightness.dark;

    await showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) {
          return AlertDialog(
            backgroundColor: isDark ? const Color(0xFF1A2139) : Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            title: Text(
              AppLocalizations.of(context)!.editName,
              style: AppStyles.text18PxSemiBold(context),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppTextField(
                  focusNode: _nameFocusNode,
                  isFocused: _isNameFocused,
                  hintText: AppLocalizations.of(context)!.fullName,
                  controller: _nameController,
                  maxLines: 1,
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(
                  AppLocalizations.of(context)!.cancel,
                  style: AppStyles.text14PxMedium(
                    context,
                  ).copyWith(color: AppColors.textSecondary),
                ),
              ),
              ElevatedButton(
                onPressed: () async {
                  final newName = _nameController.text.trim();
                  if (newName.isEmpty) {
                    Utilities.showSnackBar(
                      context: context,
                      message: AppLocalizations.of(context)!.nameCannotBeEmpty,
                      isError: true,
                    );
                    return;
                  }
                  Navigator.pop(context);
                  await _saveName(newName);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryBlue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  AppLocalizations.of(context)!.save,
                  style: AppStyles.text14PxSemiBold(
                    context,
                  ).copyWith(color: Colors.white),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _saveName(String newName) async {
    if (_userData == null) return;
    try {
      LoaderHelper.show(context);
      final userId = _userData!['id'];
      final updateData = {
        'name': newName,
        'updated_at': DateTime.now().toIso8601String(),
      };

      await DatabaseHelper.update(
        'users',
        updateData,
        where: 'id = ?',
        whereArgs: [userId],
      );

      await SyncLogger.log(
        tableName: 'users',
        operation: 'update',
        values: updateData,
        whereArgs: {'id': userId},
        triggerSync: true,
      );

      await _fetchUserData();
      LoaderHelper.hide();
      if (mounted) {
        Utilities.showSnackBar(
          context: context,
          message: AppLocalizations.of(context)!.nameUpdatedSuccessfully,
        );
      }
    } catch (e) {
      LoaderHelper.hide();
      debugPrint('Error saving name: $e');
      if (mounted) {
        Utilities.showSnackBar(
          context: context,
          message: AppLocalizations.of(context)!.failedToUpdateName,
          isError: true,
        );
      }
    }
  }

  Future<void> _savePhoto(Uint8List? bytes) async {
    if (_userData == null) return;
    try {
      LoaderHelper.show(context);
      final userId = _userData!['id'];
      final updateData = {
        'avatar': bytes,
        'updated_at': DateTime.now().toIso8601String(),
      };

      await DatabaseHelper.update(
        'users',
        updateData,
        where: 'id = ?',
        whereArgs: [userId],
      );

      await SyncLogger.log(
        tableName: 'users',
        operation: 'update',
        values: updateData,
        whereArgs: {'id': userId},
        triggerSync: true,
      );

      await _fetchUserData();
      LoaderHelper.hide();
      if (mounted) {
        Utilities.showSnackBar(
          context: context,
          message: AppLocalizations.of(
            context,
          )!.profilePhotoUpdatedSuccessfully,
        );
      }
    } catch (e) {
      LoaderHelper.hide();
      debugPrint('Error saving photo: $e');
      if (mounted) {
        Utilities.showSnackBar(
          context: context,
          message: AppLocalizations.of(context)!.failedToUpdateProfilePhoto,
          isError: true,
        );
      }
    }
  }

  String _getInitials(String? name) {
    if (name == null || name.trim().isEmpty) return '?';
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.length == 1) {
      return parts[0][0].toUpperCase();
    }
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }

  ImageProvider? _getAvatarImage(dynamic avatarData) {
    if (avatarData == null) return null;
    if (avatarData is Uint8List) return MemoryImage(avatarData);
    if (avatarData is String && avatarData.isNotEmpty) {
      String workingString = avatarData;

      // Handle Postgres hex format: \x7b22...
      if (workingString.startsWith('\\x')) {
        try {
          final hexStr = workingString.substring(2);
          final List<int> hexBytes = [];
          for (int i = 0; i < hexStr.length; i += 2) {
            hexBytes.add(int.parse(hexStr.substring(i, i + 2), radix: 16));
          }
          workingString = utf8.decode(hexBytes);
        } catch (_) {
          // If hex decode to UTF8 fails, it might be raw binary hex
          try {
            final hexStr = workingString.substring(2);
            final List<int> rawBytes = [];
            for (int i = 0; i < hexStr.length; i += 2) {
              rawBytes.add(int.parse(hexStr.substring(i, i + 2), radix: 16));
            }
            return MemoryImage(Uint8List.fromList(rawBytes));
          } catch (e) {
            debugPrint('Error decoding avatar hex: $e');
            return null;
          }
        }
      }

      // Check if it's a JSON-encoded byte map
      if (workingString.startsWith('{')) {
        try {
          final decoded = jsonDecode(workingString);
          if (decoded is Map) {
            final List<int> bytes = [];
            final keys =
                decoded.keys
                    .map((k) => int.tryParse(k.toString()))
                    .whereType<int>()
                    .toList()
                  ..sort();
            for (final key in keys) {
              bytes.add(decoded[key.toString()] as int);
            }
            if (bytes.isNotEmpty) return MemoryImage(Uint8List.fromList(bytes));
          }
        } catch (_) {}
      }

      try {
        final base64String = workingString.startsWith('BINARY_BASE64:')
            ? workingString.replaceFirst('BINARY_BASE64:', '')
            : workingString;
        return MemoryImage(base64Decode(base64String));
      } catch (e) {
        debugPrint('Error decoding avatar base64: $e');
        return null;
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_rounded,
            color: isDark ? Colors.white : AppColors.textPrimary,
          ),
          onPressed: () => context.router.pop(),
        ),
        title: Text(
          AppLocalizations.of(context)!.myAccount,
          style: AppStyles.text18PxSemiBold(
            context,
          ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _userData == null
          ? Center(
              child: Text(
                AppLocalizations.of(context)!.userDataNotFound,
                style: AppStyles.text14PxMedium(context),
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Center(
                  child: GestureDetector(
                    onTap: _pickProfileImage,
                    child: Stack(
                      children: [
                        CircleAvatar(
                          radius: 50,
                          backgroundColor: AppColors.primaryBlue.withValues(
                            alpha: 0.1,
                          ),
                          backgroundImage: _getAvatarImage(
                            _userData?['avatar'],
                          ),
                          child: _userData?['avatar'] == null
                              ? Text(
                                  _getInitials(_userData?['name']),
                                  style: AppStyles.text24PxSemiBold(context)
                                      .copyWith(
                                        color: AppColors.primaryBlue,
                                        letterSpacing: 2,
                                      ),
                                )
                              : null,
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: AppColors.primaryBlue,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: theme.scaffoldBackgroundColor,
                                width: 2,
                              ),
                            ),
                            child: const Icon(
                              Icons.camera_alt_rounded,
                              size: 16,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                30.height,
                _infoCard(context, [
                  _infoTile(
                    context,
                    AppLocalizations.of(context)!.fullName,
                    _userData!['name'] ?? 'N/A',
                    Icons.person_outline_rounded,
                    onTap: _editName,
                  ),
                  _infoTile(
                    context,
                    AppLocalizations.of(context)!.phoneNumber,
                    _userData!['phone_number'] ?? _userData!['phone'] ?? 'N/A',
                    Icons.phone_android_rounded,
                  ),
                  if (_userData!['verified_at'] != null)
                    _infoTile(
                      context,
                      AppLocalizations.of(context)!.verifiedAt,
                      DateHelper.format(
                        context,
                        DateTime.parse(_userData!['verified_at'].toString()),
                      ),
                      Icons.verified_user_outlined,
                    ),
                ]),
              ],
            ),
    );
  }

  Widget _infoCard(BuildContext context, List<Widget> children) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A2139) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? const Color(0xFF293046) : AppColors.borderLight,
        ),
      ),
      child: Column(children: children),
    );
  }

  Widget _infoTile(
    BuildContext context,
    String label,
    String value,
    IconData icon, {
    VoidCallback? onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.primaryBlue.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: AppColors.primaryBlue, size: 20),
            ),
            16.width,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: AppStyles.text10PxRegular(context).copyWith(
                      color: isDark
                          ? const Color(0xFF8C93A3)
                          : AppColors.textSecondary,
                    ),
                  ),
                  Text(
                    value,
                    style: AppStyles.text14PxMedium(context).copyWith(
                      color: isDark ? Colors.white : AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
            if (onTap != null)
              Icon(
                Icons.edit,
                color: isDark ? Colors.white54 : Colors.grey,
                size: 20,
              ),
          ],
        ),
      ),
    );
  }
}
