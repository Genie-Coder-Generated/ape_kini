import 'package:issue/data/enums/issue_type.dart';

import 'package:issue/data/enums/issue_priority.dart';

import 'package:issue/data/enums/issue_status.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:issue/issue.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

// Auto generate Issue entity from json and to json
part 'issue_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class IssueEntity extends Equatable {
  // todo! create your required fields

  final String? id;

  final String? screenshotUrl;

  final DateTime? resolvedAt;

  final DateTime? createdAt;

  final ProfileEntity? reporter;

  final ProfileEntity? assignedTo;

  final IssueType? issueType;

  final IssuePriority? priority;

  final IssueStatus? status;

  final String? description;

  const IssueEntity({
    this.id,
    this.screenshotUrl,
    this.resolvedAt,
    this.createdAt,
    this.reporter,
    this.assignedTo,
    this.issueType,
    this.priority,
    this.status,
    this.description,
  });

  IssueEntity copyWith({
    String? id,
    String? screenshotUrl,
    DateTime? resolvedAt,
    DateTime? createdAt,
    ProfileEntity? reporter,
    ProfileEntity? assignedTo,
    IssueType? issueType,
    IssuePriority? priority,
    IssueStatus? status,
    String? description,
  }) {
    return IssueEntity(
      id: id ?? this.id,
      screenshotUrl: screenshotUrl ?? this.screenshotUrl,
      resolvedAt: resolvedAt ?? this.resolvedAt,
      createdAt: createdAt ?? this.createdAt,
      reporter: reporter ?? this.reporter,
      assignedTo: assignedTo ?? this.assignedTo,
      issueType: issueType ?? this.issueType,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      description: description ?? this.description,
    );
  }

  IssueEntity copyWithImageInfo({
    required IssueEntity entity,
    FileResponseEntity? fileResponseEntity,
  }) {
    return entity.copyWith(
      id: fileResponseEntity?.fileName,
      screenshotUrl: fileResponseEntity?.imgUrl,
    );
  }

  factory IssueEntity.fromJson(Map<String, dynamic> json) =>
      _$IssueEntityFromJson(json);

  Map<String, dynamic> toJson() => _$IssueEntityToJson(this);

  @override
  List<Object?> get props => [
        id,
        screenshotUrl,
        resolvedAt,
        createdAt,
        reporter,
        assignedTo,
        issueType,
        priority,
        status,
        description,
      ];
}
