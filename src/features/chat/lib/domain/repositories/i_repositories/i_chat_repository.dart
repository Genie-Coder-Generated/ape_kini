import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:chat/applications/data/models/chat_form_data.dart';
import 'package:chat/applications/data/models/chat_delete_data.dart';
import 'package:chat/applications/data/models/chat_list_query.dart';
import 'package:chat/applications/data/models/chat_query.dart';

import '../../entities/chat_entity.dart';

abstract class IChatRepository {
  Future<Either<IFailure, String>> saveChat(ChatFormData chatFormData);
  Future<Either<IFailure, bool>> updateChat(ChatFormData chatFormData);
  Future<Either<IFailure, bool>> deleteChat(ChatDeleteData chatDeleteData);
  Future<Either<IFailure, ChatEntity>> getChat(ChatQuery chatQuery);

  Option<Stream<List<ChatEntity>>> getStreamAllChats(
      ChatListQuery chatListQuery);
}
