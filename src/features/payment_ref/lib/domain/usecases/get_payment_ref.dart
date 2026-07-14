import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:payment_ref/domain/entities/payment_ref_entity.dart';
import 'package:payment_ref/domain/repositories/i_repositories/i_payment_ref_repository.dart';
import 'package:payment_ref/applications/data/models/payment_ref_query.dart';

class GetPaymentRef
    implements IEitherUseCase<PaymentRefEntity, PaymentRefQuery> {
  final IPaymentRefRepository _iPaymentRefRepository;

  GetPaymentRef(this._iPaymentRefRepository);

  @override
  Future<Either<IFailure, PaymentRefEntity>> call(
          PaymentRefQuery params) async =>
      _iPaymentRefRepository.getPaymentRef(params);
}
