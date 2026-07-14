import 'package:due/applications/data/models/due_delete_data.dart';
import 'package:due/applications/data/models/due_form_data.dart';
import 'package:due/constants/due_txt_const.dart';
import 'package:due/domain/usecases/delete_due.dart';
import 'package:due/domain/usecases/save_due.dart';
import 'package:due/domain/usecases/update_due.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class DueDataManager {
  final SaveDue saveDue;
  final UpdateDue updateDue;
  final DeleteDue deleteDue;

  DueDataManager({
    required this.saveDue,
    required this.updateDue,
    required this.deleteDue,
  });

  Future<String?> saveDueInfo({
    required DueFormData dueFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveDue(
      dueFormData,
    );

    return eitherResponse.handleReport(
      successMsg: DueTxtConst.dueSavedSuccessfully,
    );
  }

  Future<void> updateDueInfo({
    required DueFormData dueFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateDue(
      dueFormData,
    );

    eitherResponse.handleReport(
      successMsg: DueTxtConst.dueUpdatedSuccessfully,
    );
  }

  Future<void> deleteDueInfo({
    required DueDeleteData dueDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteDue(
      dueDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: DueTxtConst.dueDeletedSuccessfully,
    );
  }
}
