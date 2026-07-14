part of 'message_list_cubit.dart';

abstract class MessageListState extends Equatable {
  const MessageListState();
}

class MessageListInitial extends MessageListState {
  @override
  List<Object> get props => [];
}

class MessageListLoading extends MessageListState {
  @override
  List<Object?> get props => [];
}

class MessageListEmpty extends MessageListState {
  @override
  List<Object> get props => [];
}

class MessageListLoaded extends MessageListState {
  final List<MessageEntity> messageList;

  const MessageListLoaded({required this.messageList});

  @override
  List<Object> get props => [messageList];
}

class MessageListLoadingFailed extends MessageListState {
  final String message;

  const MessageListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
