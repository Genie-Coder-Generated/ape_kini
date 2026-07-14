import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:payment/applications/data/models/payment_form_data.dart';
import 'package:payment/applications/data/models/payment_delete_data.dart';
import 'package:payment/applications/data/models/payment_list_query.dart';
import 'package:payment/applications/data/models/payment_query.dart';

import '../../entities/payment_entity.dart';

abstract class IPaymentRepository {
  Future<Either<IFailure, String>> savePayment(PaymentFormData paymentFormData);
  Future<Either<IFailure, bool>> updatePayment(PaymentFormData paymentFormData);
  Future<Either<IFailure, bool>> deletePayment(
      PaymentDeleteData paymentDeleteData);
  Future<Either<IFailure, PaymentEntity>> getPayment(PaymentQuery paymentQuery);

  Option<Stream<List<PaymentEntity>>> getStreamAllPayments(
      PaymentListQuery paymentListQuery);
}
