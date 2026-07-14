import 'package:shift/applications/data/models/shift_delete_data.dart';
import 'package:shift/applications/data/models/shift_form_data.dart';
import 'package:shift/constants/shift_txt_const.dart';
import 'package:shift/domain/usecases/delete_shift.dart';
import 'package:shift/domain/usecases/save_shift.dart';
import 'package:shift/domain/usecases/update_shift.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class ShiftDataManager {
  final SaveShift saveShift;
  final UpdateShift updateShift;
  final DeleteShift deleteShift;

  ShiftDataManager({
    required this.saveShift,
    required this.updateShift,
    required this.deleteShift,
  });

  Future<String?> saveShiftInfo({
    required ShiftFormData shiftFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveShift(
      shiftFormData,
    );

    return eitherResponse.handleReport(
      successMsg: ShiftTxtConst.shiftSavedSuccessfully,
    );
  }

  Future<void> updateShiftInfo({
    required ShiftFormData shiftFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateShift(
      shiftFormData,
    );

    eitherResponse.handleReport(
      successMsg: ShiftTxtConst.shiftUpdatedSuccessfully,
    );
  }

  Future<void> deleteShiftInfo({
    required ShiftDeleteData shiftDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteShift(
      shiftDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: ShiftTxtConst.shiftDeletedSuccessfully,
    );
  }
}
