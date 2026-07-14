import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:payment_ref/applications/data/models/payment_ref_form_data.dart';
import 'package:payment_ref/applications/data/models/payment_ref_delete_data.dart';
import 'package:payment_ref/applications/data/models/payment_ref_list_query.dart';
import 'package:payment_ref/applications/data/models/payment_ref_query.dart';

import '../../entities/payment_ref_entity.dart';

abstract class IPaymentRefRepository {
  Future<Either<IFailure, String>> savePaymentRef(
      PaymentRefFormData paymentRefFormData);
  Future<Either<IFailure, bool>> updatePaymentRef(
      PaymentRefFormData paymentRefFormData);
  Future<Either<IFailure, bool>> deletePaymentRef(
      PaymentRefDeleteData paymentRefDeleteData);
  Future<Either<IFailure, PaymentRefEntity>> getPaymentRef(
      PaymentRefQuery paymentRefQuery);

  Option<Stream<List<PaymentRefEntity>>> getStreamAllPaymentRefs(
      PaymentRefListQuery paymentRefListQuery);
}
