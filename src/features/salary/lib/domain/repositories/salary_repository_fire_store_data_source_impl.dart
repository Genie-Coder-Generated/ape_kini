import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:salary/applications/data/models/salary_form_data.dart';
import 'package:salary/applications/data/models/salary_delete_data.dart';
import 'package:salary/applications/data/models/salary_list_query.dart';
import 'package:salary/applications/data/models/salary_query.dart';
import 'package:salary/data/data_sources/fire_store_data_sources/i_data_sources/i_salary_service_fire_store_data_source.dart';

import '../../data/models/salary_model.dart';
import '../entities/salary_entity.dart';
import 'i_repositories/i_salary_repository.dart';

class SalaryRepositoryFireStoreDataSourceImpl implements ISalaryRepository {
  SalaryRepositoryFireStoreDataSourceImpl(
      {required this.iSalaryServiceFireStoreDataSource});

  final ISalaryServiceFireStoreDataSource iSalaryServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveSalary(
      SalaryFormData salaryFormData) async {
    try {
      SalaryEntity salaryEntity = salaryFormData.salaryEntity;
      final SalaryModel salaryModel =
          SalaryModel.fromJson(salaryEntity.toJson());

      final String shopId = salaryFormData.shopId;

      final String staffId = salaryFormData.staffId;

      final String? salaryId =
          await iSalaryServiceFireStoreDataSource.saveSalary(
        salary: salaryModel,
        shopId: shopId,
        staffId: staffId,
      );

      if (salaryId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(salaryId);
    } catch (e) {
      debugPrint(
          'SalaryRepositoryFireStoreDataSourceImpl | saveSalary | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateSalary(
      SalaryFormData salaryFormData) async {
    try {
      SalaryEntity salaryEntity = salaryFormData.salaryEntity;
      final SalaryModel salaryModel =
          SalaryModel.fromJson(salaryEntity.toJson());

      final String shopId = salaryFormData.shopId;

      final String staffId = salaryFormData.staffId;

      bool isUpdated = await iSalaryServiceFireStoreDataSource.updateSalary(
        salary: salaryModel,
        shopId: shopId,
        staffId: staffId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'SalaryRepositoryFireStoreDataSourceImpl | updateSalary | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteSalary(
      SalaryDeleteData salaryDeleteData) async {
    try {
      String salaryId = salaryDeleteData.salaryId;

      String shopId = salaryDeleteData.shopId;

      String staffId = salaryDeleteData.staffId;

      bool hasDeleted = await iSalaryServiceFireStoreDataSource.deleteSalary(
        salaryId: salaryId,
        shopId: shopId,
        staffId: staffId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'SalaryRepositoryFireStoreDataSourceImpl | deleteSalary | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, SalaryEntity>> getSalary(
      SalaryQuery salaryQuery) async {
    try {
      final String? salaryId = salaryQuery.salaryId;

      final String? shopId = salaryQuery.shopId;

      final String? staffId = salaryQuery.staffId;

      if (salaryId == null || shopId == null || staffId == null) {
        return const Left<FireStoreDbFailure, SalaryEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final SalaryEntity? salary =
          await iSalaryServiceFireStoreDataSource.getSalary(
        salaryId: salaryId,
        shopId: shopId,
        staffId: staffId,
      );

      if (salary == null) {
        return const Left<DbFailure, SalaryEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, SalaryEntity>(salary);
    } catch (e) {
      debugPrint(
          'SalaryRepositoryFireStoreDataSourceImpl | getSalary | error: $e');
      return const Left<DbFailure, SalaryEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, List<SalaryEntity>>> getAllSalaries(
      SalaryListQuery salaryListQuery) async {
    try {
      final String? shopId = salaryListQuery.shopId;

      final String? staffId = salaryListQuery.staffId;

      if (shopId == null || staffId == null) {
        return const Left<FireStoreDbFailure, List<SalaryEntity>>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }

      final List<SalaryEntity>? allSalaries =
          await iSalaryServiceFireStoreDataSource.getAllSalaries(
        shopId: shopId,
        staffId: staffId,
      );

      if (allSalaries != null) {
        return Right<IFailure, List<SalaryEntity>>(allSalaries);
      }

      return const Left<DbFailure, List<SalaryEntity>>(
          DbFailure(DbFailureType.dataNotFound));
    } catch (e) {
      debugPrint(
          'SalaryRepositoryFireStoreDataSourceImpl | getAllSalaries | error: $e');
      return const Left<DbFailure, List<SalaryEntity>>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }
}
