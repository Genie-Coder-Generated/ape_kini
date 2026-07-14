import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:issue/domain/entities/issue_entity.dart';
import 'package:issue/domain/repositories/i_repositories/i_issue_repository.dart';
import 'package:issue/applications/data/models/issue_query.dart';

class GetIssue implements IEitherUseCase<IssueEntity, IssueQuery> {
  final IIssueRepository _iIssueRepository;

  GetIssue(this._iIssueRepository);

  @override
  Future<Either<IFailure, IssueEntity>> call(IssueQuery params) async =>
      _iIssueRepository.getIssue(params);
}
