import 'package:issue/data/models/issue_model.dart';
import 'package:issue/domain/entities/issue_entity.dart';

extension IssueModelToEntity on IssueModel {
  IssueEntity toEntity() {
    return IssueEntity(
        id: id,
        screenshotUrl: screenshotUrl,
        resolvedAt: resolvedAt,
        createdAt: createdAt,
        reporter: reporter,
        assignedTo: assignedTo,
        issueType: issueType,
        priority: priority,
        status: status,
        description: description);
  }
}

extension IssueEntityToModel on IssueEntity {
  IssueModel toModel() {
    return IssueModel(
        id: id,
        screenshotUrl: screenshotUrl,
        resolvedAt: resolvedAt,
        createdAt: createdAt,
        reporter: reporter,
        assignedTo: assignedTo,
        issueType: issueType,
        priority: priority,
        status: status,
        description: description);
  }
}
