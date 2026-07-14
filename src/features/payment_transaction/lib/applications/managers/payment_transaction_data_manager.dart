import 'package:payment_transaction/applications/data/models/payment_transaction_delete_data.dart';
import 'package:payment_transaction/applications/data/models/payment_transaction_form_data.dart';
import 'package:payment_transaction/constants/payment_transaction_txt_const.dart';
import 'package:payment_transaction/domain/usecases/delete_payment_transaction.dart';
import 'package:payment_transaction/domain/usecases/save_payment_transaction.dart';
import 'package:payment_transaction/domain/usecases/update_payment_transaction.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class PaymentTransactionDataManager {
  final SavePaymentTransaction savePaymentTransaction;
  final UpdatePaymentTransaction updatePaymentTransaction;
  final DeletePaymentTransaction deletePaymentTransaction;

  PaymentTransactionDataManager({
    required this.savePaymentTransaction,
    required this.updatePaymentTransaction,
    required this.deletePaymentTransaction,
  });

  Future<String?> savePaymentTransactionInfo({
    required PaymentTransactionFormData paymentTransactionFormData,
  }) async {
    final Either<IFailure, String> eitherResponse =
        await savePaymentTransaction(
      paymentTransactionFormData,
    );

    return eitherResponse.handleReport(
      successMsg:
          PaymentTransactionTxtConst.paymentTransactionSavedSuccessfully,
    );
  }

  Future<void> updatePaymentTransactionInfo({
    required PaymentTransactionFormData paymentTransactionFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse =
        await updatePaymentTransaction(
      paymentTransactionFormData,
    );

    eitherResponse.handleReport(
      successMsg:
          PaymentTransactionTxtConst.paymentTransactionUpdatedSuccessfully,
    );
  }

  Future<void> deletePaymentTransactionInfo({
    required PaymentTransactionDeleteData paymentTransactionDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse =
        await deletePaymentTransaction(
      paymentTransactionDeleteData,
    );

    eitherResponse.handleReport(
      successMsg:
          PaymentTransactionTxtConst.paymentTransactionDeletedSuccessfully,
    );
  }
}
