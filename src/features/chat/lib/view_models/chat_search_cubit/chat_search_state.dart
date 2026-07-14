part of 'chat_search_cubit.dart';

abstract class ChatSearchState extends Equatable {
  const ChatSearchState();
}

class ChatSearchInitial extends ChatSearchState {
  @override
  List<Object> get props => [];
}

class ChatSearchListLoaded extends ChatSearchState {
  final List<ChatEntity> chatSearchList;

  const ChatSearchListLoaded({required this.chatSearchList});

  @override
  List<Object> get props => [chatSearchList];
}
