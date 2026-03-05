import 'package:freezed_annotation/freezed_annotation.dart';

part 'party_entity.freezed.dart';

@freezed
class PartyEntity with _$PartyEntity {
  const PartyEntity._();
  const factory PartyEntity({
    required String id,
    required String name,
    String? phoneNumber,
    String? address,
    String? taxInfo,
    required double balance,
    required double openingBalance,
    @Default(false) bool isSystem,
    String? organizationId,
  }) = PartyEntityModel;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
