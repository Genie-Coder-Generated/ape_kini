import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:system_announcement/constants/system_announcement_fire_store_path_const.dart';
import 'i_data_sources/i_system_announcement_service_fire_store_data_source.dart';

import '../../../domain/entities/system_announcement_entity.dart';
import '../../models/system_announcement_model.dart';

class SystemAnnouncementServiceFireStoreDataSourceImpl
    implements ISystemAnnouncementServiceFireStoreDataSource {
  SystemAnnouncementServiceFireStoreDataSourceImpl(
      {required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveSystemAnnouncement({
    required SystemAnnouncementModel systemAnnouncement,
  }) async {
    try {
      final String collectionPath =
          SystemAnnouncementFireStorePathConst.systemAnnouncementCollection;

      final String? systemAnnouncementId =
          await iFireStoreDbCrudService.saveDocument(
        data: systemAnnouncement.toJson(),
        collectionPath: collectionPath,
        successTxt: 'SystemAnnouncement Saved Successfully',
      );
      debugPrint(
          'SystemAnnouncementServiceFireStoreDataSourceImpl | saveSystemAnnouncement | systemAnnouncementId: $systemAnnouncementId');

      if (systemAnnouncementId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: SystemAnnouncementModel(id: systemAnnouncementId).toJson(),
          collectionPath: collectionPath,
          id: systemAnnouncementId,
        );
        return systemAnnouncementId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'SystemAnnouncementServiceFireStoreDataSourceImpl | saveSystemAnnouncement | Error saving SystemAnnouncement: $e');
      return null;
    }
  }

  @override
  Future<bool> updateSystemAnnouncement({
    required SystemAnnouncementModel systemAnnouncement,
  }) async {
    try {
      final String? systemAnnouncementId = systemAnnouncement.id;

      if (systemAnnouncementId != null) {
        final String collectionPath =
            SystemAnnouncementFireStorePathConst.systemAnnouncementCollection;

        return await iFireStoreDbCrudService.updateDocument(
          data: systemAnnouncement.toJson(),
          collectionPath: collectionPath,
          id: systemAnnouncementId,
          successTxt: 'SystemAnnouncement updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'SystemAnnouncementServiceFireStoreDataSourceImpl | updateSystemAnnouncement | Error updating SystemAnnouncement: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteSystemAnnouncement({
    required String systemAnnouncementId,
  }) async {
    try {
      final String collectionPath =
          SystemAnnouncementFireStorePathConst.systemAnnouncementCollection;

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: systemAnnouncementId,
        successTxt: 'SystemAnnouncement deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'SystemAnnouncementServiceFireStoreDataSourceImpl | deleteSystemAnnouncement | Error deleting SystemAnnouncement: $e');
      return false;
    }
  }

  @override
  Future<SystemAnnouncementEntity?> getSystemAnnouncement({
    required String systemAnnouncementId,
  }) async {
    try {
      final String collectionPath =
          SystemAnnouncementFireStorePathConst.systemAnnouncementById(
        systemAnnouncementId: systemAnnouncementId,
      );

      final Map<String, dynamic>? json =
          await iFireStoreDbCrudService.getDocumentById(
              collectionPath: collectionPath, id: systemAnnouncementId);

      return json != null ? SystemAnnouncementModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'SystemAnnouncementServiceFireStoreDataSourceImpl | getSystemAnnouncement | error: $e');
      return null;
    }
  }

  @override
  Stream<List<SystemAnnouncementEntity>>? getStreamAllSystemAnnouncements() {
    try {
      final String collectionPath =
          SystemAnnouncementFireStorePathConst.systemAnnouncementCollection;

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream(
              (json) => SystemAnnouncementModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'SystemAnnouncementServiceFireStoreDataSourceImpl | getStreamAllSystemAnnouncements | error: $e');
      return null;
    }
  }

// ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
        QueryParameter(
          type: QueryType.orderBy,
          field: 'startAt',
          value: true,
        ),
        QueryParameter(
          type: QueryType.limit,
          field: 'limit',
          value: 20,
        ),
      ];
}
