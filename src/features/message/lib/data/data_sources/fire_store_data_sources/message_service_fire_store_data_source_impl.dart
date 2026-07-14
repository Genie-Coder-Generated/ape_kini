import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:message/constants/message_fire_store_path_const.dart';
import 'i_data_sources/i_message_service_fire_store_data_source.dart';

import '../../../domain/entities/message_entity.dart';
import '../../models/message_model.dart';

class MessageServiceFireStoreDataSourceImpl
    implements IMessageServiceFireStoreDataSource {
  MessageServiceFireStoreDataSourceImpl(
      {required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveMessage({
    required MessageModel message,
    required String chatId,
  }) async {
    try {
      final String collectionPath = MessageFireStorePathConst.messageCollection(
        chatId: chatId,
      );

      final String? messageId = await iFireStoreDbCrudService.saveDocument(
        data: message.toJson(),
        collectionPath: collectionPath,
        successTxt: 'Message Saved Successfully',
      );
      debugPrint(
          'MessageServiceFireStoreDataSourceImpl | saveMessage | messageId: $messageId');

      if (messageId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: MessageModel(id: messageId).toJson(),
          collectionPath: collectionPath,
          id: messageId,
        );
        return messageId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'MessageServiceFireStoreDataSourceImpl | saveMessage | Error saving Message: $e');
      return null;
    }
  }

  @override
  Future<bool> updateMessage({
    required MessageModel message,
    required String chatId,
  }) async {
    try {
      final String? messageId = message.id;

      if (messageId != null) {
        final String collectionPath =
            MessageFireStorePathConst.messageCollection(
          chatId: chatId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: message.toJson(),
          collectionPath: collectionPath,
          id: messageId,
          successTxt: 'Message updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'MessageServiceFireStoreDataSourceImpl | updateMessage | Error updating Message: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteMessage({
    required String messageId,
    required String chatId,
  }) async {
    try {
      final String collectionPath = MessageFireStorePathConst.messageCollection(
        chatId: chatId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: messageId,
        successTxt: 'Message deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'MessageServiceFireStoreDataSourceImpl | deleteMessage | Error deleting Message: $e');
      return false;
    }
  }

  @override
  Future<MessageEntity?> getMessage({
    required String messageId,
    required String chatId,
  }) async {
    try {
      final String collectionPath = MessageFireStorePathConst.messageById(
        messageId: messageId,
        chatId: chatId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: messageId);

      return json != null ? MessageModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'MessageServiceFireStoreDataSourceImpl | getMessage | error: $e');
      return null;
    }
  }

  @override
  Stream<List<MessageEntity>>? getStreamAllMessages({
    required String chatId,
  }) {
    try {
      final String collectionPath = MessageFireStorePathConst.messageCollection(
        chatId: chatId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream((json) => MessageModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'MessageServiceFireStoreDataSourceImpl | getStreamAllMessages | error: $e');
      return null;
    }
  }

// ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
        QueryParameter(
          type: QueryType.limit,
          field: 'limit',
          value: 20,
        ),
      ];
}
