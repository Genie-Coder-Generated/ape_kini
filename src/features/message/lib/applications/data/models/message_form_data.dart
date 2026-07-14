import 'package:equatable/equatable.dart';
import 'package:message/domain/entities/message_entity.dart';

class MessageFormData extends Equatable {
  final MessageEntity messageEntity;

  final String chatId;

  const MessageFormData({
    required this.messageEntity,
    required this.chatId,
  });

  @override
  List<Object?> get props => [
        messageEntity,
        chatId,
      ];
}
