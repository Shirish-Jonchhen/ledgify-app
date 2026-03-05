import 'package:ledgify/src/core/helper/date_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:ledgify/src/core/helper/pdf_report_helper.dart';

import 'package:ledgify/src/core/extensions/padding_extension.dart';
import 'package:ledgify/src/core/extensions/space_extension.dart';
import 'package:ledgify/src/core/theme/app_colors.dart';
import 'package:ledgify/src/core/theme/app_styles.dart';
import 'package:ledgify/src/core/utils/currency_formatter.dart';
import 'package:ledgify/src/features/home/parties/domain/entities/party_entity.dart';
import 'package:ledgify/src/features/home/transactions/domain/entities/transaction_entity.dart';
import 'package:ledgify/src/features/home/transactions/domain/entities/transaction_filter.dart';
import 'package:ledgify/src/features/home/transactions/presentation/cubit/transaction_cubit/transaction_cubit.dart';
import 'package:ledgify/src/features/home/transactions/presentation/cubit/transaction_cubit/transaction_state.dart';
import 'package:ledgify/src/features/home/parties/presentation/cubit/party_cubit/party_cubit.dart';
import 'package:ledgify/src/features/home/parties/presentation/cubit/party_cubit/party_state.dart';
import 'package:ledgify/src/features/home/transactions/presentation/widgets/active_filter_bar.dart';
import 'package:ledgify/src/features/home/transactions/presentation/widgets/transaction_filter_sheet.dart';
import 'package:ledgify/l10n/app_localizations.dart';

class PartyDetailPage extends StatefulWidget {
  final PartyEntity party;

  const PartyDetailPage({super.key, required this.party});

  @override
  State<PartyDetailPage> createState() => _PartyDetailPageState();
}

class _PartyDetailPageState extends State<PartyDetailPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TransactionCubit>().loadTransactions(
        filter: TransactionFilter(partyId: widget.party.id),
      );
      context.read<PartyCubit>().loadParties();
    });
  }

  @override
  void dispose() {
    // Restore unfiltered transactions when leaving
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<TransactionCubit>().loadTransactions(
          filter: TransactionFilter.empty(),
        );
      }
    });
    super.dispose();
  }

  // ──────── Helpers ────────

  String _initialsForName(String name) {
    final words = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .toList();
    if (words.isEmpty) return '';
    if (words.length == 1) {
      if (words.first.length >= 2) {
        return words.first.substring(0, 2).toUpperCase();
      }
      return words.first.toUpperCase();
    }
    return '${words.first.characters.first.toUpperCase()}${words.last.characters.first.toUpperCase()}';
  }

  Color _balanceColor(double balance) {
    if (balance < 0) return AppColors.neonRed;
    if (balance > 0) return AppColors.neonGreen;
    return AppColors.primaryBlue;
  }

  String _balanceLabel(double balance, BuildContext context) {
    if (balance < 0) return AppLocalizations.of(context)!.toPay;
    if (balance > 0) return AppLocalizations.of(context)!.toReceive;
    return AppLocalizations.of(context)!.settled;
  }

  IconData _balanceIcon(double balance) {
    if (balance < 0) return Icons.arrow_upward_rounded;
    if (balance > 0) return Icons.arrow_downward_rounded;
    return Icons.check_circle_outline_rounded;
  }

  bool get _hasPhone =>
      widget.party.phoneNumber != null &&
      widget.party.phoneNumber!.trim().isNotEmpty;

  Future<void> _makeCall() async {
    final uri = Uri(scheme: 'tel', path: widget.party.phoneNumber);
    if (await canLaunchUrl(uri)) await launchUrl(uri);
  }

  Future<void> _sendMessage() async {
    final uri = Uri(scheme: 'sms', path: widget.party.phoneNumber);
    if (await canLaunchUrl(uri)) await launchUrl(uri);
  }

  // ──────── Build ────────

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: BlocBuilder<PartyCubit, PartyState>(
        builder: (context, partyState) {
          final parties = partyState.maybeMap(
            success: (s) => s.parties,
            orElse: () => <PartyEntity>[],
          );
          final party = parties.firstWhere(
            (p) => p.id == widget.party.id,
            orElse: () => widget.party,
          );
          final balColor = _balanceColor(party.balance);

          return BlocBuilder<TransactionCubit, TransactionState>(
            builder: (context, state) {
              final cubit = context.read<TransactionCubit>();
              final baseFilter = TransactionFilter(partyId: party.id);
              final hasActiveFilter = cubit.currentFilter != baseFilter;

              return CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  // ── App Bar ──
                  SliverAppBar(
                    expandedHeight: 200,
                    pinned: true,
                    backgroundColor: isDark
                        ? AppColors.darkBackground
                        : AppColors.whiteColor,
                    surfaceTintColor: isDark
                        ? AppColors.darkBackground
                        : AppColors.whiteColor,
                    leading: IconButton(
                      icon: Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: isDark ? Colors.white : AppColors.textPrimary,
                        size: 20,
                      ),
                      onPressed: () {
                        // Restore unfiltered transactions before popping
                        context.read<TransactionCubit>().loadTransactions(
                          filter: TransactionFilter.empty(),
                        );
                        Navigator.of(context).pop();
                      },
                    ),
                    actions: [
                      IconButton(
                        icon: Badge(
                          isLabelVisible: hasActiveFilter,
                          backgroundColor: AppColors.neonRed,
                          child: Icon(
                            hasActiveFilter
                                ? Icons.filter_alt_rounded
                                : Icons.filter_alt_outlined,
                            color: hasActiveFilter
                                ? AppColors.primaryBlue
                                : (isDark
                                      ? Colors.white
                                      : AppColors.textPrimary),
                          ),
                        ),
                        onPressed: () => _showFilterBottomSheet(context),
                      ),
                      PopupMenuButton<String>(
                        icon: Icon(
                          Icons.more_vert_rounded,
                          color: isDark ? Colors.white : AppColors.textPrimary,
                        ),
                        color: isDark ? AppColors.darkSurface : Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        onSelected: (value) {
                          if (value == 'report') {
                            _showReport(context);
                          } else if (value == 'download') {
                            _downloadStatement(context);
                          }
                        },
                        itemBuilder: (_) => [
                          PopupMenuItem(
                            value: 'report',
                            child: Row(
                              children: [
                                Icon(
                                  Icons.assessment_outlined,
                                  size: 18,
                                  color: isDark
                                      ? AppColors.darkTextSecondary
                                      : AppColors.textSecondary,
                                ),
                                8.width,
                                Text(
                                  AppLocalizations.of(context)!.viewReport,
                                  style: AppStyles.text14PxMedium(context)
                                      .copyWith(
                                        color: isDark
                                            ? Colors.white
                                            : AppColors.textPrimary,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          PopupMenuItem(
                            value: 'download',
                            child: Row(
                              children: [
                                Icon(
                                  Icons.picture_as_pdf_rounded,
                                  size: 18,
                                  color: isDark
                                      ? AppColors.darkTextSecondary
                                      : AppColors.textSecondary,
                                ),
                                8.width,
                                Text(
                                  AppLocalizations.of(
                                    context,
                                  )!.downloadStatement,
                                  style: AppStyles.text14PxMedium(context)
                                      .copyWith(
                                        color: isDark
                                            ? Colors.white
                                            : AppColors.textPrimary,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                    flexibleSpace: FlexibleSpaceBar(
                      background: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: isDark
                                ? [
                                    AppColors.darkBackground,
                                    AppColors.darkSurface,
                                  ]
                                : [
                                    balColor.withOpacity(0.05),
                                    AppColors.whiteColor,
                                  ],
                          ),
                        ),
                        child: SafeArea(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(20, 60, 20, 16),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Row(
                                  children: [
                                    // Avatar
                                    Hero(
                                      tag: 'party_avatar_${party.id}',
                                      child: CircleAvatar(
                                        radius: 30,
                                        backgroundColor: balColor.withOpacity(
                                          0.15,
                                        ),
                                        child: Text(
                                          _initialsForName(party.name),
                                          style: AppStyles.text20PxBold(
                                            context,
                                          ).copyWith(color: balColor),
                                        ),
                                      ),
                                    ),
                                    16.width,
                                    // Name + status
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            party.name,
                                            style:
                                                AppStyles.text20PxSemiBold(
                                                  context,
                                                ).copyWith(
                                                  color: isDark
                                                      ? Colors.white
                                                      : AppColors.textPrimary,
                                                ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          4.height,
                                          Row(
                                            children: [
                                              Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                      vertical: 3,
                                                    ),
                                                decoration: BoxDecoration(
                                                  color: balColor.withOpacity(
                                                    0.12,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                ),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    Icon(
                                                      _balanceIcon(
                                                        party.balance,
                                                      ),
                                                      size: 12,
                                                      color: balColor,
                                                    ),
                                                    4.width,
                                                    Text(
                                                      _balanceLabel(
                                                        party.balance,
                                                        context,
                                                      ),
                                                      style:
                                                          AppStyles.text10PxSemiBold(
                                                            context,
                                                          ).copyWith(
                                                            color: balColor,
                                                          ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              if (_hasPhone) ...[
                                                8.width,
                                                Text(
                                                  party.phoneNumber!,
                                                  style:
                                                      AppStyles.text12PxRegular(
                                                        context,
                                                      ).copyWith(
                                                        color: isDark
                                                            ? AppColors
                                                                  .darkTextSecondary
                                                            : AppColors
                                                                  .textSecondary,
                                                      ),
                                                ),
                                              ],
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  // ── Balance + Action buttons ──
                  SliverToBoxAdapter(
                    child: _buildBalanceCard(context, isDark, party, balColor),
                  ),

                  // ── Quick Actions (Call/Message) ──
                  if (_hasPhone)
                    SliverToBoxAdapter(
                      child: _buildQuickActions(context, isDark),
                    ),

                  // ── Transactions Header ──
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 24, 20, 8),
                      child: Text(
                        AppLocalizations.of(context)!.transactionHistory,
                        style: AppStyles.text16PxSemiBold(context).copyWith(
                          color: isDark ? Colors.white : AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ),

                  if (hasActiveFilter)
                    SliverToBoxAdapter(
                      child: ActiveFilterBar(
                        onClear: () {
                          context.read<TransactionCubit>().loadTransactions(
                            filter: baseFilter,
                          );
                        },
                      ),
                    ),

                  // ── Transactions List ──
                  BlocBuilder<TransactionCubit, TransactionState>(
                    builder: (context, state) {
                      return state.when(
                        initial: () =>
                            const SliverToBoxAdapter(child: SizedBox()),
                        loading: () => SliverToBoxAdapter(
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 20.w,
                              vertical: 32.h,
                            ),
                            child: _buildTransactionSkeleton(isDark),
                          ),
                        ),
                        success: (transactions) {
                          if (transactions.isEmpty) {
                            return SliverToBoxAdapter(
                              child: _buildEmptyTransactions(isDark),
                            );
                          }
                          return SliverPadding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 20.w,
                              vertical: 8.h,
                            ),
                            sliver: SliverList(
                              delegate: SliverChildBuilderDelegate((
                                context,
                                index,
                              ) {
                                final tx = transactions[index];
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 12),
                                  child: _buildTransactionTile(
                                    context,
                                    isDark,
                                    tx,
                                  ),
                                );
                              }, childCount: transactions.length),
                            ),
                          );
                        },
                        failure: (message) => SliverToBoxAdapter(
                          child: Center(
                            child: Padding(
                              padding: const EdgeInsets.all(32),
                              child: Text(
                                message,
                                style: AppStyles.text14PxRegular(
                                  context,
                                ).copyWith(color: AppColors.neonRed),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),

                  // bottom padding
                  SliverToBoxAdapter(child: 32.height),
                ],
              );
            },
          );
        },
      ),
    );
  }

  // ──────── Balance Card ────────

  Widget _buildBalanceCard(
    BuildContext context,
    bool isDark,
    PartyEntity party,
    Color balColor,
  ) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Container(
        padding: 20.padAll,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
                ? [AppColors.darkSurface, AppColors.darkSurfaceLight]
                : [balColor.withOpacity(0.04), balColor.withOpacity(0.08)],
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isDark ? AppColors.darkBorder : balColor.withOpacity(0.15),
          ),
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.totalBalance,
                      style: AppStyles.text12PxRegular(context).copyWith(
                        color: isDark
                            ? AppColors.darkTextSecondary
                            : AppColors.textSecondary,
                      ),
                    ),
                    4.height,
                    Text(
                      'Rs. ${CurrencyFormatter.format(party.balance)}',
                      style: AppStyles.text24PxBold(
                        context,
                      ).copyWith(color: balColor),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: balColor.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(
                    _balanceIcon(party.balance),
                    color: balColor,
                    size: 28,
                  ),
                ),
              ],
            ),
            16.height,
            Divider(
              color: isDark ? AppColors.darkBorder : balColor.withOpacity(0.12),
            ),
            12.height,
            Row(
              children: [
                Expanded(
                  child: _buildStatItem(
                    context,
                    isDark,
                    label: AppLocalizations.of(context)!.openingBalance,
                    value:
                        'Rs. ${CurrencyFormatter.format(party.openingBalance)}',
                    color: AppColors.primaryBlue,
                  ),
                ),
                Expanded(
                  child: _buildStatItem(
                    context,
                    isDark,
                    label: AppLocalizations.of(context)!.status,
                    value: _balanceLabel(party.balance, context),
                    color: balColor,
                  ),
                ),
              ],
            ),
            if (party.address != null && party.address!.isNotEmpty) ...[
              12.height,
              Row(
                children: [
                  Icon(
                    Icons.location_on_outlined,
                    size: 14,
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.textSecondary,
                  ),
                  6.width,
                  Expanded(
                    child: Text(
                      party.address!,
                      style: AppStyles.text12PxRegular(context).copyWith(
                        color: isDark
                            ? AppColors.darkTextSecondary
                            : AppColors.textSecondary,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(
    BuildContext context,
    bool isDark, {
    required String label,
    required String value,
    required Color color,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppStyles.text10PxRegular(context).copyWith(
            color: isDark
                ? AppColors.darkTextSecondary
                : AppColors.textSecondary,
          ),
        ),
        4.height,
        Text(
          value,
          style: AppStyles.text14PxSemiBold(context).copyWith(color: color),
        ),
      ],
    );
  }

  // ──────── Quick Actions ────────

  Widget _buildQuickActions(BuildContext context, bool isDark) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Row(
        children: [
          Expanded(
            child: _buildActionButton(
              context,
              isDark,
              icon: Icons.call_rounded,
              label: AppLocalizations.of(context)!.call,
              color: AppColors.neonGreen,
              onTap: _makeCall,
            ),
          ),
          12.width,
          Expanded(
            child: _buildActionButton(
              context,
              isDark,
              icon: Icons.message_rounded,
              label: AppLocalizations.of(context)!.message,
              color: AppColors.primaryBlue,
              onTap: _sendMessage,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context,
    bool isDark, {
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkSurface : color.withOpacity(0.06),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isDark ? AppColors.darkBorder : color.withOpacity(0.15),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 20),
              8.width,
              Text(
                label,
                style: AppStyles.text14PxSemiBold(
                  context,
                ).copyWith(color: color),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ──────── Transaction Tile ────────

  Widget _buildTransactionTile(
    BuildContext context,
    bool isDark,
    TransactionEntity tx,
  ) {
    final displayAmount = tx.isCredit
        ? (tx.amount - (tx.serviceCharge ?? 0))
        : tx.amount;

    return Container(
      padding: 16.padAll,
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.whiteColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.borderLight,
        ),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: Colors.black.withOpacity(0.02),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
      ),
      child: Row(
        children: [
          // Type icon
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: (tx.isCredit ? AppColors.neonGreen : AppColors.neonRed)
                  .withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              tx.isCredit
                  ? Icons.arrow_downward_rounded
                  : Icons.arrow_upward_rounded,
              color: tx.isCredit ? AppColors.neonGreen : AppColors.neonRed,
              size: 18,
            ),
          ),
          12.width,
          // Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        tx.type,
                        style: AppStyles.text14PxSemiBold(context).copyWith(
                          color: isDark ? Colors.white : AppColors.textPrimary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(
                      '${tx.isCredit ? '+' : '-'} Rs. ${CurrencyFormatter.format(displayAmount)}',
                      style: AppStyles.text14PxBold(context).copyWith(
                        color: tx.isCredit
                            ? AppColors.neonGreen
                            : AppColors.neonRed,
                      ),
                    ),
                  ],
                ),
                4.height,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    if (tx.paymentMethodLabel != null)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: (isDark ? Colors.white : AppColors.primaryBlue)
                              .withOpacity(0.06),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Text(
                          tx.paymentMethodLabel!,
                          style: AppStyles.text10PxMedium(context).copyWith(
                            color: isDark
                                ? Colors.white70
                                : AppColors.primaryBlue,
                          ),
                        ),
                      ),
                    Text(
                      tx.createdAt != null
                          ? DateHelper.format(context, tx.createdAt!)
                          : '--',
                      style: AppStyles.text10PxRegular(context).copyWith(
                        color: isDark
                            ? AppColors.darkTextSecondary
                            : AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
                if (tx.notes != null && tx.notes!.isNotEmpty) ...[
                  4.height,
                  Text(
                    tx.notes!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppStyles.text12PxRegular(context).copyWith(
                      color: isDark
                          ? AppColors.darkTextSecondary
                          : AppColors.textSecondary,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ──────── Skeleton ────────

  Widget _buildTransactionSkeleton(bool isDark) {
    return Column(
      children: List.generate(
        5,
        (_) => Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Container(
            height: 70,
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkSurfaceLight : Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: isDark ? null : Border.all(color: AppColors.borderLight),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyTransactions(bool isDark) {
    return Padding(
      padding: const EdgeInsets.all(48),
      child: Column(
        children: [
          Icon(
            Icons.receipt_long_rounded,
            size: 48,
            color: isDark
                ? AppColors.darkTextSecondary
                : AppColors.textSecondary,
          ),
          16.height,
          Text(
            AppLocalizations.of(context)!.noTransactionsFound,
            style: AppStyles.text14PxMedium(context).copyWith(
              color: isDark
                  ? AppColors.darkTextSecondary
                  : AppColors.textSecondary,
            ),
          ),
          8.height,
          Text(
            'Transactions with this party will appear here',
            textAlign: TextAlign.center,
            style: AppStyles.text12PxRegular(context).copyWith(
              color: isDark
                  ? AppColors.darkTextSecondary
                  : AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  // ──────── Report ────────

  void _showReport(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final state = context.read<TransactionCubit>().state;
    final transactions = state.maybeWhen(
      success: (txs) => txs,
      orElse: () => <TransactionEntity>[],
    );

    double totalCredit = 0;
    double totalDebit = 0;
    for (final tx in transactions) {
      if (tx.isCredit) {
        totalCredit += tx.amount - (tx.serviceCharge ?? 0);
      } else {
        totalDebit += tx.amount;
      }
    }

    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? AppColors.darkBackground : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkBorder : AppColors.borderLight,
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            20.height,
            Text(
              AppLocalizations.of(context)!.partyLedger,
              style: AppStyles.text18PxBold(
                context,
              ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
            ),
            4.height,
            Text(
              widget.party.name,
              style: AppStyles.text14PxRegular(context).copyWith(
                color: isDark
                    ? AppColors.darkTextSecondary
                    : AppColors.textSecondary,
              ),
            ),
            24.height,
            _buildReportRow(
              context,
              isDark,
              label: AppLocalizations.of(context)!.transactionHistory,
              value: '${transactions.length}',
              icon: Icons.receipt_long_rounded,
              color: AppColors.primaryBlue,
            ),
            12.height,
            _buildReportRow(
              context,
              isDark,
              label:
                  '${AppLocalizations.of(context)!.credit} (${AppLocalizations.of(context)!.received})',
              value: 'Rs. ${CurrencyFormatter.format(totalCredit)}',
              icon: Icons.arrow_downward_rounded,
              color: AppColors.neonGreen,
            ),
            12.height,
            _buildReportRow(
              context,
              isDark,
              label:
                  '${AppLocalizations.of(context)!.debit} (${AppLocalizations.of(context)!.issued})',
              value: 'Rs. ${CurrencyFormatter.format(totalDebit)}',
              icon: Icons.arrow_upward_rounded,
              color: AppColors.neonRed,
            ),
            12.height,
            _buildReportRow(
              context,
              isDark,
              label: AppLocalizations.of(context)!.currentBalance,
              value: 'Rs. ${CurrencyFormatter.format(widget.party.balance)}',
              icon: _balanceIcon(widget.party.balance),
              color: _balanceColor(widget.party.balance),
            ),
            24.height,
          ],
        ),
      ),
    );
  }

  Widget _buildReportRow(
    BuildContext context,
    bool isDark, {
    required String label,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : color.withOpacity(0.04),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : color.withOpacity(0.1),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          12.width,
          Expanded(
            child: Text(
              label,
              style: AppStyles.text14PxMedium(
                context,
              ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
            ),
          ),
          Text(
            value,
            style: AppStyles.text14PxBold(context).copyWith(color: color),
          ),
        ],
      ),
    );
  }

  // ──────── PDF Statement ────────

  Future<void> _downloadStatement(BuildContext context) async {
    final state = context.read<TransactionCubit>().state;
    final transactions = state.maybeWhen(
      success: (txs) => txs,
      orElse: () => <TransactionEntity>[],
    );

    final party = widget.party;
    final l10n = AppLocalizations.of(context)!;
    final tables = <PdfTableData>[];

    final data = transactions.map((tx) {
      final date = tx.createdAt != null
          ? DateHelper.format(context, tx.createdAt!)
          : '--';
      final credit = tx.isCredit
          ? CurrencyFormatter.format(tx.amount - (tx.serviceCharge ?? 0))
          : '-';
      final debit = !tx.isCredit ? CurrencyFormatter.format(tx.amount) : '-';
      final payment = tx.paymentMethodLabel ?? tx.paymentMode ?? '-';
      return [date, tx.type, credit, debit, payment];
    }).toList();

    tables.add(
      PdfTableData(
        headers: [l10n.date, l10n.type, l10n.credit, l10n.debit, l10n.payment],
        data: data,
        cellAlignments: {
          0: pw.Alignment.centerLeft,
          1: pw.Alignment.centerLeft,
          2: pw.Alignment.centerRight,
          3: pw.Alignment.centerRight,
          4: pw.Alignment.centerLeft,
        },
      ),
    );

    final subtitle =
        'Phone: ${party.phoneNumber ?? 'N/A'}\nAddress: ${party.address ?? 'N/A'}\nBalance: Rs. ${CurrencyFormatter.format(party.balance)} (${_balanceLabel(party.balance, context)})';

    await PdfReportHelper.downloadReport(
      context,
      title: '${l10n.partyLedger} - ${party.name}',
      subtitle: subtitle,
      tables: tables,
      usePrintPreview: true,
    );
  }

  void _showFilterBottomSheet(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final baseFilter = TransactionFilter(partyId: widget.party.id);
    final cubit = context.read<TransactionCubit>();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => TransactionFilterSheet(
        initialFilter: cubit.currentFilter,
        baseFilter: baseFilter,
        onApply: (filter) {
          final finalFilter = filter.copyWith(partyId: baseFilter.partyId);
          cubit.loadTransactions(filter: finalFilter);
        },
        isDark: isDark,
      ),
    );
  }
}
