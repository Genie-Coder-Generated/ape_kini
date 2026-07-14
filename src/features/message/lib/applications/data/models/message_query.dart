import 'package:equatable/equatable.dart';

class MessageQuery extends Equatable {
  final String? messageId;

  final String? chatId;

  const MessageQuery({
    this.messageId,
    this.chatId,
  });

  @override
  List<Object?> get props => [
        messageId,
        chatId,
      ];
}
