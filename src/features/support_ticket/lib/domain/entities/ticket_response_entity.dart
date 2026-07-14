import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:support_ticket/support_ticket.dart';

import 'package:common/domain/entities/profile_entity.dart';

// Auto generate SupportTicket entity from json and to json
part 'ticket_response_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class TicketResponseEntity extends Equatable {
  // todo! create your required fields

  final String? responseId;

  @JsonKey(defaultValue: true)
  final bool? isInternal;

  final DateTime? createdAt;

  final ProfileEntity? responder;

  final String? message;

  const TicketResponseEntity({
    this.responseId,
    this.isInternal,
    this.createdAt,
    this.responder,
    this.message,
  });

  TicketResponseEntity copyWith({
    String? responseId,
    bool? isInternal,
    DateTime? createdAt,
    ProfileEntity? responder,
    String? message,
  }) {
    return TicketResponseEntity(
      responseId: responseId ?? this.responseId,
      isInternal: isInternal ?? this.isInternal,
      createdAt: createdAt ?? this.createdAt,
      responder: responder ?? this.responder,
      message: message ?? this.message,
    );
  }

  factory TicketResponseEntity.fromJson(Map<String, dynamic> json) =>
      _$TicketResponseEntityFromJson(json);

  Map<String, dynamic> toJson() => _$TicketResponseEntityToJson(this);

  @override
  List<Object?> get props => [
        responseId,
        isInternal,
        createdAt,
        responder,
        message,
      ];
}
