import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:chat/constants/chat_fire_store_path_const.dart';
import 'i_data_sources/i_chat_service_fire_store_data_source.dart';

import '../../../domain/entities/chat_entity.dart';
import '../../models/chat_model.dart';

class ChatServiceFireStoreDataSourceImpl
    implements IChatServiceFireStoreDataSource {
  ChatServiceFireStoreDataSourceImpl({required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveChat({
    required ChatModel chat,
  }) async {
    try {
      final String collectionPath = ChatFireStorePathConst.chatCollection;

      final String? chatId = await iFireStoreDbCrudService.saveDocument(
        data: chat.toJson(),
        collectionPath: collectionPath,
        successTxt: 'Chat Saved Successfully',
      );
      debugPrint(
          'ChatServiceFireStoreDataSourceImpl | saveChat | chatId: $chatId');

      if (chatId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: ChatModel(id: chatId).toJson(),
          collectionPath: collectionPath,
          id: chatId,
        );
        return chatId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'ChatServiceFireStoreDataSourceImpl | saveChat | Error saving Chat: $e');
      return null;
    }
  }

  @override
  Future<bool> updateChat({
    required ChatModel chat,
  }) async {
    try {
      final String? chatId = chat.id;

      if (chatId != null) {
        final String collectionPath = ChatFireStorePathConst.chatCollection;

        return await iFireStoreDbCrudService.updateDocument(
          data: chat.toJson(),
          collectionPath: collectionPath,
          id: chatId,
          successTxt: 'Chat updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'ChatServiceFireStoreDataSourceImpl | updateChat | Error updating Chat: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteChat({
    required String chatId,
  }) async {
    try {
      final String collectionPath = ChatFireStorePathConst.chatCollection;

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: chatId,
        successTxt: 'Chat deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'ChatServiceFireStoreDataSourceImpl | deleteChat | Error deleting Chat: $e');
      return false;
    }
  }

  @override
  Future<ChatEntity?> getChat({
    required String chatId,
  }) async {
    try {
      final String collectionPath = ChatFireStorePathConst.chatById(
        chatId: chatId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: chatId);

      return json != null ? ChatModel.fromJson(json) : null;
    } catch (e) {
      debugPrint('ChatServiceFireStoreDataSourceImpl | getChat | error: $e');
      return null;
    }
  }

  @override
  Stream<List<ChatEntity>>? getStreamAllChats() {
    try {
      final String collectionPath = ChatFireStorePathConst.chatCollection;

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream((json) => ChatModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'ChatServiceFireStoreDataSourceImpl | getStreamAllChats | error: $e');
      return null;
    }
  }

// ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
        QueryParameter(
          type: QueryType.orderBy,
          field: 'updatedAt',
          value: true,
        ),
        QueryParameter(
          type: QueryType.limit,
          field: 'limit',
          value: 20,
        ),
      ];
}
