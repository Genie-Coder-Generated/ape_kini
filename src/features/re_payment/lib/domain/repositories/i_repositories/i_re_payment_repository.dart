import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:re_payment/applications/data/models/re_payment_form_data.dart';
import 'package:re_payment/applications/data/models/re_payment_delete_data.dart';
import 'package:re_payment/applications/data/models/re_payment_list_query.dart';
import 'package:re_payment/applications/data/models/re_payment_query.dart';

import '../../entities/re_payment_entity.dart';

abstract class IRePaymentRepository {
  Future<Either<IFailure, String>> saveRePayment(
      RePaymentFormData rePaymentFormData);
  Future<Either<IFailure, bool>> updateRePayment(
      RePaymentFormData rePaymentFormData);
  Future<Either<IFailure, bool>> deleteRePayment(
      RePaymentDeleteData rePaymentDeleteData);
  Future<Either<IFailure, RePaymentEntity>> getRePayment(
      RePaymentQuery rePaymentQuery);

  Option<Stream<List<RePaymentEntity>>> getStreamAllRePayments(
      RePaymentListQuery rePaymentListQuery);
}
