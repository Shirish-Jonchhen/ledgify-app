import 'package:freezed_annotation/freezed_annotation.dart';

part 'cheque_entity.freezed.dart';

@freezed
class ChequeEntity with _$ChequeEntity {
  const factory ChequeEntity({
    required String id,
    required String transactionId,
    required String chequeNumber,
    required String chequeType, // received or issued
    String? depositedBankId,
    String? issuedBankId,
    required String issueDate,
    String? dueDate,
    required double amount,
    required String status,
    required String transactionType,
    String? partyName,
    String? bankName,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _ChequeEntity;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
