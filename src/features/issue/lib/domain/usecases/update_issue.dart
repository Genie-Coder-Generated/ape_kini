import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:issue/applications/data/models/issue_form_data.dart';
import 'package:issue/domain/repositories/i_repositories/i_issue_repository.dart';

class UpdateIssue implements IEitherUseCase<bool, IssueFormData> {
  final IIssueRepository _iIssueRepository;

  UpdateIssue(this._iIssueRepository);

  @override
  Future<Either<IFailure, bool>> call(IssueFormData params) async =>
      _iIssueRepository.updateIssue(params);
}
