import 'package:issue/data/models/issue_model.dart';
import 'package:issue/domain/entities/issue_entity.dart';

abstract class IIssueServiceFireStoreDataSource {
  Future<String?> saveIssue({
    required IssueModel issue,
  });

  Future<bool> updateIssue({
    required IssueModel issue,
  });

  Future<bool> deleteIssue({
    required String issueId,
  });

  Future<IssueEntity?> getIssue({
    required String issueId,
  });

  Stream<List<IssueEntity>>? getStreamAllIssues();
}
