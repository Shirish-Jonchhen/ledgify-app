import 'package:ledgify/src/core/helper/date_helper.dart';
import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:ledgify/src/core/extensions/space_extension.dart';
import 'package:ledgify/src/core/helper/database_helper.dart';
import 'package:ledgify/src/core/helper/storage_helper.dart';
import 'package:ledgify/src/core/theme/app_colors.dart';
import 'package:ledgify/src/core/theme/app_styles.dart';
import 'package:ledgify/src/core/utils/utilities.dart';
import 'package:ledgify/src/app/presentation/widgets/app_text_field.dart';
import 'package:ledgify/src/core/databse_repositories/organization_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ledgify/src/features/organization/presentation/cubit/organization_cubit.dart';
import 'package:ledgify/l10n/app_localizations.dart';

@RoutePage()
class OrganizationAccountPage extends StatefulWidget {
  const OrganizationAccountPage({super.key});

  @override
  State<OrganizationAccountPage> createState() =>
      _OrganizationAccountPageState();
}

class _OrganizationAccountPageState extends State<OrganizationAccountPage> {
  Map<String, dynamic>? _orgData;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchOrgData();
  }

  Future<void> _fetchOrgData() async {
    try {
      final orgId = await StorageHelper.getCompanyId;
      if (orgId == null) return;
      final rows = await DatabaseHelper.query(
        'organizations',
        where: 'id = ?',
        whereArgs: [orgId],
      );
      if (rows.isNotEmpty) {
        setState(() {
          _orgData = rows.first;
          _isLoading = false;
        });
      }
    } catch (e) {
      debugPrint('Error fetching org data: $e');
      setState(() => _isLoading = false);
    }
  }

  String _getInitials(String? name) {
    if (name == null || name.isEmpty) return '??';
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }

  Future<void> _updateField(String key, String value) async {
    try {
      final orgId = _orgData!['id'];
      final orgRepo = OrganizationRepository();

      final Map<String, dynamic> updates = {
        key: value,
        'updated_at': DateTime.now().toIso8601String(),
      };

      final success = await orgRepo.updateOrganization(orgId, updates);

      if (success) {
        if (key == 'name' && mounted) {
          context.read<OrganizationCubit>().updateName(value);
        }
        await _fetchOrgData();
        if (mounted) {
          Utilities.showSnackBar(
            context: context,
            message: AppLocalizations.of(context)!.updatedSuccessfully,
          );
        }
      }
    } catch (e) {
      debugPrint('Error updating org: $e');
      if (mounted) {
        Utilities.showSnackBar(
          context: context,
          message: AppLocalizations.of(context)!.failedToUpdate,
          isError: true,
        );
      }
    }
  }

  Future<void> _editName() async {
    final controller = TextEditingController(text: _orgData!['name']);
    final focusNode = FocusNode();
    bool isFocused = true;
    focusNode.requestFocus();

    await showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) {
          focusNode.addListener(() {
            if (mounted) setDialogState(() => isFocused = focusNode.hasFocus);
          });
          final isDark = Theme.of(context).brightness == Brightness.dark;

          return AlertDialog(
            backgroundColor: isDark ? const Color(0xFF1A2139) : Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            title: Text(
              AppLocalizations.of(context)!.editOrganizationName,
              style: AppStyles.text18PxSemiBold(context),
            ),
            content: AppTextField(
              focusNode: focusNode,
              isFocused: isFocused,
              hintText: AppLocalizations.of(context)!.enterName,
              controller: controller,
              maxLines: 1,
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
                onPressed: () {
                  final val = controller.text.trim();
                  if (val.isEmpty) {
                    Utilities.showSnackBar(
                      context: context,
                      message: AppLocalizations.of(context)!.nameCannotBeEmpty,
                      isError: true,
                    );
                    return;
                  }
                  Navigator.pop(context);
                  _updateField('name', val);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryBlue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  'Save',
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

  Future<void> _editContact() async {
    final controller = TextEditingController(
      text:
          _orgData!['contact'] ??
          _orgData!['phone_number'] ??
          _orgData!['phone'] ??
          '',
    );
    final focusNode = FocusNode();
    bool isFocused = true;
    focusNode.requestFocus();

    await showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) {
          focusNode.addListener(() {
            if (mounted) setDialogState(() => isFocused = focusNode.hasFocus);
          });
          final isDark = Theme.of(context).brightness == Brightness.dark;

          return AlertDialog(
            backgroundColor: isDark ? const Color(0xFF1A2139) : Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            title: Text(
              AppLocalizations.of(context)!.editContactNumber,
              style: AppStyles.text18PxSemiBold(context),
            ),
            content: AppTextField(
              focusNode: focusNode,
              isFocused: isFocused,
              hintText: AppLocalizations.of(context)!.enterPhoneNumber,
              controller: controller,
              maxLines: 1,
              keyboardType: TextInputType.phone,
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
                onPressed: () {
                  final val = controller.text.trim();
                  if (val.isNotEmpty &&
                      !RegExp(r'^\+?[0-9]{7,15}$').hasMatch(val)) {
                    Utilities.showSnackBar(
                      context: context,
                      message: AppLocalizations.of(context)!.invalidPhone,
                      isError: true,
                    );
                    return;
                  }
                  Navigator.pop(context);
                  _updateField('contact', val);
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
            Icons.arrow_back_ios_new_rounded,
            color: isDark ? Colors.white : AppColors.textPrimary,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          AppLocalizations.of(context)!.organizationAccount,
          style: AppStyles.text18PxSemiBold(
            context,
          ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _orgData == null
          ? Center(
              child: Text(AppLocalizations.of(context)!.organizationNotFound),
            )
          : ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Center(
                  child: CircleAvatar(
                    radius: 50,
                    backgroundColor: AppColors.primaryBlue.withValues(
                      alpha: 0.1,
                    ),
                    child: Text(
                      _getInitials(_orgData?['name']),
                      style: AppStyles.text24PxSemiBold(context).copyWith(
                        color: AppColors.primaryBlue,
                        letterSpacing: 2,
                      ),
                    ),
                  ),
                ),
                30.height,
                _infoCard(context, [
                  _infoTile(
                    context,
                    AppLocalizations.of(context)!.organizationName,
                    _orgData!['name'] ?? 'N/A',
                    Icons.business_rounded,
                    onTap: _editName,
                  ),
                  _infoTile(
                    context,
                    AppLocalizations.of(context)!.contact,
                    _orgData!['contact'] ??
                        _orgData!['phone_number'] ??
                        _orgData!['phone'] ??
                        'N/A',
                    Icons.phone_android_rounded,
                    onTap: _editContact,
                  ),
                  if (_orgData!['created_at'] != null)
                    _infoTile(
                      context,
                      AppLocalizations.of(context)!.createdAt,
                      DateHelper.format(
                        context,
                        DateTime.parse(_orgData!['created_at'].toString()),
                      ),
                      Icons.calendar_today_rounded,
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
                size: 16,
                color: isDark
                    ? const Color(0xFF5E6B7A)
                    : AppColors.textSecondary.withValues(alpha: 0.5),
              ),
          ],
        ),
      ),
    );
  }
}
