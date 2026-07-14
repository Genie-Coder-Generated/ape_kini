import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:payment_transaction/applications/data/models/payment_transaction_delete_data.dart';
import 'package:payment_transaction/domain/repositories/i_repositories/i_payment_transaction_repository.dart';

class DeletePaymentTransaction
    implements IEitherUseCase<bool, PaymentTransactionDeleteData> {
  final IPaymentTransactionRepository _iPaymentTransactionRepository;

  DeletePaymentTransaction(this._iPaymentTransactionRepository);

  @override
  Future<Either<IFailure, bool>> call(
          PaymentTransactionDeleteData params) async =>
      _iPaymentTransactionRepository.deletePaymentTransaction(params);
}
