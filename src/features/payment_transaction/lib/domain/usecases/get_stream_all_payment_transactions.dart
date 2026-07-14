import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:payment_transaction/domain/entities/payment_transaction_entity.dart';
import 'package:payment_transaction/domain/repositories/i_repositories/i_payment_transaction_repository.dart';
import 'package:payment_transaction/applications/data/models/payment_transaction_list_query.dart';

class GetStreamAllPaymentTransactions
    implements
        IOptionStreamUseCase<List<PaymentTransactionEntity>,
            PaymentTransactionListQuery> {
  final IPaymentTransactionRepository _iPaymentTransactionRepository;

  GetStreamAllPaymentTransactions(this._iPaymentTransactionRepository);

  @override
  Option<Stream<List<PaymentTransactionEntity>>> call(
          PaymentTransactionListQuery params) =>
      _iPaymentTransactionRepository.getStreamAllPaymentTransactions(params);
}
