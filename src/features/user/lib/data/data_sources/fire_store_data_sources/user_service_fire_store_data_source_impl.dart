import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:user/constants/user_fire_store_path_const.dart';
import 'i_data_sources/i_user_service_fire_store_data_source.dart';

import '../../../domain/entities/user_entity.dart';
import '../../models/user_model.dart';

class UserServiceFireStoreDataSourceImpl
    implements IUserServiceFireStoreDataSource {
  UserServiceFireStoreDataSourceImpl({required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveUser({
    required UserModel user,
  }) async {
    try {
      final String collectionPath = UserFireStorePathConst.userCollection;

      final String? userId = await iFireStoreDbCrudService.saveDocument(
        data: user.toJson(),
        collectionPath: collectionPath,
        successTxt: 'User Saved Successfully',
      );
      debugPrint(
          'UserServiceFireStoreDataSourceImpl | saveUser | userId: $userId');

      if (userId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: UserModel(uid: userId).toJson(),
          collectionPath: collectionPath,
          id: userId,
        );
        return userId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'UserServiceFireStoreDataSourceImpl | saveUser | Error saving User: $e');
      return null;
    }
  }

  @override
  Future<bool> updateUser({
    required UserModel user,
  }) async {
    try {
      final String? userId = user.uid;

      if (userId != null) {
        final String collectionPath = UserFireStorePathConst.userCollection;

        return await iFireStoreDbCrudService.updateDocument(
          data: user.toJson(),
          collectionPath: collectionPath,
          id: userId,
          successTxt: 'User updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'UserServiceFireStoreDataSourceImpl | updateUser | Error updating User: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteUser({
    required String userId,
  }) async {
    try {
      final String collectionPath = UserFireStorePathConst.userCollection;

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: userId,
        successTxt: 'User deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'UserServiceFireStoreDataSourceImpl | deleteUser | Error deleting User: $e');
      return false;
    }
  }

  @override
  Future<UserEntity?> getUser({
    required String userId,
  }) async {
    try {
      final String collectionPath = UserFireStorePathConst.userById(
        userId: userId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: userId);

      return json != null ? UserModel.fromJson(json) : null;
    } catch (e) {
      debugPrint('UserServiceFireStoreDataSourceImpl | getUser | error: $e');
      return null;
    }
  }

  @override
  Future<List<UserEntity>?> getAllUsers() async {
    try {
      final String collectionPath = UserFireStorePathConst.userCollection;

      List<QueryParameter> queryParameters = getQueryParameters();

      final List<Map<String, dynamic>?>? documentList =
          await iFireStoreDbCrudService.getAllDocuments(
              collectionPath: collectionPath, queryParameters: queryParameters);

      debugPrint(
          'UserServiceFireStoreDataSourceImpl | getAllUsers | documentList Type: ${documentList.runtimeType} documentList all users: ${documentList.toString()} ');

      // parse data
      if (documentList != null) {
        final List<UserEntity> users = documentList
            .map((data) => data == null ? null : UserEntity.fromJson(data))
            .whereType<UserEntity>()
            .toList();

        debugPrint(
            'UserServiceFireStoreDataSourceImpl | getAllUsers | all users: $users.toList().toString()} ');

        return users;
      }

      return [];
    } catch (e) {
      debugPrint(
          'UserServiceFireStoreDataSourceImpl | getAllUsers | Error getting all users: $e');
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
