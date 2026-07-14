import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:system_announcement/applications/data/models/system_announcement_form_data.dart';
import 'package:system_announcement/applications/data/models/system_announcement_delete_data.dart';
import 'package:system_announcement/applications/data/models/system_announcement_list_query.dart';
import 'package:system_announcement/applications/data/models/system_announcement_query.dart';
import 'package:system_announcement/data/data_sources/fire_store_data_sources/i_data_sources/i_system_announcement_service_fire_store_data_source.dart';

import '../../data/models/system_announcement_model.dart';
import '../entities/system_announcement_entity.dart';
import 'i_repositories/i_system_announcement_repository.dart';

class SystemAnnouncementRepositoryFireStoreDataSourceImpl
    implements ISystemAnnouncementRepository {
  SystemAnnouncementRepositoryFireStoreDataSourceImpl(
      {required this.iSystemAnnouncementServiceFireStoreDataSource});

  final ISystemAnnouncementServiceFireStoreDataSource
      iSystemAnnouncementServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveSystemAnnouncement(
      SystemAnnouncementFormData systemAnnouncementFormData) async {
    try {
      SystemAnnouncementEntity systemAnnouncementEntity =
          systemAnnouncementFormData.systemAnnouncementEntity;
      final SystemAnnouncementModel systemAnnouncementModel =
          SystemAnnouncementModel.fromJson(systemAnnouncementEntity.toJson());

      final String? systemAnnouncementId =
          await iSystemAnnouncementServiceFireStoreDataSource
              .saveSystemAnnouncement(
        systemAnnouncement: systemAnnouncementModel,
      );

      if (systemAnnouncementId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(systemAnnouncementId);
    } catch (e) {
      debugPrint(
          'SystemAnnouncementRepositoryFireStoreDataSourceImpl | saveSystemAnnouncement | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateSystemAnnouncement(
      SystemAnnouncementFormData systemAnnouncementFormData) async {
    try {
      SystemAnnouncementEntity systemAnnouncementEntity =
          systemAnnouncementFormData.systemAnnouncementEntity;
      final SystemAnnouncementModel systemAnnouncementModel =
          SystemAnnouncementModel.fromJson(systemAnnouncementEntity.toJson());

      bool isUpdated = await iSystemAnnouncementServiceFireStoreDataSource
          .updateSystemAnnouncement(
        systemAnnouncement: systemAnnouncementModel,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'SystemAnnouncementRepositoryFireStoreDataSourceImpl | updateSystemAnnouncement | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteSystemAnnouncement(
      SystemAnnouncementDeleteData systemAnnouncementDeleteData) async {
    try {
      String systemAnnouncementId =
          systemAnnouncementDeleteData.systemAnnouncementId;

      bool hasDeleted = await iSystemAnnouncementServiceFireStoreDataSource
          .deleteSystemAnnouncement(
        systemAnnouncementId: systemAnnouncementId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'SystemAnnouncementRepositoryFireStoreDataSourceImpl | deleteSystemAnnouncement | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, SystemAnnouncementEntity>> getSystemAnnouncement(
      SystemAnnouncementQuery systemAnnouncementQuery) async {
    try {
      final String? systemAnnouncementId =
          systemAnnouncementQuery.systemAnnouncementId;

      if (systemAnnouncementId == null) {
        return const Left<FireStoreDbFailure, SystemAnnouncementEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final SystemAnnouncementEntity? systemAnnouncement =
          await iSystemAnnouncementServiceFireStoreDataSource
              .getSystemAnnouncement(
        systemAnnouncementId: systemAnnouncementId,
      );

      if (systemAnnouncement == null) {
        return const Left<DbFailure, SystemAnnouncementEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, SystemAnnouncementEntity>(systemAnnouncement);
    } catch (e) {
      debugPrint(
          'SystemAnnouncementRepositoryFireStoreDataSourceImpl | getSystemAnnouncement | error: $e');
      return const Left<DbFailure, SystemAnnouncementEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<SystemAnnouncementEntity>>>
      getStreamAllSystemAnnouncements(
          SystemAnnouncementListQuery systemAnnouncementListQuery) {
    try {
      return optionOf<Stream<List<SystemAnnouncementEntity>>>(
          iSystemAnnouncementServiceFireStoreDataSource
              .getStreamAllSystemAnnouncements());
    } catch (e) {
      debugPrint(
          'SystemAnnouncementRepositoryFireStoreDataSourceImpl | getStreamAllSystemAnnouncements | error: $e');
      return none();
    }
  }
}
