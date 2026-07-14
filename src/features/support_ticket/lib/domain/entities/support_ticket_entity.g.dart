// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'support_ticket_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SupportTicketEntity _$SupportTicketEntityFromJson(
  Map<String, dynamic> json,
) =>
    SupportTicketEntity(
      attachments: json['attachments'] as List<String>?,
      id: json['id'] as String?,
      ticketNumber: json['ticketNumber'] as String?,
      subject: json['subject'] as String?,
      resolvedAt: json['resolvedAt'] as DateTime?,
      createdAt: json['createdAt'] as DateTime?,
      assignedTo: json['assignedTo'] == null
          ? null
          : ProfileEntity.fromJson(
              json['assignedTo'] as Map<String, dynamic>,
            ),
      category: json['category'] as TicketCategory?,
      priority: json['priority'] as TicketPriority?,
      status: json['status'] as TicketStatus?,
      description: json['description'] as String?,
    );

Map<String, dynamic> _$SupportTicketEntityToJson(
  SupportTicketEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('attachments', instance.attachments);

  writeNotNull('id', instance.id);

  writeNotNull('ticketNumber', instance.ticketNumber);

  writeNotNull('subject', instance.subject);

  writeNotNull('resolvedAt', instance.resolvedAt);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('assignedTo', instance.assignedTo);

  writeNotNull('category', instance.category);

  writeNotNull('priority', instance.priority);

  writeNotNull('status', instance.status);

  writeNotNull('description', instance.description);

  return val;
}
