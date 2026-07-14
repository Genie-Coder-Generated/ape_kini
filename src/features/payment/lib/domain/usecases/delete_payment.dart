import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:payment/applications/data/models/payment_delete_data.dart';
import 'package:payment/domain/repositories/i_repositories/i_payment_repository.dart';

class DeletePayment implements IEitherUseCase<bool, PaymentDeleteData> {
  final IPaymentRepository _iPaymentRepository;

  DeletePayment(this._iPaymentRepository);

  @override
  Future<Either<IFailure, bool>> call(PaymentDeleteData params) async =>
      _iPaymentRepository.deletePayment(params);
}
