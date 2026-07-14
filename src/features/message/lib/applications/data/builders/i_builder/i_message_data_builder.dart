import 'package:message/applications/data/models/message_delete_data.dart';
import 'package:message/applications/data/models/message_form_data.dart';
import 'package:message/domain/entities/message_entity.dart';

abstract class IMessageDataBuilder {
  /// Builds form data for saving or updating
  MessageFormData? buildFormData({
    required MessageEntity? messageEntity,
    required String? chatId,
  });

  /// Builds delete request data
  MessageDeleteData? buildDeleteData({
    required String? messageId,
    required String? chatId,
  });
}
