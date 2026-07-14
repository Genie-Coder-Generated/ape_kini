import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:re_payment/domain/repositories/i_repositories/i_re_payment_image_repository.dart';

class DeleteRePaymentImage extends IEitherUseCase<bool, String> {
  final IRePaymentImageRepository _iRePaymentImageRepository;

  DeleteRePaymentImage(this._iRePaymentImageRepository);

  @override
  Future<Either<IFailure, bool>> call(String params) async =>
      _iRePaymentImageRepository.deleteRePaymentImage(params);
}
