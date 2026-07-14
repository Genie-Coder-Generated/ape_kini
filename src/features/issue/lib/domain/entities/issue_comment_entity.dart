import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:issue/issue.dart';

import 'package:common/domain/entities/profile_entity.dart';

// Auto generate Issue entity from json and to json
part 'issue_comment_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class IssueCommentEntity extends Equatable {
  // todo! create your required fields

  final String? commentId;

  final DateTime? createdAt;

  final ProfileEntity? author;

  final String? message;

  const IssueCommentEntity({
    this.commentId,
    this.createdAt,
    this.author,
    this.message,
  });

  IssueCommentEntity copyWith({
    String? commentId,
    DateTime? createdAt,
    ProfileEntity? author,
    String? message,
  }) {
    return IssueCommentEntity(
      commentId: commentId ?? this.commentId,
      createdAt: createdAt ?? this.createdAt,
      author: author ?? this.author,
      message: message ?? this.message,
    );
  }

  factory IssueCommentEntity.fromJson(Map<String, dynamic> json) =>
      _$IssueCommentEntityFromJson(json);

  Map<String, dynamic> toJson() => _$IssueCommentEntityToJson(this);

  @override
  List<Object?> get props => [
        commentId,
        createdAt,
        author,
        message,
      ];
}
