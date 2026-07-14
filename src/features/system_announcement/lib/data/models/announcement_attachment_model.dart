import 'package:json_annotation/json_annotation.dart';
import 'package:system_announcement/domain/entities/announcement_attachment_entity.dart';
// import 'package:system_announcement/system_announcement.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate SystemAnnouncement entity from json and to json
part 'announcement_attachment_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class AnnouncementAttachmentModel extends AnnouncementAttachmentEntity {
  const AnnouncementAttachmentModel({
    super.fileUrl,
    super.fileType,
    super.fileName,
  });

  factory AnnouncementAttachmentModel.fromJson(Map<String, dynamic> json) =>
      _$AnnouncementAttachmentModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$AnnouncementAttachmentModelToJson(this);
}
