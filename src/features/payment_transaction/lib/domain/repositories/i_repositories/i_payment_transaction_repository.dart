import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:payment_transaction/applications/data/models/payment_transaction_form_data.dart';
import 'package:payment_transaction/applications/data/models/payment_transaction_delete_data.dart';
import 'package:payment_transaction/applications/data/models/payment_transaction_list_query.dart';
import 'package:payment_transaction/applications/data/models/payment_transaction_query.dart';

import '../../entities/payment_transaction_entity.dart';

abstract class IPaymentTransactionRepository {
  Future<Either<IFailure, String>> savePaymentTransaction(
      PaymentTransactionFormData paymentTransactionFormData);
  Future<Either<IFailure, bool>> updatePaymentTransaction(
      PaymentTransactionFormData paymentTransactionFormData);
  Future<Either<IFailure, bool>> deletePaymentTransaction(
      PaymentTransactionDeleteData paymentTransactionDeleteData);
  Future<Either<IFailure, PaymentTransactionEntity>> getPaymentTransaction(
      PaymentTransactionQuery paymentTransactionQuery);

  Option<Stream<List<PaymentTransactionEntity>>>
      getStreamAllPaymentTransactions(
          PaymentTransactionListQuery paymentTransactionListQuery);
}
