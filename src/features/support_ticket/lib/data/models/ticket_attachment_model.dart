import 'package:json_annotation/json_annotation.dart';
import 'package:support_ticket/domain/entities/ticket_attachment_entity.dart';
// import 'package:support_ticket/support_ticket.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate SupportTicket entity from json and to json
part 'ticket_attachment_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class TicketAttachmentModel extends TicketAttachmentEntity {
  const TicketAttachmentModel({
    super.fileUrl,
    super.fileType,
    super.fileName,
  });

  factory TicketAttachmentModel.fromJson(Map<String, dynamic> json) =>
      _$TicketAttachmentModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$TicketAttachmentModelToJson(this);
}
