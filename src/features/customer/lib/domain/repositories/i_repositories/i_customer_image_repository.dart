import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:customer/applications/data/models/customer_image_data.dart';

abstract class ICustomerImageRepository {
  Future<Either<IFailure, String>> uploadCustomerImage(
      CustomerImageData customerImageData);
  Future<Either<IFailure, bool>> deleteCustomerImage(String imgUrl);
}
