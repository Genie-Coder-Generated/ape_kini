// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'issue_comment_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

IssueCommentEntity _$IssueCommentEntityFromJson(
  Map<String, dynamic> json,
) =>
    IssueCommentEntity(
      commentId: json['commentId'] as String?,
      createdAt: json['createdAt'] as DateTime?,
      author: json['author'] == null
          ? null
          : ProfileEntity.fromJson(
              json['author'] as Map<String, dynamic>,
            ),
      message: json['message'] as String?,
    );

Map<String, dynamic> _$IssueCommentEntityToJson(
  IssueCommentEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('commentId', instance.commentId);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('author', instance.author);

  writeNotNull('message', instance.message);

  return val;
}
