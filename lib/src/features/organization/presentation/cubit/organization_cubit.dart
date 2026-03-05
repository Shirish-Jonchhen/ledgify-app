import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/helper/storage_helper.dart';
import '../../../../core/helper/database_helper.dart';
import 'organization_state.dart';

@injectable
class OrganizationCubit extends Cubit<OrganizationState> {
  OrganizationCubit() : super(OrganizationInitial());

  Future<void> loadOrganization() async {
    final orgId = await StorageHelper.getCompanyId;
    if (orgId == null) return;
    final rows = await DatabaseHelper.query(
      'organizations',
      where: 'id = ?',
      whereArgs: [orgId],
    );
    if (rows.isNotEmpty) {
      emit(
        OrganizationState(
          name: rows.first['name']?.toString() ?? 'Organization',
        ),
      );
    }
  }

  void updateName(String newName) {
    emit(OrganizationState(name: newName));
  }
}
