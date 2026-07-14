import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:support_ticket/support_ticket.dart';

// Auto generate SupportTicket entity from json and to json
part 'ticket_attachment_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class TicketAttachmentEntity extends Equatable {
  // todo! create your required fields

  final String? fileUrl;

  final String? fileType;

  final String? fileName;

  const TicketAttachmentEntity({
    this.fileUrl,
    this.fileType,
    this.fileName,
  });

  TicketAttachmentEntity copyWith({
    String? fileUrl,
    String? fileType,
    String? fileName,
  }) {
    return TicketAttachmentEntity(
      fileUrl: fileUrl ?? this.fileUrl,
      fileType: fileType ?? this.fileType,
      fileName: fileName ?? this.fileName,
    );
  }

  TicketAttachmentEntity copyWithImageInfo({
    required TicketAttachmentEntity entity,
    FileResponseEntity? fileResponseEntity,
  }) {
    return entity.copyWith(
      fileUrl: fileResponseEntity?.imgUrl,
    );
  }

  factory TicketAttachmentEntity.fromJson(Map<String, dynamic> json) =>
      _$TicketAttachmentEntityFromJson(json);

  Map<String, dynamic> toJson() => _$TicketAttachmentEntityToJson(this);

  @override
  List<Object?> get props => [
        fileUrl,
        fileType,
        fileName,
      ];
}
