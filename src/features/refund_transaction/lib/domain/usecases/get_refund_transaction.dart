import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:refund_transaction/domain/entities/refund_transaction_entity.dart';
import 'package:refund_transaction/domain/repositories/i_repositories/i_refund_transaction_repository.dart';
import 'package:refund_transaction/applications/data/models/refund_transaction_query.dart';

class GetRefundTransaction
    implements IEitherUseCase<RefundTransactionEntity, RefundTransactionQuery> {
  final IRefundTransactionRepository _iRefundTransactionRepository;

  GetRefundTransaction(this._iRefundTransactionRepository);

  @override
  Future<Either<IFailure, RefundTransactionEntity>> call(
          RefundTransactionQuery params) async =>
      _iRefundTransactionRepository.getRefundTransaction(params);
}
