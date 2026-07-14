import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:re_payment/domain/entities/re_payment_entity.dart';
import 'package:re_payment/domain/repositories/i_repositories/i_re_payment_repository.dart';
import 'package:re_payment/applications/data/models/re_payment_query.dart';

class GetRePayment implements IEitherUseCase<RePaymentEntity, RePaymentQuery> {
  final IRePaymentRepository _iRePaymentRepository;

  GetRePayment(this._iRePaymentRepository);

  @override
  Future<Either<IFailure, RePaymentEntity>> call(RePaymentQuery params) async =>
      _iRePaymentRepository.getRePayment(params);
}
