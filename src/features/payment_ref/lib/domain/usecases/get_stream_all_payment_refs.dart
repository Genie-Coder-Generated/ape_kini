import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:payment_ref/domain/entities/payment_ref_entity.dart';
import 'package:payment_ref/domain/repositories/i_repositories/i_payment_ref_repository.dart';
import 'package:payment_ref/applications/data/models/payment_ref_list_query.dart';

class GetStreamAllPaymentRefs
    implements
        IOptionStreamUseCase<List<PaymentRefEntity>, PaymentRefListQuery> {
  final IPaymentRefRepository _iPaymentRefRepository;

  GetStreamAllPaymentRefs(this._iPaymentRefRepository);

  @override
  Option<Stream<List<PaymentRefEntity>>> call(PaymentRefListQuery params) =>
      _iPaymentRefRepository.getStreamAllPaymentRefs(params);
}
