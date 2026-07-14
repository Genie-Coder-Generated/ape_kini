import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:message/applications/data/models/message_form_data.dart';
import 'package:message/applications/data/models/message_delete_data.dart';
import 'package:message/applications/data/models/message_list_query.dart';
import 'package:message/applications/data/models/message_query.dart';
import 'package:message/data/data_sources/fire_store_data_sources/i_data_sources/i_message_service_fire_store_data_source.dart';

import '../../data/models/message_model.dart';
import '../entities/message_entity.dart';
import 'i_repositories/i_message_repository.dart';

class MessageRepositoryFireStoreDataSourceImpl implements IMessageRepository {
  MessageRepositoryFireStoreDataSourceImpl(
      {required this.iMessageServiceFireStoreDataSource});

  final IMessageServiceFireStoreDataSource iMessageServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveMessage(
      MessageFormData messageFormData) async {
    try {
      MessageEntity messageEntity = messageFormData.messageEntity;
      final MessageModel messageModel =
          MessageModel.fromJson(messageEntity.toJson());

      final String chatId = messageFormData.chatId;

      final String? messageId =
          await iMessageServiceFireStoreDataSource.saveMessage(
        message: messageModel,
        chatId: chatId,
      );

      if (messageId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(messageId);
    } catch (e) {
      debugPrint(
          'MessageRepositoryFireStoreDataSourceImpl | saveMessage | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateMessage(
      MessageFormData messageFormData) async {
    try {
      MessageEntity messageEntity = messageFormData.messageEntity;
      final MessageModel messageModel =
          MessageModel.fromJson(messageEntity.toJson());

      final String chatId = messageFormData.chatId;

      bool isUpdated = await iMessageServiceFireStoreDataSource.updateMessage(
        message: messageModel,
        chatId: chatId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'MessageRepositoryFireStoreDataSourceImpl | updateMessage | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteMessage(
      MessageDeleteData messageDeleteData) async {
    try {
      String messageId = messageDeleteData.messageId;

      String chatId = messageDeleteData.chatId;

      bool hasDeleted = await iMessageServiceFireStoreDataSource.deleteMessage(
        messageId: messageId,
        chatId: chatId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'MessageRepositoryFireStoreDataSourceImpl | deleteMessage | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, MessageEntity>> getMessage(
      MessageQuery messageQuery) async {
    try {
      final String? messageId = messageQuery.messageId;

      final String? chatId = messageQuery.chatId;

      if (messageId == null || chatId == null) {
        return const Left<FireStoreDbFailure, MessageEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final MessageEntity? message =
          await iMessageServiceFireStoreDataSource.getMessage(
        messageId: messageId,
        chatId: chatId,
      );

      if (message == null) {
        return const Left<DbFailure, MessageEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, MessageEntity>(message);
    } catch (e) {
      debugPrint(
          'MessageRepositoryFireStoreDataSourceImpl | getMessage | error: $e');
      return const Left<DbFailure, MessageEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<MessageEntity>>> getStreamAllMessages(
      MessageListQuery messageListQuery) {
    try {
      final String? chatId = messageListQuery.chatId;

      if (chatId == null) {
        return none();
      }

      return optionOf<Stream<List<MessageEntity>>>(
          iMessageServiceFireStoreDataSource.getStreamAllMessages(
        chatId: chatId,
      ));
    } catch (e) {
      debugPrint(
          'MessageRepositoryFireStoreDataSourceImpl | getStreamAllMessages | error: $e');
      return none();
    }
  }
}
