import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:staff/applications/data/models/staff_image_data.dart';

abstract class IStaffImageRepository {
  Future<Either<IFailure, String>> uploadStaffImage(
      StaffImageData staffImageData);
  Future<Either<IFailure, bool>> deleteStaffImage(String imgUrl);
}
