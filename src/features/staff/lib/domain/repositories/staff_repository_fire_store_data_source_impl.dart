import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:staff/applications/data/models/staff_form_data.dart';
import 'package:staff/applications/data/models/staff_delete_data.dart';
import 'package:staff/applications/data/models/staff_list_query.dart';
import 'package:staff/applications/data/models/staff_query.dart';
import 'package:staff/data/data_sources/fire_store_data_sources/i_data_sources/i_staff_service_fire_store_data_source.dart';

import '../../data/models/staff_model.dart';
import '../entities/staff_entity.dart';
import 'i_repositories/i_staff_repository.dart';

class StaffRepositoryFireStoreDataSourceImpl implements IStaffRepository {
  StaffRepositoryFireStoreDataSourceImpl(
      {required this.iStaffServiceFireStoreDataSource});

  final IStaffServiceFireStoreDataSource iStaffServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveStaff(
      StaffFormData staffFormData) async {
    try {
      StaffEntity staffEntity = staffFormData.staffEntity;
      final StaffModel staffModel = StaffModel.fromJson(staffEntity.toJson());

      final String shopId = staffFormData.shopId;

      final String? staffId = await iStaffServiceFireStoreDataSource.saveStaff(
        staff: staffModel,
        shopId: shopId,
      );

      if (staffId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(staffId);
    } catch (e) {
      debugPrint(
          'StaffRepositoryFireStoreDataSourceImpl | saveStaff | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateStaff(
      StaffFormData staffFormData) async {
    try {
      StaffEntity staffEntity = staffFormData.staffEntity;
      final StaffModel staffModel = StaffModel.fromJson(staffEntity.toJson());

      final String shopId = staffFormData.shopId;

      bool isUpdated = await iStaffServiceFireStoreDataSource.updateStaff(
        staff: staffModel,
        shopId: shopId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'StaffRepositoryFireStoreDataSourceImpl | updateStaff | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteStaff(
      StaffDeleteData staffDeleteData) async {
    try {
      String staffId = staffDeleteData.staffId;

      String shopId = staffDeleteData.shopId;

      bool hasDeleted = await iStaffServiceFireStoreDataSource.deleteStaff(
        staffId: staffId,
        shopId: shopId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'StaffRepositoryFireStoreDataSourceImpl | deleteStaff | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, StaffEntity>> getStaff(StaffQuery staffQuery) async {
    try {
      final String? staffId = staffQuery.staffId;

      final String? shopId = staffQuery.shopId;

      if (staffId == null || shopId == null) {
        return const Left<FireStoreDbFailure, StaffEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final StaffEntity? staff =
          await iStaffServiceFireStoreDataSource.getStaff(
        staffId: staffId,
        shopId: shopId,
      );

      if (staff == null) {
        return const Left<DbFailure, StaffEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, StaffEntity>(staff);
    } catch (e) {
      debugPrint(
          'StaffRepositoryFireStoreDataSourceImpl | getStaff | error: $e');
      return const Left<DbFailure, StaffEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<StaffEntity>>> getStreamAllStaffs(
      StaffListQuery staffListQuery) {
    try {
      final String? shopId = staffListQuery.shopId;

      if (shopId == null) {
        return none();
      }

      return optionOf<Stream<List<StaffEntity>>>(
          iStaffServiceFireStoreDataSource.getStreamAllStaffs(
        shopId: shopId,
      ));
    } catch (e) {
      debugPrint(
          'StaffRepositoryFireStoreDataSourceImpl | getStreamAllStaffs | error: $e');
      return none();
    }
  }
}
