import 'package:support_ticket/data/enums/ticket_category.dart';

import 'package:support_ticket/data/enums/ticket_priority.dart';

import 'package:support_ticket/data/enums/ticket_status.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:support_ticket/support_ticket.dart';

import 'package:common/domain/entities/profile_entity.dart';

// Auto generate SupportTicket entity from json and to json
part 'support_ticket_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class SupportTicketEntity extends Equatable {
  // todo! create your required fields

  final List<String>? attachments;

  final String? id;

  final String? ticketNumber;

  final String? subject;

  final DateTime? resolvedAt;

  final DateTime? createdAt;

  final ProfileEntity? assignedTo;

  final TicketCategory? category;

  final TicketPriority? priority;

  final TicketStatus? status;

  final String? description;

  const SupportTicketEntity({
    this.attachments,
    this.id,
    this.ticketNumber,
    this.subject,
    this.resolvedAt,
    this.createdAt,
    this.assignedTo,
    this.category,
    this.priority,
    this.status,
    this.description,
  });

  SupportTicketEntity copyWith({
    List<String>? attachments,
    String? id,
    String? ticketNumber,
    String? subject,
    DateTime? resolvedAt,
    DateTime? createdAt,
    ProfileEntity? assignedTo,
    TicketCategory? category,
    TicketPriority? priority,
    TicketStatus? status,
    String? description,
  }) {
    return SupportTicketEntity(
      attachments: attachments ?? this.attachments,
      id: id ?? this.id,
      ticketNumber: ticketNumber ?? this.ticketNumber,
      subject: subject ?? this.subject,
      resolvedAt: resolvedAt ?? this.resolvedAt,
      createdAt: createdAt ?? this.createdAt,
      assignedTo: assignedTo ?? this.assignedTo,
      category: category ?? this.category,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      description: description ?? this.description,
    );
  }

  SupportTicketEntity copyWithImageInfo({
    required SupportTicketEntity entity,
    FileResponseEntity? fileResponseEntity,
  }) {
    return entity.copyWith(
      attachments: [fileResponseEntity?.imgUrl ?? ''],
      id: fileResponseEntity?.fileName,
    );
  }

  factory SupportTicketEntity.fromJson(Map<String, dynamic> json) =>
      _$SupportTicketEntityFromJson(json);

  Map<String, dynamic> toJson() => _$SupportTicketEntityToJson(this);

  @override
  List<Object?> get props => [
        attachments,
        id,
        ticketNumber,
        subject,
        resolvedAt,
        createdAt,
        assignedTo,
        category,
        priority,
        status,
        description,
      ];
}
