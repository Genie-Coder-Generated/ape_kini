import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:chat/applications/data/models/chat_form_data.dart';
import 'package:chat/applications/data/models/chat_delete_data.dart';
import 'package:chat/applications/data/models/chat_list_query.dart';
import 'package:chat/applications/data/models/chat_query.dart';
import 'package:chat/data/data_sources/fire_store_data_sources/i_data_sources/i_chat_service_fire_store_data_source.dart';

import '../../data/models/chat_model.dart';
import '../entities/chat_entity.dart';
import 'i_repositories/i_chat_repository.dart';

class ChatRepositoryFireStoreDataSourceImpl implements IChatRepository {
  ChatRepositoryFireStoreDataSourceImpl(
      {required this.iChatServiceFireStoreDataSource});

  final IChatServiceFireStoreDataSource iChatServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveChat(ChatFormData chatFormData) async {
    try {
      ChatEntity chatEntity = chatFormData.chatEntity;
      final ChatModel chatModel = ChatModel.fromJson(chatEntity.toJson());

      final String? chatId = await iChatServiceFireStoreDataSource.saveChat(
        chat: chatModel,
      );

      if (chatId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(chatId);
    } catch (e) {
      debugPrint(
          'ChatRepositoryFireStoreDataSourceImpl | saveChat | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateChat(ChatFormData chatFormData) async {
    try {
      ChatEntity chatEntity = chatFormData.chatEntity;
      final ChatModel chatModel = ChatModel.fromJson(chatEntity.toJson());

      bool isUpdated = await iChatServiceFireStoreDataSource.updateChat(
        chat: chatModel,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'ChatRepositoryFireStoreDataSourceImpl | updateChat | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteChat(
      ChatDeleteData chatDeleteData) async {
    try {
      String chatId = chatDeleteData.chatId;

      bool hasDeleted = await iChatServiceFireStoreDataSource.deleteChat(
        chatId: chatId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'ChatRepositoryFireStoreDataSourceImpl | deleteChat | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, ChatEntity>> getChat(ChatQuery chatQuery) async {
    try {
      final String? chatId = chatQuery.chatId;

      if (chatId == null) {
        return const Left<FireStoreDbFailure, ChatEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final ChatEntity? chat = await iChatServiceFireStoreDataSource.getChat(
        chatId: chatId,
      );

      if (chat == null) {
        return const Left<DbFailure, ChatEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, ChatEntity>(chat);
    } catch (e) {
      debugPrint('ChatRepositoryFireStoreDataSourceImpl | getChat | error: $e');
      return const Left<DbFailure, ChatEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<ChatEntity>>> getStreamAllChats(
      ChatListQuery chatListQuery) {
    try {
      return optionOf<Stream<List<ChatEntity>>>(
          iChatServiceFireStoreDataSource.getStreamAllChats());
    } catch (e) {
      debugPrint(
          'ChatRepositoryFireStoreDataSourceImpl | getStreamAllChats | error: $e');
      return none();
    }
  }
}
