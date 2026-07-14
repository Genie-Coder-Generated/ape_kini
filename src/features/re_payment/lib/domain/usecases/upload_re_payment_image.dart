import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:re_payment/applications/data/models/re_payment_image_data.dart';

import '../repositories/i_repositories/i_re_payment_image_repository.dart';

class UploadRePaymentImage extends IEitherUseCase<String, RePaymentImageData> {
  final IRePaymentImageRepository _iRePaymentImageRepository;

  UploadRePaymentImage(this._iRePaymentImageRepository);

  @override
  Future<Either<IFailure, String>> call(RePaymentImageData params) async =>
      _iRePaymentImageRepository.uploadRePaymentImage(params);
}
