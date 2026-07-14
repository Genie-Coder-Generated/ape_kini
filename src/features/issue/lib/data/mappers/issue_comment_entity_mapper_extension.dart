import 'package:issue/data/models/issue_comment_model.dart';
import 'package:issue/domain/entities/issue_comment_entity.dart';

extension IssueCommentModelToEntity on IssueCommentModel {
  IssueCommentEntity toEntity() {
    return IssueCommentEntity(
        commentId: commentId,
        createdAt: createdAt,
        author: author,
        message: message);
  }
}

extension IssueCommentEntityToModel on IssueCommentEntity {
  IssueCommentModel toModel() {
    return IssueCommentModel(
        commentId: commentId,
        createdAt: createdAt,
        author: author,
        message: message);
  }
}
