import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:re_payment/applications/data/models/re_payment_image_data.dart';

abstract class IRePaymentImageRepository {
  Future<Either<IFailure, String>> uploadRePaymentImage(
      RePaymentImageData rePaymentImageData);
  Future<Either<IFailure, bool>> deleteRePaymentImage(String imgUrl);
}
