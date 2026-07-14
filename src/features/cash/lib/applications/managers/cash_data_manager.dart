import 'package:cash/applications/data/models/cash_delete_data.dart';
import 'package:cash/applications/data/models/cash_form_data.dart';
import 'package:cash/constants/cash_txt_const.dart';
import 'package:cash/domain/usecases/delete_cash.dart';
import 'package:cash/domain/usecases/save_cash.dart';
import 'package:cash/domain/usecases/update_cash.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class CashDataManager {
  final SaveCash saveCash;
  final UpdateCash updateCash;
  final DeleteCash deleteCash;

  CashDataManager({
    required this.saveCash,
    required this.updateCash,
    required this.deleteCash,
  });

  Future<String?> saveCashInfo({
    required CashFormData cashFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveCash(
      cashFormData,
    );

    return eitherResponse.handleReport(
      successMsg: CashTxtConst.cashSavedSuccessfully,
    );
  }

  Future<void> updateCashInfo({
    required CashFormData cashFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateCash(
      cashFormData,
    );

    eitherResponse.handleReport(
      successMsg: CashTxtConst.cashUpdatedSuccessfully,
    );
  }

  Future<void> deleteCashInfo({
    required CashDeleteData cashDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteCash(
      cashDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: CashTxtConst.cashDeletedSuccessfully,
    );
  }
}
