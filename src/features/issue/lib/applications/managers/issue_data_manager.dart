import 'package:issue/applications/data/models/issue_delete_data.dart';
import 'package:issue/applications/data/models/issue_form_data.dart';
import 'package:issue/constants/issue_txt_const.dart';
import 'package:issue/domain/usecases/delete_issue.dart';
import 'package:issue/domain/usecases/save_issue.dart';
import 'package:issue/domain/usecases/update_issue.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class IssueDataManager {
  final SaveIssue saveIssue;
  final UpdateIssue updateIssue;
  final DeleteIssue deleteIssue;

  IssueDataManager({
    required this.saveIssue,
    required this.updateIssue,
    required this.deleteIssue,
  });

  Future<String?> saveIssueInfo({
    required IssueFormData issueFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveIssue(
      issueFormData,
    );

    return eitherResponse.handleReport(
      successMsg: IssueTxtConst.issueSavedSuccessfully,
    );
  }

  Future<void> updateIssueInfo({
    required IssueFormData issueFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateIssue(
      issueFormData,
    );

    eitherResponse.handleReport(
      successMsg: IssueTxtConst.issueUpdatedSuccessfully,
    );
  }

  Future<void> deleteIssueInfo({
    required IssueDeleteData issueDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteIssue(
      issueDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: IssueTxtConst.issueDeletedSuccessfully,
    );
  }
}
