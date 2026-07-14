import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:re_payment/domain/entities/re_payment_entity.dart';
import 'package:re_payment/domain/repositories/i_repositories/i_re_payment_repository.dart';
import 'package:re_payment/applications/data/models/re_payment_list_query.dart';

class GetStreamAllRePayments
    implements IOptionStreamUseCase<List<RePaymentEntity>, RePaymentListQuery> {
  final IRePaymentRepository _iRePaymentRepository;

  GetStreamAllRePayments(this._iRePaymentRepository);

  @override
  Option<Stream<List<RePaymentEntity>>> call(RePaymentListQuery params) =>
      _iRePaymentRepository.getStreamAllRePayments(params);
}
