import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:issue/applications/data/models/issue_image_data.dart';

import '../repositories/i_repositories/i_issue_image_repository.dart';

class UploadIssueImage extends IEitherUseCase<String, IssueImageData> {
  final IIssueImageRepository _iIssueImageRepository;

  UploadIssueImage(this._iIssueImageRepository);

  @override
  Future<Either<IFailure, String>> call(IssueImageData params) async =>
      _iIssueImageRepository.uploadIssueImage(params);
}
