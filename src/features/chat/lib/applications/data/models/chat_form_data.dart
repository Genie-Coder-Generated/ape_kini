import 'package:equatable/equatable.dart';
import 'package:chat/domain/entities/chat_entity.dart';

class ChatFormData extends Equatable {
  final ChatEntity chatEntity;

  const ChatFormData({
    required this.chatEntity,
  });

  @override
  List<Object?> get props => [
        chatEntity,
      ];
}
