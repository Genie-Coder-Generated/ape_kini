import 'package:re_payment/applications/data/models/re_payment_delete_data.dart';
import 'package:re_payment/applications/data/models/re_payment_form_data.dart';
import 'package:re_payment/constants/re_payment_txt_const.dart';
import 'package:re_payment/domain/usecases/delete_re_payment.dart';
import 'package:re_payment/domain/usecases/save_re_payment.dart';
import 'package:re_payment/domain/usecases/update_re_payment.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class RePaymentDataManager {
  final SaveRePayment saveRePayment;
  final UpdateRePayment updateRePayment;
  final DeleteRePayment deleteRePayment;

  RePaymentDataManager({
    required this.saveRePayment,
    required this.updateRePayment,
    required this.deleteRePayment,
  });

  Future<String?> saveRePaymentInfo({
    required RePaymentFormData rePaymentFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveRePayment(
      rePaymentFormData,
    );

    return eitherResponse.handleReport(
      successMsg: RePaymentTxtConst.rePaymentSavedSuccessfully,
    );
  }

  Future<void> updateRePaymentInfo({
    required RePaymentFormData rePaymentFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateRePayment(
      rePaymentFormData,
    );

    eitherResponse.handleReport(
      successMsg: RePaymentTxtConst.rePaymentUpdatedSuccessfully,
    );
  }

  Future<void> deleteRePaymentInfo({
    required RePaymentDeleteData rePaymentDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteRePayment(
      rePaymentDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: RePaymentTxtConst.rePaymentDeletedSuccessfully,
    );
  }
}
