import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:payment_ref/applications/data/models/payment_ref_delete_data.dart';
import 'package:payment_ref/domain/repositories/i_repositories/i_payment_ref_repository.dart';

class DeletePaymentRef implements IEitherUseCase<bool, PaymentRefDeleteData> {
  final IPaymentRefRepository _iPaymentRefRepository;

  DeletePaymentRef(this._iPaymentRefRepository);

  @override
  Future<Either<IFailure, bool>> call(PaymentRefDeleteData params) async =>
      _iPaymentRefRepository.deletePaymentRef(params);
}
