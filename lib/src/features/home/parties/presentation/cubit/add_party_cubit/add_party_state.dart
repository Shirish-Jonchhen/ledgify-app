import 'package:freezed_annotation/freezed_annotation.dart';

part 'add_party_state.freezed.dart';

@freezed
class AddPartyState with _$AddPartyState {
  const AddPartyState._();
  const factory AddPartyState.initial() = AddPartyStateInitial;
  const factory AddPartyState.loading() = AddPartyStateLoading;
  const factory AddPartyState.success() = AddPartyStateSuccess;
  const factory AddPartyState.failure({required String message}) =
      AddPartyStateFailure;
}
