part of 'chat_list_cubit.dart';

abstract class ChatListState extends Equatable {
  const ChatListState();
}

class ChatListInitial extends ChatListState {
  @override
  List<Object> get props => [];
}

class ChatListLoading extends ChatListState {
  @override
  List<Object?> get props => [];
}

class ChatListEmpty extends ChatListState {
  @override
  List<Object> get props => [];
}

class ChatListLoaded extends ChatListState {
  final List<ChatEntity> chatList;

  const ChatListLoaded({required this.chatList});

  @override
  List<Object> get props => [chatList];
}

class ChatListLoadingFailed extends ChatListState {
  final String message;

  const ChatListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
