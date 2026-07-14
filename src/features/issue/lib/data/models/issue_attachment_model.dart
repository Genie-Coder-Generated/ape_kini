import 'package:json_annotation/json_annotation.dart';
import 'package:issue/domain/entities/issue_attachment_entity.dart';
// import 'package:issue/issue.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Issue entity from json and to json
part 'issue_attachment_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class IssueAttachmentModel extends IssueAttachmentEntity {
  const IssueAttachmentModel({
    super.fileUrl,
    super.fileType,
    super.uploadedAt,
  });

  factory IssueAttachmentModel.fromJson(Map<String, dynamic> json) =>
      _$IssueAttachmentModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$IssueAttachmentModelToJson(this);
}
