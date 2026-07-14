import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:issue/domain/repositories/i_repositories/i_issue_image_repository.dart';

class DeleteIssueImage extends IEitherUseCase<bool, String> {
  final IIssueImageRepository _iIssueImageRepository;

  DeleteIssueImage(this._iIssueImageRepository);

  @override
  Future<Either<IFailure, bool>> call(String params) async =>
      _iIssueImageRepository.deleteIssueImage(params);
}
