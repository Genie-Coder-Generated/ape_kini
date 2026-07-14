// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'issue_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

IssueEntity _$IssueEntityFromJson(
  Map<String, dynamic> json,
) =>
    IssueEntity(
      id: json['id'] as String?,
      screenshotUrl: json['screenshotUrl'] as String?,
      resolvedAt: json['resolvedAt'] as DateTime?,
      createdAt: json['createdAt'] as DateTime?,
      reporter: json['reporter'] == null
          ? null
          : ProfileEntity.fromJson(
              json['reporter'] as Map<String, dynamic>,
            ),
      assignedTo: json['assignedTo'] == null
          ? null
          : ProfileEntity.fromJson(
              json['assignedTo'] as Map<String, dynamic>,
            ),
      issueType: json['issueType'] as IssueType?,
      priority: json['priority'] as IssuePriority?,
      status: json['status'] as IssueStatus?,
      description: json['description'] as String?,
    );

Map<String, dynamic> _$IssueEntityToJson(
  IssueEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('id', instance.id);

  writeNotNull('screenshotUrl', instance.screenshotUrl);

  writeNotNull('resolvedAt', instance.resolvedAt);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('reporter', instance.reporter);

  writeNotNull('assignedTo', instance.assignedTo);

  writeNotNull('issueType', instance.issueType);

  writeNotNull('priority', instance.priority);

  writeNotNull('status', instance.status);

  writeNotNull('description', instance.description);

  return val;
}
