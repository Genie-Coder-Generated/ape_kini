import 'package:support_ticket/data/enums/ticket_category.dart';

import 'package:support_ticket/data/enums/ticket_priority.dart';

import 'package:support_ticket/data/enums/ticket_status.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:support_ticket/domain/entities/support_ticket_entity.dart';
// import 'package:support_ticket/support_ticket.dart';

import 'package:common/domain/entities/profile_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate SupportTicket entity from json and to json
part 'support_ticket_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class SupportTicketModel extends SupportTicketEntity {
  const SupportTicketModel({
    super.attachments,
    super.id,
    super.ticketNumber,
    super.subject,
    super.resolvedAt,
    super.createdAt,
    super.assignedTo,
    super.category,
    super.priority,
    super.status,
    super.description,
  });

  factory SupportTicketModel.fromJson(Map<String, dynamic> json) =>
      _$SupportTicketModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$SupportTicketModelToJson(this);
}
