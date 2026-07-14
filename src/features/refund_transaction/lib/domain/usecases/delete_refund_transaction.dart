import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:refund_transaction/applications/data/models/refund_transaction_delete_data.dart';
import 'package:refund_transaction/domain/repositories/i_repositories/i_refund_transaction_repository.dart';

class DeleteRefundTransaction
    implements IEitherUseCase<bool, RefundTransactionDeleteData> {
  final IRefundTransactionRepository _iRefundTransactionRepository;

  DeleteRefundTransaction(this._iRefundTransactionRepository);

  @override
  Future<Either<IFailure, bool>> call(
          RefundTransactionDeleteData params) async =>
      _iRefundTransactionRepository.deleteRefundTransaction(params);
}
