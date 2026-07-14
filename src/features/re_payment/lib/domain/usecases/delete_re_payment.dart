import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:re_payment/applications/data/models/re_payment_delete_data.dart';
import 'package:re_payment/domain/repositories/i_repositories/i_re_payment_repository.dart';

class DeleteRePayment implements IEitherUseCase<bool, RePaymentDeleteData> {
  final IRePaymentRepository _iRePaymentRepository;

  DeleteRePayment(this._iRePaymentRepository);

  @override
  Future<Either<IFailure, bool>> call(RePaymentDeleteData params) async =>
      _iRePaymentRepository.deleteRePayment(params);
}
