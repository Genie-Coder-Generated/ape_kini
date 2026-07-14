import 'package:json_annotation/json_annotation.dart';
import 'package:support_ticket/domain/entities/ticket_response_entity.dart';
// import 'package:support_ticket/support_ticket.dart';

import 'package:common/domain/entities/profile_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate SupportTicket entity from json and to json
part 'ticket_response_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class TicketResponseModel extends TicketResponseEntity {
  const TicketResponseModel({
    super.responseId,
    super.isInternal,
    super.createdAt,
    super.responder,
    super.message,
  });

  factory TicketResponseModel.fromJson(Map<String, dynamic> json) =>
      _$TicketResponseModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$TicketResponseModelToJson(this);
}
