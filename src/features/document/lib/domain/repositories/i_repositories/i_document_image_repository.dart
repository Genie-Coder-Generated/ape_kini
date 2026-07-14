import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:document/applications/data/models/document_image_data.dart';

abstract class IDocumentImageRepository {
  Future<Either<IFailure, String>> uploadDocumentImage(
      DocumentImageData documentImageData);
  Future<Either<IFailure, bool>> deleteDocumentImage(String imgUrl);
}
