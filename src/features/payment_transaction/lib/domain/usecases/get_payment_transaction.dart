import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:payment_transaction/domain/entities/payment_transaction_entity.dart';
import 'package:payment_transaction/domain/repositories/i_repositories/i_payment_transaction_repository.dart';
import 'package:payment_transaction/applications/data/models/payment_transaction_query.dart';

class GetPaymentTransaction
    implements
        IEitherUseCase<PaymentTransactionEntity, PaymentTransactionQuery> {
  final IPaymentTransactionRepository _iPaymentTransactionRepository;

  GetPaymentTransaction(this._iPaymentTransactionRepository);

  @override
  Future<Either<IFailure, PaymentTransactionEntity>> call(
          PaymentTransactionQuery params) async =>
      _iPaymentTransactionRepository.getPaymentTransaction(params);
}
