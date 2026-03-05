part of 'get_all_organizations_cubit.dart';

@freezed
class GetAllOrganizationsState with _$GetAllOrganizationsState{
  const factory GetAllOrganizationsState.initial() = _Initial;
  const factory GetAllOrganizationsState.loading() = _Loading;
  const factory GetAllOrganizationsState.error({required String message}) = _Error;
  const factory GetAllOrganizationsState.success({required String message, required List<Organization> response}) = _Success;
}