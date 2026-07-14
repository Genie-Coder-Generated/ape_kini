import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:payment_ref/applications/data/models/payment_ref_form_data.dart';
import 'package:payment_ref/domain/repositories/i_repositories/i_payment_ref_repository.dart';

class UpdatePaymentRef implements IEitherUseCase<bool, PaymentRefFormData> {
  final IPaymentRefRepository _iPaymentRefRepository;

  UpdatePaymentRef(this._iPaymentRefRepository);

  @override
  Future<Either<IFailure, bool>> call(PaymentRefFormData params) async =>
      _iPaymentRefRepository.updatePaymentRef(params);
}
