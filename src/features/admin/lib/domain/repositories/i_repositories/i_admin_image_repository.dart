import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:admin/applications/data/models/admin_image_data.dart';

abstract class IAdminImageRepository {
  Future<Either<IFailure, String>> uploadAdminImage(
      AdminImageData adminImageData);
  Future<Either<IFailure, bool>> deleteAdminImage(String imgUrl);
}
