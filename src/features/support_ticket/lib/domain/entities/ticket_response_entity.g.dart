// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ticket_response_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TicketResponseEntity _$TicketResponseEntityFromJson(
  Map<String, dynamic> json,
) =>
    TicketResponseEntity(
      responseId: json['responseId'] as String?,
      isInternal: json['isInternal'] as bool?,
      createdAt: json['createdAt'] as DateTime?,
      responder: json['responder'] == null
          ? null
          : ProfileEntity.fromJson(
              json['responder'] as Map<String, dynamic>,
            ),
      message: json['message'] as String?,
    );

Map<String, dynamic> _$TicketResponseEntityToJson(
  TicketResponseEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('responseId', instance.responseId);

  writeNotNull('isInternal', instance.isInternal);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('responder', instance.responder);

  writeNotNull('message', instance.message);

  return val;
}
