import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:issue/domain/entities/issue_entity.dart';
import 'package:issue/domain/repositories/i_repositories/i_issue_repository.dart';
import 'package:issue/applications/data/models/issue_list_query.dart';

class GetStreamAllIssues
    implements IOptionStreamUseCase<List<IssueEntity>, IssueListQuery> {
  final IIssueRepository _iIssueRepository;

  GetStreamAllIssues(this._iIssueRepository);

  @override
  Option<Stream<List<IssueEntity>>> call(IssueListQuery params) =>
      _iIssueRepository.getStreamAllIssues(params);
}
