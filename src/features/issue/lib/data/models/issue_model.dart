import 'package:issue/data/enums/issue_type.dart';

import 'package:issue/data/enums/issue_priority.dart';

import 'package:issue/data/enums/issue_status.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:issue/domain/entities/issue_entity.dart';
// import 'package:issue/issue.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Issue entity from json and to json
part 'issue_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class IssueModel extends IssueEntity {
  const IssueModel({
    super.id,
    super.screenshotUrl,
    super.resolvedAt,
    super.createdAt,
    super.reporter,
    super.assignedTo,
    super.issueType,
    super.priority,
    super.status,
    super.description,
  });

  factory IssueModel.fromJson(Map<String, dynamic> json) =>
      _$IssueModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$IssueModelToJson(this);
}
