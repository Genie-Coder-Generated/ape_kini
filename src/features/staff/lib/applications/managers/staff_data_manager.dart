import 'package:staff/applications/data/models/staff_delete_data.dart';
import 'package:staff/applications/data/models/staff_form_data.dart';
import 'package:staff/constants/staff_txt_const.dart';
import 'package:staff/domain/usecases/delete_staff.dart';
import 'package:staff/domain/usecases/save_staff.dart';
import 'package:staff/domain/usecases/update_staff.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class StaffDataManager {
  final SaveStaff saveStaff;
  final UpdateStaff updateStaff;
  final DeleteStaff deleteStaff;

  StaffDataManager({
    required this.saveStaff,
    required this.updateStaff,
    required this.deleteStaff,
  });

  Future<String?> saveStaffInfo({
    required StaffFormData staffFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveStaff(
      staffFormData,
    );

    return eitherResponse.handleReport(
      successMsg: StaffTxtConst.staffSavedSuccessfully,
    );
  }

  Future<void> updateStaffInfo({
    required StaffFormData staffFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateStaff(
      staffFormData,
    );

    eitherResponse.handleReport(
      successMsg: StaffTxtConst.staffUpdatedSuccessfully,
    );
  }

  Future<void> deleteStaffInfo({
    required StaffDeleteData staffDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteStaff(
      staffDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: StaffTxtConst.staffDeletedSuccessfully,
    );
  }
}
