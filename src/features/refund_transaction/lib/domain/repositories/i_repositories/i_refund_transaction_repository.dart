import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:refund_transaction/applications/data/models/refund_transaction_form_data.dart';
import 'package:refund_transaction/applications/data/models/refund_transaction_delete_data.dart';
import 'package:refund_transaction/applications/data/models/refund_transaction_list_query.dart';
import 'package:refund_transaction/applications/data/models/refund_transaction_query.dart';

import '../../entities/refund_transaction_entity.dart';

abstract class IRefundTransactionRepository {
  Future<Either<IFailure, String>> saveRefundTransaction(
      RefundTransactionFormData refundTransactionFormData);
  Future<Either<IFailure, bool>> updateRefundTransaction(
      RefundTransactionFormData refundTransactionFormData);
  Future<Either<IFailure, bool>> deleteRefundTransaction(
      RefundTransactionDeleteData refundTransactionDeleteData);
  Future<Either<IFailure, RefundTransactionEntity>> getRefundTransaction(
      RefundTransactionQuery refundTransactionQuery);

  Future<Either<IFailure, List<RefundTransactionEntity>>>
      getAllRefundTransactions(
          RefundTransactionListQuery refundTransactionListQuery);
}
