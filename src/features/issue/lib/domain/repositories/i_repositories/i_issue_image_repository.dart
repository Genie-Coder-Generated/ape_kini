import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:issue/applications/data/models/issue_image_data.dart';

abstract class IIssueImageRepository {
  Future<Either<IFailure, String>> uploadIssueImage(
      IssueImageData issueImageData);
  Future<Either<IFailure, bool>> deleteIssueImage(String imgUrl);
}
