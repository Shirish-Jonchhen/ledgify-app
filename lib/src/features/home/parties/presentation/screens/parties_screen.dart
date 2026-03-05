import 'package:ledgify/l10n/app_localizations.dart';
import 'package:ledgify/src/core/utils/snackbar_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:ledgify/src/core/errors/app_error.dart';
import 'package:ledgify/src/core/extensions/padding_extension.dart';
import 'package:ledgify/src/core/extensions/space_extension.dart';

import 'package:ledgify/src/core/theme/app_colors.dart';
import 'package:ledgify/src/core/theme/app_styles.dart';
import 'package:ledgify/src/features/home/dashboard/presentation/cubit/dashboard_cubit/dashboard_cubit.dart';
import 'package:ledgify/src/core/utils/currency_formatter.dart';
import 'package:ledgify/src/app/presentation/widgets/app_button.dart';

import 'package:ledgify/src/features/home/parties/domain/entities/party_entity.dart';
import 'package:ledgify/src/features/home/parties/presentation/cubit/party_cubit/party_cubit.dart';
import 'package:ledgify/src/features/home/parties/presentation/cubit/party_cubit/party_state.dart';
import 'package:ledgify/src/features/home/parties/presentation/screens/add_party_screen.dart';
import 'package:ledgify/src/features/home/parties/presentation/screens/party_detail_screen.dart';
import 'package:auto_route/annotations.dart';

@RoutePage()
class PartiesPage extends StatefulWidget {
  const PartiesPage({super.key});

  @override
  State<PartiesPage> createState() => _PartiesPageState();
}

enum _BalanceFilter { all, toPay, toReceive, settled }

// enum _BalanceFilter { all, toPay, toReceive, settled }
enum _SortOption { latest, az, za, priceAsc, priceDesc }

class _PartiesPageState extends State<PartiesPage> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  _BalanceFilter _selectedFilter = _BalanceFilter.all;
  _SortOption _selectedSort = _SortOption.latest;
  // _BalanceFilter _selectedFilter = _BalanceFilter.all;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PartyCubit>().loadParties();
    });
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text.trim();
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        surfaceTintColor: theme.scaffoldBackgroundColor,
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        centerTitle: false,
        title: Text(
          AppLocalizations.of(context)!.parties,
          style: AppStyles.text20PxSemiBold(
            context,
          ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _onAddParty,
        tooltip: AppLocalizations.of(context)!.addParty,
        backgroundColor: AppColors.primaryBlue,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: BlocBuilder<PartyCubit, PartyState>(
        builder: (context, state) {
          if (state is PartyStateFailure) {
            return _buildErrorState(context, state.message);
          }
          if (state is PartyStateSuccess) {
            return _buildPartyList(state.parties);
          }
          return _buildSkeletonLoader();
        },
      ),
    );
  }

  Widget _buildPartyList(List<PartyEntity> parties) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final query = _searchQuery.toLowerCase();
    final filtered = parties.where((party) {
      if (party.isSystem) return false;
      final nameMatch =
          query.isEmpty || party.name.toLowerCase().contains(query);
      return nameMatch && _partyPassesBalanceFilter(party);
    }).toList();
    final sorted = _applySorting(filtered);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(20.0),
          child: Row(
            children: [
              Expanded(flex: 7, child: _buildSearchBar()),
              const SizedBox(width: 12),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isDark
                        ? AppColors.darkBorder
                        : AppColors.borderLight,
                  ),
                  color: isDark
                      ? AppColors.darkSurfaceLight
                      : AppColors.whiteColor,
                ),
                child: IconButton(
                  icon: Icon(
                    Icons.sort_rounded,
                    color: isDark ? Colors.white : AppColors.textPrimary,
                  ),
                  tooltip: AppLocalizations.of(context)!.sort,
                  onPressed: _showSortOptions,
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: _buildFilterChips(),
        ),
        Expanded(
          child: sorted.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.search_off_rounded,
                        size: 48,
                        color: isDark
                            ? AppColors.darkTextSecondary
                            : AppColors.textSecondary,
                      ),
                      16.height,
                      Text(
                        parties.isEmpty
                            ? AppLocalizations.of(context)!.noPartiesFound
                            : AppLocalizations.of(context)!.noPartiesMatch,
                        style: AppStyles.text14PxRegular(context).copyWith(
                          color: isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                )
              : ListView.separated(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 16.h,
                  ),
                  physics: const BouncingScrollPhysics(),
                  itemCount: sorted.length,
                  separatorBuilder: (_, __) => 12.height,
                  itemBuilder: (context, index) {
                    final party = sorted[index];
                    return GestureDetector(
                      onTap: () async {
                        await Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => PartyDetailPage(party: party),
                          ),
                        );
                        if (mounted) {
                          context.read<PartyCubit>().loadParties();
                        }
                      },
                      child: _buildPartyTile(context, party),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildPartyTile(BuildContext context, PartyEntity party) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Slidable(
      key: ValueKey(party.id),
      enabled: !party.isSystem,
      endActionPane: ActionPane(
        motion: const DrawerMotion(),
        extentRatio: 0.4,
        children: [
          SlidableAction(
            onPressed: (_) => _handleEditParty(party),
            backgroundColor: AppColors.primaryBlue,
            foregroundColor: Colors.white,
            icon: Icons.edit_rounded,
            borderRadius: const BorderRadius.horizontal(
              left: Radius.circular(16),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 2),
            spacing: 2,
          ),
          SlidableAction(
            onPressed: (_) => _handleDeleteParty(party),
            backgroundColor: AppColors.neonRed,
            foregroundColor: Colors.white,
            icon: Icons.delete_outline_rounded,
            borderRadius: const BorderRadius.horizontal(
              right: Radius.circular(16),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 2),
            spacing: 2,
          ),
        ],
      ),
      child: Container(
        width: double.infinity,
        padding: 16.padAll,
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface : AppColors.whiteColor,
          borderRadius: BorderRadius.circular(20),
          border: isDark ? null : Border.all(color: AppColors.borderLight),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: party.balance < 0
                  ? AppColors.neonRed.withOpacity(0.1)
                  : (party.balance == 0
                        ? AppColors.primaryBlue.withOpacity(0.1)
                        : AppColors.neonGreen.withOpacity(0.1)),
              child: Text(
                _initialsForName(party.name),
                style: AppStyles.text16PxBold(context).copyWith(
                  color: party.balance < 0
                      ? AppColors.neonRed
                      : (party.balance == 0
                            ? AppColors.primaryBlue
                            : AppColors.neonGreen),
                ),
              ),
            ),
            16.width,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          party.name,
                          style: AppStyles.text16PxSemiBold(context).copyWith(
                            color: isDark
                                ? Colors.white
                                : AppColors.textPrimary,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color:
                              (party.balance == 0
                                      ? AppColors.primaryBlue
                                      : (party.balance < 0
                                            ? AppColors.neonRed
                                            : AppColors.neonGreen))
                                  .withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          party.balance == 0
                              ? AppLocalizations.of(context)!.settled
                              : party.balance < 0
                              ? AppLocalizations.of(context)!.toPay
                              : AppLocalizations.of(context)!.toReceive,
                          style: AppStyles.text10PxSemiBold(context).copyWith(
                            color: party.balance == 0
                                ? AppColors.primaryBlue
                                : (party.balance < 0
                                      ? AppColors.neonRed
                                      : AppColors.neonGreen),
                          ),
                        ),
                      ),
                    ],
                  ),
                  6.height,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Icon(
                              Icons.phone_rounded,
                              size: 12,
                              color: isDark
                                  ? AppColors.darkTextSecondary
                                  : AppColors.textSecondary,
                            ),
                            4.width,
                            Expanded(
                              child: Text(
                                (party.phoneNumber != null &&
                                        party.phoneNumber!.isNotEmpty)
                                    ? party.phoneNumber!
                                    : (party.address != null &&
                                              party.address!.isNotEmpty
                                          ? party.address!
                                          : 'N/A'),
                                style: AppStyles.text12PxRegular(context)
                                    .copyWith(
                                      color: isDark
                                          ? AppColors.darkTextSecondary
                                          : AppColors.textSecondary,
                                    ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        'Rs. ${CurrencyFormatter.format(party.balance)}',
                        style: AppStyles.text14PxBold(context).copyWith(
                          color: party.balance < 0
                              ? AppColors.neonRed
                              : (party.balance == 0
                                    ? AppColors.primaryBlue
                                    : AppColors.neonGreen),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _initialsForName(String name) {
    final words = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .toList();
    if (words.isEmpty) return '';
    if (words.length == 1) {
      if (words.first.length >= 2)
        return words.first.substring(0, 2).toUpperCase();
      return words.first.toUpperCase();
    }
    final first = words.first.characters.first.toUpperCase();
    final last = words.last.characters.first.toUpperCase();
    return '$first$last';
  }

  Widget _buildSearchBar() {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return TextField(
      controller: _searchController,
      style: AppStyles.text14PxRegular(
        context,
      ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
      cursorColor: AppColors.primaryBlue,
      decoration: InputDecoration(
        hintText: AppLocalizations.of(context)!.searchParties,
        hintStyle: AppStyles.text14PxRegular(context).copyWith(
          color: isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
        ),
        prefixIcon: Icon(
          Icons.search_rounded,
          color: isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
        ),
        suffixIcon: _searchQuery.isNotEmpty
            ? IconButton(
                icon: Icon(
                  Icons.close_rounded,
                  color: isDark ? Colors.white : AppColors.textPrimary,
                ),
                onPressed: () {
                  _searchController.clear();
                },
              )
            : null,
        filled: true,
        fillColor: isDark
            ? AppColors.darkSurfaceLight
            : const Color(0xFFF6F8FC),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: isDark
              ? BorderSide.none
              : const BorderSide(color: Colors.transparent),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: AppColors.primaryBlue.withOpacity(0.5),
            width: 1.5,
          ),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
      ),
    );
  }

  Widget _buildFilterChips() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: _BalanceFilter.values.map((filter) {
          final isSelected = _selectedFilter == filter;
          final label = _getFilterLabel(filter);
          final theme = Theme.of(context);
          final isDark = theme.brightness == Brightness.dark;

          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: FilterChip(
              label: Text(label),
              selected: isSelected,
              onSelected: (_) {
                setState(() {
                  _selectedFilter = filter;
                });
              },
              backgroundColor: isDark
                  ? AppColors.darkSurfaceLight
                  : Colors.white,
              selectedColor: _colorForFilter(filter).withOpacity(0.15),
              checkmarkColor: _colorForFilter(filter),
              side: BorderSide(
                color: isSelected
                    ? _colorForFilter(filter)
                    : (isDark ? AppColors.darkBorder : AppColors.borderLight),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              labelStyle: AppStyles.text12PxMedium(context).copyWith(
                color: isSelected
                    ? _colorForFilter(filter)
                    : (isDark
                          ? AppColors.darkTextSecondary
                          : AppColors.textSecondary),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            ),
          );
        }).toList(),
      ),
    );
  }

  String _getFilterLabel(_BalanceFilter filter) {
    switch (filter) {
      case _BalanceFilter.toPay:
        return AppLocalizations.of(context)!.toPay;
      case _BalanceFilter.toReceive:
        return AppLocalizations.of(context)!.toReceive;
      case _BalanceFilter.settled:
        return AppLocalizations.of(context)!.settled;
      case _BalanceFilter.all:
      default:
        return AppLocalizations.of(context)!.all;
    }
  }

  Color _colorForFilter(_BalanceFilter filter) {
    switch (filter) {
      case _BalanceFilter.toPay:
        return AppColors.neonRed;
      case _BalanceFilter.toReceive:
        return AppColors.neonGreen;
      case _BalanceFilter.settled:
        return AppColors.primaryBlue;
      case _BalanceFilter.all:
      default:
        return AppColors.primaryBlue;
    }
  }

  bool _partyPassesBalanceFilter(PartyEntity party) {
    switch (_selectedFilter) {
      case _BalanceFilter.toPay:
        return party.balance < 0;
      case _BalanceFilter.toReceive:
        return party.balance > 0;
      case _BalanceFilter.settled:
        return party.balance == 0;
      case _BalanceFilter.all:
      default:
        return true;
    }
  }

  List<PartyEntity> _applySorting(List<PartyEntity> items) {
    if (_selectedSort == _SortOption.latest) return items;
    final sorted = List<PartyEntity>.from(items);
    switch (_selectedSort) {
      case _SortOption.az:
        sorted.sort(
          (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
        );
        break;
      case _SortOption.za:
        sorted.sort(
          (a, b) => b.name.toLowerCase().compareTo(a.name.toLowerCase()),
        );
        break;
      case _SortOption.priceAsc:
        sorted.sort((a, b) => a.balance.abs().compareTo(b.balance.abs()));
        break;
      case _SortOption.priceDesc:
        sorted.sort((a, b) => b.balance.abs().compareTo(a.balance.abs()));
        break;
      default:
        break;
    }
    return sorted;
  }

  void _showSortOptions() {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? AppColors.darkBackground : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 24),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkBorder : AppColors.borderLight,
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                AppLocalizations.of(context)!.sortPartiesBy,
                style: AppStyles.text18PxBold(context).copyWith(
                  color: isDark ? Colors.white : AppColors.textPrimary,
                ),
              ),
            ),
            const SizedBox(height: 20),
            ..._sortTiles(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  List<Widget> _sortTiles() {
    return [
      _buildSortTile(_SortOption.az, _getSortLabel(_SortOption.az)),
      _buildSortTile(_SortOption.za, _getSortLabel(_SortOption.za)),
      _buildSortTile(_SortOption.priceAsc, _getSortLabel(_SortOption.priceAsc)),
      _buildSortTile(
        _SortOption.priceDesc,
        _getSortLabel(_SortOption.priceDesc),
      ),
      _buildSortTile(_SortOption.latest, _getSortLabel(_SortOption.latest)),
    ];
  }

  String _getSortLabel(_SortOption option) {
    switch (option) {
      case _SortOption.az:
        return AppLocalizations.of(context)!.nameAZ;
      case _SortOption.za:
        return AppLocalizations.of(context)!.nameZA;
      case _SortOption.priceAsc:
        return AppLocalizations.of(context)!.balanceLowHigh;
      case _SortOption.priceDesc:
        return AppLocalizations.of(context)!.balanceHighLow;
      case _SortOption.latest:
      default:
        return AppLocalizations.of(context)!.latestAdded;
    }
  }

  Widget _buildSortTile(_SortOption option, String label) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final isSelected = _selectedSort == option;

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: isSelected
            ? AppColors.primaryBlue.withOpacity(0.08)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16.0,
          vertical: 0,
        ),
        title: Text(
          label,
          style: AppStyles.text14PxMedium(context).copyWith(
            color: isSelected
                ? AppColors.primaryBlue
                : (isDark ? Colors.white : AppColors.textPrimary),
          ),
        ),
        trailing: isSelected
            ? const Icon(Icons.check_rounded, color: AppColors.primaryBlue)
            : null,
        onTap: () {
          setState(() {
            _selectedSort = option;
          });
          Navigator.of(context).pop();
        },
      ),
    );
  }

  Widget _buildErrorState(BuildContext context, String message) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline_rounded, size: 48, color: AppColors.neonRed),
          16.height,
          Text(
            AppLocalizations.of(context)!.unableToLoadParties,
            style: AppStyles.text16PxSemiBold(
              context,
            ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
          ),
          8.height,
          Text(
            message,
            textAlign: TextAlign.center,
            style: AppStyles.text14PxRegular(context).copyWith(
              color: isDark
                  ? AppColors.darkTextSecondary
                  : AppColors.textSecondary,
            ),
          ),
          24.height,
          SizedBox(
            width: 140,
            child: AppButton(
              title: AppLocalizations.of(context)!.tryAgain,
              onPressed: () => context.read<PartyCubit>().loadParties(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkeletonLoader() {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
      child: Column(
        children: List.generate(
          6,
          (_) => Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: Container(
              height: 80,
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkSurfaceLight : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: isDark
                    ? null
                    : Border.all(color: AppColors.borderLight),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _handleEditParty(PartyEntity party) async {
    final result = await Navigator.of(
      context,
    ).push<bool>(MaterialPageRoute(builder: (_) => AddPartyPage(party: party)));
    if (result == true) {
      context.read<PartyCubit>().loadParties();
    }
  }

  Future<void> _handleDeleteParty(PartyEntity party) async {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: isDark ? AppColors.darkSurface : Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          AppLocalizations.of(context)!.deleteParty,
          style: AppStyles.text18PxBold(
            context,
          ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
        ),
        content: Text(
          AppLocalizations.of(context)!.deletePartyConfirm(party.name),
          style: AppStyles.text14PxRegular(context).copyWith(
            color: isDark
                ? AppColors.darkTextSecondary
                : AppColors.textSecondary,
          ),
        ),
        actions: [
          TextButton(
            child: Text(
              AppLocalizations.of(context)!.cancel,
              style: AppStyles.text14PxMedium(
                context,
              ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
            ),
            onPressed: () => Navigator.of(context).pop(false),
          ),
          TextButton(
            child: Text(
              AppLocalizations.of(context)!.delete,
              style: AppStyles.text14PxMedium(
                context,
              ).copyWith(color: AppColors.neonRed),
            ),
            onPressed: () => Navigator.of(context).pop(true),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    print('Deleting party ${party.id}');
    final result = await context.read<PartyCubit>().deleteParty(party.id);
    result.fold((error) => SnackBarUtils.show(context, _mapError(error)), (_) {
      SnackBarUtils.error(
        context,
        AppLocalizations.of(context)!.deletedSuccess(party.name),
      );
      context.read<DashboardCubit>().loadDashboardData();
    });
  }

  void _onAddParty() {
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => const AddPartyPage()))
        .then((added) {
          if (added == true) {
            context.read<PartyCubit>().loadParties();
          }
        });
  }

  String _mapError(AppError error) => error.when(
    serverError: (message) => message,
    noInternet: () => AppLocalizations.of(context)!.noInternet,
  );
}
