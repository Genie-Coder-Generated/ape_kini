import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:refund_transaction/applications/data/models/refund_transaction_form_data.dart';
import 'package:refund_transaction/domain/repositories/i_repositories/i_refund_transaction_repository.dart';

class UpdateRefundTransaction
    implements IEitherUseCase<bool, RefundTransactionFormData> {
  final IRefundTransactionRepository _iRefundTransactionRepository;

  UpdateRefundTransaction(this._iRefundTransactionRepository);

  @override
  Future<Either<IFailure, bool>> call(RefundTransactionFormData params) async =>
      _iRefundTransactionRepository.updateRefundTransaction(params);
}
