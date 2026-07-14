import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:payment_transaction/applications/data/models/payment_transaction_form_data.dart';
import 'package:payment_transaction/domain/repositories/i_repositories/i_payment_transaction_repository.dart';

class UpdatePaymentTransaction
    implements IEitherUseCase<bool, PaymentTransactionFormData> {
  final IPaymentTransactionRepository _iPaymentTransactionRepository;

  UpdatePaymentTransaction(this._iPaymentTransactionRepository);

  @override
  Future<Either<IFailure, bool>> call(
          PaymentTransactionFormData params) async =>
      _iPaymentTransactionRepository.updatePaymentTransaction(params);
}
