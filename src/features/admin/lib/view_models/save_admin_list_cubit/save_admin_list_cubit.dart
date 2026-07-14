import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:admin/admin.dart';
import 'package:admin/applications/managers/admin_data_manager.dart';
import 'package:admin/domain/entities/admin_entity.dart';
import 'package:admin/applications/data/models/admin_form_data.dart';

// Admin save list item state
part 'save_admin_list_state.dart';

// Start Admin Save List Item Cubit from here
class SaveAdminListCubit extends Cubit<SaveAdminListState> {
  SaveAdminListCubit({
    required this.adminDataManager,
  }) : super(SaveAdminListInitial());

  final AdminDataManager adminDataManager;

  Future<void> saveAdmins({required List<AdminEntity> admins}) async {
    emit(AdminListSaving());

    for (var adminEntity in admins) {
      emit(AdminSaving());

      final AdminFormData adminFormData = AdminFormData(
        adminEntity: adminEntity,
      );

      adminDataManager.saveAdminInfo(adminFormData: adminFormData);
    }

    emit(AdminListSaved());
  }
}
