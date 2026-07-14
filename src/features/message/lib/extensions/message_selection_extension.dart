import 'package:message/domain/entities/message_entity.dart';
import 'package:message/view_models/message_selection_cubit/message_selection_cubit.dart';

extension MessageSelectionExtension on MessageSelectionCubit {
  MessageEntity? get selectedMessage {
    final state = this.state;
    return state is MessageSelected ? state.messageEntity : null;
  }
}
