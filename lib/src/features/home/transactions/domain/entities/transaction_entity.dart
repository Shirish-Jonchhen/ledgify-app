import 'dart:typed_data';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'transaction_entity.freezed.dart';

@freezed
class TransactionEntity with _$TransactionEntity {
  const TransactionEntity._();
  const factory TransactionEntity({
    required String id,
    required String type,
    required double amount,
    required double totalAmount,
    String? paymentMode,
    String? paymentMethodLabel,
    String? notes,
    String? partyName,
    DateTime? transactionDate,
    DateTime? createdAt,
    double? additionalCharge,
    double? serviceCharge,
    double? discount,
    double? vat,
    double? paidAmount,
    required bool isCredit,
    Uint8List? photo,
    String? categoryName,
  }) = TransactionEntityModel;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
