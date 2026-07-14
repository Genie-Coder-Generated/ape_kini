import 'package:equatable/equatable.dart';

class ChatQuery extends Equatable {
  final String? chatId;

  const ChatQuery({
    this.chatId,
  });

  @override
  List<Object?> get props => [
        chatId,
      ];
}
