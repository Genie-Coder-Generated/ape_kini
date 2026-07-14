import 'package:refund_transaction/applications/data/models/refund_transaction_delete_data.dart';
import 'package:refund_transaction/applications/data/models/refund_transaction_form_data.dart';
import 'package:refund_transaction/constants/refund_transaction_txt_const.dart';
import 'package:refund_transaction/domain/usecases/delete_refund_transaction.dart';
import 'package:refund_transaction/domain/usecases/save_refund_transaction.dart';
import 'package:refund_transaction/domain/usecases/update_refund_transaction.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class RefundTransactionDataManager {
  final SaveRefundTransaction saveRefundTransaction;
  final UpdateRefundTransaction updateRefundTransaction;
  final DeleteRefundTransaction deleteRefundTransaction;

  RefundTransactionDataManager({
    required this.saveRefundTransaction,
    required this.updateRefundTransaction,
    required this.deleteRefundTransaction,
  });

  Future<String?> saveRefundTransactionInfo({
    required RefundTransactionFormData refundTransactionFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveRefundTransaction(
      refundTransactionFormData,
    );

    return eitherResponse.handleReport(
      successMsg: RefundTransactionTxtConst.refundTransactionSavedSuccessfully,
    );
  }

  Future<void> updateRefundTransactionInfo({
    required RefundTransactionFormData refundTransactionFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateRefundTransaction(
      refundTransactionFormData,
    );

    eitherResponse.handleReport(
      successMsg:
          RefundTransactionTxtConst.refundTransactionUpdatedSuccessfully,
    );
  }

  Future<void> deleteRefundTransactionInfo({
    required RefundTransactionDeleteData refundTransactionDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteRefundTransaction(
      refundTransactionDeleteData,
    );

    eitherResponse.handleReport(
      successMsg:
          RefundTransactionTxtConst.refundTransactionDeletedSuccessfully,
    );
  }
}
