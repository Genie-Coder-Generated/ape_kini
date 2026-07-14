import 'package:chat/domain/entities/chat_entity.dart';
import 'package:reusable_list_view/extensions/list_filter_extension.dart';

List<ChatEntity> searchChats({
  required List<ChatEntity> allChats,
  String? query,
}) {
  query = query?.trim().toLowerCase() ?? '';
  if (query.isEmpty) {
    return allChats;
  }

  return allChats.filter([
    (chat) => chat.id,
  ], query);
}
