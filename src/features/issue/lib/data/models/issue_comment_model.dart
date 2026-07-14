import 'package:json_annotation/json_annotation.dart';
import 'package:issue/domain/entities/issue_comment_entity.dart';
// import 'package:issue/issue.dart';

import 'package:common/domain/entities/profile_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Issue entity from json and to json
part 'issue_comment_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class IssueCommentModel extends IssueCommentEntity {
  const IssueCommentModel({
    super.commentId,
    super.createdAt,
    super.author,
    super.message,
  });

  factory IssueCommentModel.fromJson(Map<String, dynamic> json) =>
      _$IssueCommentModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$IssueCommentModelToJson(this);
}
