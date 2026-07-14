import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:payment/domain/entities/payment_entity.dart';
import 'package:payment/domain/repositories/i_repositories/i_payment_repository.dart';
import 'package:payment/applications/data/models/payment_list_query.dart';

class GetStreamAllPayments
    implements IOptionStreamUseCase<List<PaymentEntity>, PaymentListQuery> {
  final IPaymentRepository _iPaymentRepository;

  GetStreamAllPayments(this._iPaymentRepository);

  @override
  Option<Stream<List<PaymentEntity>>> call(PaymentListQuery params) =>
      _iPaymentRepository.getStreamAllPayments(params);
}
