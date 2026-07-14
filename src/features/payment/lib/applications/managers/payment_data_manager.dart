import 'package:payment/applications/data/models/payment_delete_data.dart';
import 'package:payment/applications/data/models/payment_form_data.dart';
import 'package:payment/constants/payment_txt_const.dart';
import 'package:payment/domain/usecases/delete_payment.dart';
import 'package:payment/domain/usecases/save_payment.dart';
import 'package:payment/domain/usecases/update_payment.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class PaymentDataManager {
  final SavePayment savePayment;
  final UpdatePayment updatePayment;
  final DeletePayment deletePayment;

  PaymentDataManager({
    required this.savePayment,
    required this.updatePayment,
    required this.deletePayment,
  });

  Future<String?> savePaymentInfo({
    required PaymentFormData paymentFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await savePayment(
      paymentFormData,
    );

    return eitherResponse.handleReport(
      successMsg: PaymentTxtConst.paymentSavedSuccessfully,
    );
  }

  Future<void> updatePaymentInfo({
    required PaymentFormData paymentFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updatePayment(
      paymentFormData,
    );

    eitherResponse.handleReport(
      successMsg: PaymentTxtConst.paymentUpdatedSuccessfully,
    );
  }

  Future<void> deletePaymentInfo({
    required PaymentDeleteData paymentDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deletePayment(
      paymentDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: PaymentTxtConst.paymentDeletedSuccessfully,
    );
  }
}
