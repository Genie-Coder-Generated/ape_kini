import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:payment/domain/entities/payment_entity.dart';
import 'package:payment/domain/repositories/i_repositories/i_payment_repository.dart';
import 'package:payment/applications/data/models/payment_query.dart';

class GetPayment implements IEitherUseCase<PaymentEntity, PaymentQuery> {
  final IPaymentRepository _iPaymentRepository;

  GetPayment(this._iPaymentRepository);

  @override
  Future<Either<IFailure, PaymentEntity>> call(PaymentQuery params) async =>
      _iPaymentRepository.getPayment(params);
}
