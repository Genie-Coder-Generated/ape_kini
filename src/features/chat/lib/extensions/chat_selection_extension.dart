import 'package:chat/domain/entities/chat_entity.dart';
import 'package:chat/view_models/chat_selection_cubit/chat_selection_cubit.dart';

extension ChatSelectionExtension on ChatSelectionCubit {
  ChatEntity? get selectedChat {
    final state = this.state;
    return state is ChatSelected ? state.chatEntity : null;
  }
}
