part of 'chat_selection_cubit.dart';

abstract class ChatSelectionState extends Equatable {
  const ChatSelectionState();
}

class ChatSelectInitial extends ChatSelectionState {
  @override
  List<Object> get props => [];
}

class ChatSelected extends ChatSelectionState {
  final ChatEntity chatEntity;

  const ChatSelected(this.chatEntity);

  @override
  List<Object> get props => [chatEntity];
}

class ChatUnSelect extends ChatSelectionState {
  @override
  List<Object> get props => [];
}
