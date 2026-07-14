import 'package:withdrawal_request/applications/data/models/withdrawal_request_delete_data.dart';
import 'package:withdrawal_request/applications/data/models/withdrawal_request_form_data.dart';
import 'package:withdrawal_request/constants/withdrawal_request_txt_const.dart';
import 'package:withdrawal_request/domain/usecases/delete_withdrawal_request.dart';
import 'package:withdrawal_request/domain/usecases/save_withdrawal_request.dart';
import 'package:withdrawal_request/domain/usecases/update_withdrawal_request.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class WithdrawalRequestDataManager {
  final SaveWithdrawalRequest saveWithdrawalRequest;
  final UpdateWithdrawalRequest updateWithdrawalRequest;
  final DeleteWithdrawalRequest deleteWithdrawalRequest;

  WithdrawalRequestDataManager({
    required this.saveWithdrawalRequest,
    required this.updateWithdrawalRequest,
    required this.deleteWithdrawalRequest,
  });

  Future<String?> saveWithdrawalRequestInfo({
    required WithdrawalRequestFormData withdrawalRequestFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveWithdrawalRequest(
      withdrawalRequestFormData,
    );

    return eitherResponse.handleReport(
      successMsg: WithdrawalRequestTxtConst.withdrawalRequestSavedSuccessfully,
    );
  }

  Future<void> updateWithdrawalRequestInfo({
    required WithdrawalRequestFormData withdrawalRequestFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateWithdrawalRequest(
      withdrawalRequestFormData,
    );

    eitherResponse.handleReport(
      successMsg:
          WithdrawalRequestTxtConst.withdrawalRequestUpdatedSuccessfully,
    );
  }

  Future<void> deleteWithdrawalRequestInfo({
    required WithdrawalRequestDeleteData withdrawalRequestDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteWithdrawalRequest(
      withdrawalRequestDeleteData,
    );

    eitherResponse.handleReport(
      successMsg:
          WithdrawalRequestTxtConst.withdrawalRequestDeletedSuccessfully,
    );
  }
}
