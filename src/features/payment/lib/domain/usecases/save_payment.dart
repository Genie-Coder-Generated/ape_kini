import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:payment/applications/data/models/payment_form_data.dart';
import 'package:payment/domain/repositories/i_repositories/i_payment_repository.dart';

class SavePayment implements IEitherUseCase<String, PaymentFormData> {
  final IPaymentRepository _iPaymentRepository;

  SavePayment(this._iPaymentRepository);

  @override
  Future<Either<IFailure, String>> call(PaymentFormData params) async =>
      _iPaymentRepository.savePayment(params);
}
