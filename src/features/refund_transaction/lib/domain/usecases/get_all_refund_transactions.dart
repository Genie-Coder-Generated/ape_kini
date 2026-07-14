import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';

import '../entities/refund_transaction_entity.dart';
import '../repositories/i_repositories/i_refund_transaction_repository.dart';
import 'package:refund_transaction/applications/data/models/refund_transaction_list_query.dart';

class GetAllRefundTransactions
    implements
        IEitherUseCase<List<RefundTransactionEntity>,
            RefundTransactionListQuery> {
  final IRefundTransactionRepository _iRefundTransactionRepository;

  GetAllRefundTransactions(this._iRefundTransactionRepository);

  @override
  Future<Either<IFailure, List<RefundTransactionEntity>>> call(
          RefundTransactionListQuery params) async =>
      _iRefundTransactionRepository.getAllRefundTransactions(params);
}
