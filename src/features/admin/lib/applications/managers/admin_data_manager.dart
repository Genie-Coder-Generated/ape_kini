import 'package:admin/applications/data/models/admin_delete_data.dart';
import 'package:admin/applications/data/models/admin_form_data.dart';
import 'package:admin/constants/admin_txt_const.dart';
import 'package:admin/domain/usecases/delete_admin.dart';
import 'package:admin/domain/usecases/save_admin.dart';
import 'package:admin/domain/usecases/update_admin.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class AdminDataManager {
  final SaveAdmin saveAdmin;
  final UpdateAdmin updateAdmin;
  final DeleteAdmin deleteAdmin;

  AdminDataManager({
    required this.saveAdmin,
    required this.updateAdmin,
    required this.deleteAdmin,
  });

  Future<String?> saveAdminInfo({
    required AdminFormData adminFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveAdmin(
      adminFormData,
    );

    return eitherResponse.handleReport(
      successMsg: AdminTxtConst.adminSavedSuccessfully,
    );
  }

  Future<void> updateAdminInfo({
    required AdminFormData adminFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateAdmin(
      adminFormData,
    );

    eitherResponse.handleReport(
      successMsg: AdminTxtConst.adminUpdatedSuccessfully,
    );
  }

  Future<void> deleteAdminInfo({
    required AdminDeleteData adminDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteAdmin(
      adminDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: AdminTxtConst.adminDeletedSuccessfully,
    );
  }
}
