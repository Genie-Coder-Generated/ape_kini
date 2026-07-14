import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:due/applications/data/models/due_image_data.dart';

abstract class IDueImageRepository {
  Future<Either<IFailure, String>> uploadDueImage(DueImageData dueImageData);
  Future<Either<IFailure, bool>> deleteDueImage(String imgUrl);
}
