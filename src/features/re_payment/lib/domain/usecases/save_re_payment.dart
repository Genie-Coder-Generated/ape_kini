import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:re_payment/applications/data/models/re_payment_form_data.dart';
import 'package:re_payment/domain/repositories/i_repositories/i_re_payment_repository.dart';

class SaveRePayment implements IEitherUseCase<String, RePaymentFormData> {
  final IRePaymentRepository _iRePaymentRepository;

  SaveRePayment(this._iRePaymentRepository);

  @override
  Future<Either<IFailure, String>> call(RePaymentFormData params) async =>
      _iRePaymentRepository.saveRePayment(params);
}
