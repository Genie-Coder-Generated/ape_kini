import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:admin/applications/data/models/admin_form_data.dart';
import 'package:admin/applications/data/models/admin_delete_data.dart';
import 'package:admin/applications/data/models/admin_list_query.dart';
import 'package:admin/applications/data/models/admin_query.dart';
import 'package:admin/data/data_sources/fire_store_data_sources/i_data_sources/i_admin_service_fire_store_data_source.dart';

import '../../data/models/admin_model.dart';
import '../entities/admin_entity.dart';
import 'i_repositories/i_admin_repository.dart';

class AdminRepositoryFireStoreDataSourceImpl implements IAdminRepository {
  AdminRepositoryFireStoreDataSourceImpl(
      {required this.iAdminServiceFireStoreDataSource});

  final IAdminServiceFireStoreDataSource iAdminServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveAdmin(
      AdminFormData adminFormData) async {
    try {
      AdminEntity adminEntity = adminFormData.adminEntity;
      final AdminModel adminModel = AdminModel.fromJson(adminEntity.toJson());

      final String? adminId = await iAdminServiceFireStoreDataSource.saveAdmin(
        admin: adminModel,
      );

      if (adminId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(adminId);
    } catch (e) {
      debugPrint(
          'AdminRepositoryFireStoreDataSourceImpl | saveAdmin | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateAdmin(
      AdminFormData adminFormData) async {
    try {
      AdminEntity adminEntity = adminFormData.adminEntity;
      final AdminModel adminModel = AdminModel.fromJson(adminEntity.toJson());

      bool isUpdated = await iAdminServiceFireStoreDataSource.updateAdmin(
        admin: adminModel,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'AdminRepositoryFireStoreDataSourceImpl | updateAdmin | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteAdmin(
      AdminDeleteData adminDeleteData) async {
    try {
      String adminId = adminDeleteData.adminId;

      bool hasDeleted = await iAdminServiceFireStoreDataSource.deleteAdmin(
        adminId: adminId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'AdminRepositoryFireStoreDataSourceImpl | deleteAdmin | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, AdminEntity>> getAdmin(AdminQuery adminQuery) async {
    try {
      final String? adminId = adminQuery.adminId;

      if (adminId == null) {
        return const Left<FireStoreDbFailure, AdminEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final AdminEntity? admin =
          await iAdminServiceFireStoreDataSource.getAdmin(
        adminId: adminId,
      );

      if (admin == null) {
        return const Left<DbFailure, AdminEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, AdminEntity>(admin);
    } catch (e) {
      debugPrint(
          'AdminRepositoryFireStoreDataSourceImpl | getAdmin | error: $e');
      return const Left<DbFailure, AdminEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<AdminEntity>>> getStreamAllAdmins(
      AdminListQuery adminListQuery) {
    try {
      return optionOf<Stream<List<AdminEntity>>>(
          iAdminServiceFireStoreDataSource.getStreamAllAdmins());
    } catch (e) {
      debugPrint(
          'AdminRepositoryFireStoreDataSourceImpl | getStreamAllAdmins | error: $e');
      return none();
    }
  }
}
