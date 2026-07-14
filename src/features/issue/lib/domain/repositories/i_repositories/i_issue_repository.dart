import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:issue/applications/data/models/issue_form_data.dart';
import 'package:issue/applications/data/models/issue_delete_data.dart';
import 'package:issue/applications/data/models/issue_list_query.dart';
import 'package:issue/applications/data/models/issue_query.dart';

import '../../entities/issue_entity.dart';

abstract class IIssueRepository {
  Future<Either<IFailure, String>> saveIssue(IssueFormData issueFormData);
  Future<Either<IFailure, bool>> updateIssue(IssueFormData issueFormData);
  Future<Either<IFailure, bool>> deleteIssue(IssueDeleteData issueDeleteData);
  Future<Either<IFailure, IssueEntity>> getIssue(IssueQuery issueQuery);

  Option<Stream<List<IssueEntity>>> getStreamAllIssues(
      IssueListQuery issueListQuery);
}
