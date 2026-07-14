import 'package:unit/applications/data/models/unit_delete_data.dart';
import 'package:unit/applications/data/models/unit_form_data.dart';
import 'package:unit/constants/unit_txt_const.dart';
import 'package:unit/domain/usecases/delete_unit.dart';
import 'package:unit/domain/usecases/save_unit.dart';
import 'package:unit/domain/usecases/update_unit.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class UnitDataManager {
  final SaveUnit saveUnit;
  final UpdateUnit updateUnit;
  final DeleteUnit deleteUnit;

  UnitDataManager({
    required this.saveUnit,
    required this.updateUnit,
    required this.deleteUnit,
  });

  Future<String?> saveUnitInfo({
    required UnitFormData unitFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveUnit(
      unitFormData,
    );

    return eitherResponse.handleReport(
      successMsg: UnitTxtConst.unitSavedSuccessfully,
    );
  }

  Future<void> updateUnitInfo({
    required UnitFormData unitFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateUnit(
      unitFormData,
    );

    eitherResponse.handleReport(
      successMsg: UnitTxtConst.unitUpdatedSuccessfully,
    );
  }

  Future<void> deleteUnitInfo({
    required UnitDeleteData unitDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteUnit(
      unitDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: UnitTxtConst.unitDeletedSuccessfully,
    );
  }
}
