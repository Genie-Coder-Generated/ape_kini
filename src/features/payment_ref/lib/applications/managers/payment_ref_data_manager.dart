import 'package:payment_ref/applications/data/models/payment_ref_delete_data.dart';
import 'package:payment_ref/applications/data/models/payment_ref_form_data.dart';
import 'package:payment_ref/constants/payment_ref_txt_const.dart';
import 'package:payment_ref/domain/usecases/delete_payment_ref.dart';
import 'package:payment_ref/domain/usecases/save_payment_ref.dart';
import 'package:payment_ref/domain/usecases/update_payment_ref.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class PaymentRefDataManager {
  final SavePaymentRef savePaymentRef;
  final UpdatePaymentRef updatePaymentRef;
  final DeletePaymentRef deletePaymentRef;

  PaymentRefDataManager({
    required this.savePaymentRef,
    required this.updatePaymentRef,
    required this.deletePaymentRef,
  });

  Future<String?> savePaymentRefInfo({
    required PaymentRefFormData paymentRefFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await savePaymentRef(
      paymentRefFormData,
    );

    return eitherResponse.handleReport(
      successMsg: PaymentRefTxtConst.paymentRefSavedSuccessfully,
    );
  }

  Future<void> updatePaymentRefInfo({
    required PaymentRefFormData paymentRefFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updatePaymentRef(
      paymentRefFormData,
    );

    eitherResponse.handleReport(
      successMsg: PaymentRefTxtConst.paymentRefUpdatedSuccessfully,
    );
  }

  Future<void> deletePaymentRefInfo({
    required PaymentRefDeleteData paymentRefDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deletePaymentRef(
      paymentRefDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: PaymentRefTxtConst.paymentRefDeletedSuccessfully,
    );
  }
}
