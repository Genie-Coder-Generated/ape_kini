import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:issue/applications/data/models/issue_delete_data.dart';
import 'package:issue/domain/repositories/i_repositories/i_issue_repository.dart';

class DeleteIssue implements IEitherUseCase<bool, IssueDeleteData> {
  final IIssueRepository _iIssueRepository;

  DeleteIssue(this._iIssueRepository);

  @override
  Future<Either<IFailure, bool>> call(IssueDeleteData params) async =>
      _iIssueRepository.deleteIssue(params);
}
