import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:issue/issue.dart';

// Auto generate Issue entity from json and to json
part 'issue_attachment_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class IssueAttachmentEntity extends Equatable {
  // todo! create your required fields

  final String? fileUrl;

  final String? fileType;

  final DateTime? uploadedAt;

  const IssueAttachmentEntity({
    this.fileUrl,
    this.fileType,
    this.uploadedAt,
  });

  IssueAttachmentEntity copyWith({
    String? fileUrl,
    String? fileType,
    DateTime? uploadedAt,
  }) {
    return IssueAttachmentEntity(
      fileUrl: fileUrl ?? this.fileUrl,
      fileType: fileType ?? this.fileType,
      uploadedAt: uploadedAt ?? this.uploadedAt,
    );
  }

  IssueAttachmentEntity copyWithImageInfo({
    required IssueAttachmentEntity entity,
    FileResponseEntity? fileResponseEntity,
  }) {
    return entity.copyWith(
      fileUrl: fileResponseEntity?.imgUrl,
    );
  }

  factory IssueAttachmentEntity.fromJson(Map<String, dynamic> json) =>
      _$IssueAttachmentEntityFromJson(json);

  Map<String, dynamic> toJson() => _$IssueAttachmentEntityToJson(this);

  @override
  List<Object?> get props => [
        fileUrl,
        fileType,
        uploadedAt,
      ];
}
