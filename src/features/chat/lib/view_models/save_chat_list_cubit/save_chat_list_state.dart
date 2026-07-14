part of 'save_chat_list_cubit.dart';

abstract class SaveChatListState extends Equatable {
  const SaveChatListState();
}

class SaveChatListInitial extends SaveChatListState {
  @override
  List<Object> get props => [];
}

class ChatSaving extends SaveChatListState {
  @override
  List<Object?> get props => [];
}

class ChatSaved extends SaveChatListState {
  final String? chatId;

  const ChatSaved({this.chatId});
  @override
  List<Object?> get props => [chatId];
}

class ChatListSaving extends SaveChatListState {
  @override
  List<Object?> get props => [];
}

class ChatListSaved extends SaveChatListState {
  @override
  List<Object?> get props => [];
}

class ChatSavingFailed extends SaveChatListState {
  final String message;

  const ChatSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class ChatSubmissionFailed extends SaveChatListState {
  final String message;

  const ChatSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
