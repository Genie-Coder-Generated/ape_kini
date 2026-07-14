import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:rider/applications/data/models/rider_image_data.dart';

abstract class IRiderImageRepository {
  Future<Either<IFailure, String>> uploadRiderImage(
      RiderImageData riderImageData);
  Future<Either<IFailure, bool>> deleteRiderImage(String imgUrl);
}
