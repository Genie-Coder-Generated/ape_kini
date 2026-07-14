import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:system_announcement/system_announcement.dart';

// Auto generate SystemAnnouncement entity from json and to json
part 'announcement_attachment_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class AnnouncementAttachmentEntity extends Equatable {
  // todo! create your required fields

  final String? fileUrl;

  final String? fileType;

  final String? fileName;

  const AnnouncementAttachmentEntity({
    this.fileUrl,
    this.fileType,
    this.fileName,
  });

  AnnouncementAttachmentEntity copyWith({
    String? fileUrl,
    String? fileType,
    String? fileName,
  }) {
    return AnnouncementAttachmentEntity(
      fileUrl: fileUrl ?? this.fileUrl,
      fileType: fileType ?? this.fileType,
      fileName: fileName ?? this.fileName,
    );
  }

  AnnouncementAttachmentEntity copyWithImageInfo({
    required AnnouncementAttachmentEntity entity,
    FileResponseEntity? fileResponseEntity,
  }) {
    return entity.copyWith(
      fileUrl: fileResponseEntity?.imgUrl,
    );
  }

  factory AnnouncementAttachmentEntity.fromJson(Map<String, dynamic> json) =>
      _$AnnouncementAttachmentEntityFromJson(json);

  Map<String, dynamic> toJson() => _$AnnouncementAttachmentEntityToJson(this);

  @override
  List<Object?> get props => [
        fileUrl,
        fileType,
        fileName,
      ];
}
