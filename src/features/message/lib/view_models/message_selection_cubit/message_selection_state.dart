part of 'message_selection_cubit.dart';

abstract class MessageSelectionState extends Equatable {
  const MessageSelectionState();
}

class MessageSelectInitial extends MessageSelectionState {
  @override
  List<Object> get props => [];
}

class MessageSelected extends MessageSelectionState {
  final MessageEntity messageEntity;

  const MessageSelected(this.messageEntity);

  @override
  List<Object> get props => [messageEntity];
}

class MessageUnSelect extends MessageSelectionState {
  @override
  List<Object> get props => [];
}
