import 'package:chat/applications/data/models/chat_delete_data.dart';
import 'package:chat/applications/data/models/chat_form_data.dart';
import 'package:chat/domain/entities/chat_entity.dart';

abstract class IChatDataBuilder {
  /// Builds form data for saving or updating
  ChatFormData? buildFormData({
    required ChatEntity? chatEntity,
  });

  /// Builds delete request data
  ChatDeleteData? buildDeleteData({
    required String? chatId,
  });
}
