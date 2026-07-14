import 'package:equatable/equatable.dart';

class MessageListQuery extends Equatable {
  final String? chatId;

  const MessageListQuery({
    this.chatId,
  });

  @override
  List<Object?> get props => [
        chatId,
      ];
}
