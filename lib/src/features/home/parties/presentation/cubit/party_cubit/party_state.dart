import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/entities/party_entity.dart';

part 'party_state.freezed.dart';

@freezed
class PartyState with _$PartyState {
  const PartyState._();
  const factory PartyState.initial() = PartyStateInitial;
  const factory PartyState.loading() = PartyStateLoading;
  const factory PartyState.success({required List<PartyEntity> parties}) =
      PartyStateSuccess;
  const factory PartyState.failure({required String message}) = PartyStateFailure;
}
