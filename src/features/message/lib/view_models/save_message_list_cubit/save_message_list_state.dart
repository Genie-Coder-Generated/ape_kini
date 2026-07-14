part of 'save_message_list_cubit.dart';

abstract class SaveMessageListState extends Equatable {
  const SaveMessageListState();
}

class SaveMessageListInitial extends SaveMessageListState {
  @override
  List<Object> get props => [];
}

class MessageSaving extends SaveMessageListState {
  @override
  List<Object?> get props => [];
}

class MessageSaved extends SaveMessageListState {
  final String? messageId;

  const MessageSaved({this.messageId});
  @override
  List<Object?> get props => [messageId];
}

class MessageListSaving extends SaveMessageListState {
  @override
  List<Object?> get props => [];
}

class MessageListSaved extends SaveMessageListState {
  @override
  List<Object?> get props => [];
}

class MessageSavingFailed extends SaveMessageListState {
  final String message;

  const MessageSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class MessageSubmissionFailed extends SaveMessageListState {
  final String message;

  const MessageSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
