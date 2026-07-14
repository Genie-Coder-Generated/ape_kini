import 'package:earning/applications/data/models/earning_delete_data.dart';
import 'package:earning/applications/data/models/earning_form_data.dart';
import 'package:earning/constants/earning_txt_const.dart';
import 'package:earning/domain/usecases/delete_earning.dart';
import 'package:earning/domain/usecases/save_earning.dart';
import 'package:earning/domain/usecases/update_earning.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class EarningDataManager {
  final SaveEarning saveEarning;
  final UpdateEarning updateEarning;
  final DeleteEarning deleteEarning;

  EarningDataManager({
    required this.saveEarning,
    required this.updateEarning,
    required this.deleteEarning,
  });

  Future<String?> saveEarningInfo({
    required EarningFormData earningFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveEarning(
      earningFormData,
    );

    return eitherResponse.handleReport(
      successMsg: EarningTxtConst.earningSavedSuccessfully,
    );
  }

  Future<void> updateEarningInfo({
    required EarningFormData earningFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateEarning(
      earningFormData,
    );

    eitherResponse.handleReport(
      successMsg: EarningTxtConst.earningUpdatedSuccessfully,
    );
  }

  Future<void> deleteEarningInfo({
    required EarningDeleteData earningDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteEarning(
      earningDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: EarningTxtConst.earningDeletedSuccessfully,
    );
  }
}
