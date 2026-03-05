import 'package:ledgify/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:ledgify/src/core/extensions/space_extension.dart';
import 'package:ledgify/src/core/theme/app_colors.dart';
import 'package:ledgify/src/core/theme/app_styles.dart';
import 'app_text_field.dart';

class AppBottomSheetDropdown<T> extends StatelessWidget {
  final String label;
  final String? hintText;
  final String? selectedItemLabel;
  final List<T> items;
  final String Function(T) itemLabelBuilder;
  final Function(T) onItemSelected;
  final bool isSearchable;

  const AppBottomSheetDropdown({
    super.key,
    required this.label,
    this.hintText,
    this.selectedItemLabel,
    required this.items,
    required this.itemLabelBuilder,
    required this.onItemSelected,
    this.isSearchable = true,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppStyles.text12PxMedium(
            context,
          ).copyWith(color: isDark ? Colors.white70 : AppColors.textPrimary),
        ),
        8.height,
        InkWell(
          onTap: () => _showBottomSheet(context),
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF293046) : const Color(0xFFF1F3F7),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isDark ? const Color(0xFF374151) : Colors.transparent,
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    selectedItemLabel ??
                        hintText ??
                        AppLocalizations.of(context)!.selectOption,
                    style: AppStyles.text14PxRegular(context).copyWith(
                      color: selectedItemLabel == null
                          ? (isDark ? Colors.white38 : Colors.black38)
                          : (isDark ? Colors.white : AppColors.textPrimary),
                    ),
                  ),
                ),
                Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: isDark ? Colors.white70 : AppColors.textSecondary,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _showBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _DropdownSheet<T>(
        title: label,
        items: items,
        itemLabelBuilder: itemLabelBuilder,
        onItemSelected: onItemSelected,
        isSearchable: isSearchable,
      ),
    );
  }
}

class _DropdownSheet<T> extends StatefulWidget {
  final String title;
  final List<T> items;
  final String Function(T) itemLabelBuilder;
  final Function(T) onItemSelected;
  final bool isSearchable;

  const _DropdownSheet({
    super.key,
    required this.title,
    required this.items,
    required this.itemLabelBuilder,
    required this.onItemSelected,
    required this.isSearchable,
  });

  @override
  State<_DropdownSheet<T>> createState() => _DropdownSheetState<T>();
}

class _DropdownSheetState<T> extends State<_DropdownSheet<T>> {
  late List<T> filteredItems;
  final TextEditingController searchController = TextEditingController();
  final FocusNode searchFocusNode = FocusNode();
  bool isSearchFocused = false;

  @override
  void initState() {
    super.initState();
    filteredItems = widget.items;
    searchFocusNode.addListener(() {
      if (mounted) {
        setState(() => isSearchFocused = searchFocusNode.hasFocus);
      }
    });
  }

  @override
  void dispose() {
    searchFocusNode.dispose();
    searchController.dispose();
    super.dispose();
  }

  void _filterItems(String query) {
    setState(() {
      filteredItems = widget.items
          .where(
            (item) => widget
                .itemLabelBuilder(item)
                .toLowerCase()
                .contains(query.toLowerCase()),
          )
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bottomPadding = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      padding: EdgeInsets.only(bottom: bottomPadding),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A2139) : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.7,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          8.height,
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: isDark ? Colors.white24 : Colors.black12,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          16.height,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Text(widget.title, style: AppStyles.text18PxSemiBold(context)),
                const Spacer(),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
          ),
          if (widget.isSearchable)
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
              child: AppTextField(
                focusNode: searchFocusNode,
                isFocused: isSearchFocused,
                controller: searchController,
                hintText: AppLocalizations.of(context)!.searchEllipsis,
                onChanged: _filterItems,
                iconData: const Icon(Icons.search, size: 20),
              ),
            ),
          Expanded(
            child: filteredItems.isEmpty
                ? Center(
                    child: Text(
                      AppLocalizations.of(context)!.noResultsFound,
                      style: AppStyles.text14PxRegular(context).copyWith(
                        color: isDark ? Colors.white38 : Colors.black38,
                      ),
                    ),
                  )
                : ListView.builder(
                    itemCount: filteredItems.length,
                    padding: const EdgeInsets.only(bottom: 20),
                    itemBuilder: (context, index) {
                      final item = filteredItems[index];
                      final label = widget.itemLabelBuilder(item);
                      return ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 4,
                        ),
                        title: Text(
                          label,
                          style: AppStyles.text14PxMedium(context),
                        ),
                        onTap: () {
                          widget.onItemSelected(item);
                          Navigator.pop(context);
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
