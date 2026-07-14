import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:due/applications/data/models/due_form_data.dart';
import 'package:due/applications/data/models/due_delete_data.dart';
import 'package:due/applications/data/models/due_list_query.dart';
import 'package:due/applications/data/models/due_query.dart';
import 'package:due/data/data_sources/fire_store_data_sources/i_data_sources/i_due_service_fire_store_data_source.dart';

import '../../data/models/due_model.dart';
import '../entities/due_entity.dart';
import 'i_repositories/i_due_repository.dart';

class DueRepositoryFireStoreDataSourceImpl implements IDueRepository {
  DueRepositoryFireStoreDataSourceImpl(
      {required this.iDueServiceFireStoreDataSource});

  final IDueServiceFireStoreDataSource iDueServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveDue(DueFormData dueFormData) async {
    try {
      DueEntity dueEntity = dueFormData.dueEntity;
      final DueModel dueModel = DueModel.fromJson(dueEntity.toJson());

      final String shopId = dueFormData.shopId;

      final String customerId = dueFormData.customerId;

      final String? dueId = await iDueServiceFireStoreDataSource.saveDue(
        due: dueModel,
        shopId: shopId,
        customerId: customerId,
      );

      if (dueId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(dueId);
    } catch (e) {
      debugPrint('DueRepositoryFireStoreDataSourceImpl | saveDue | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateDue(DueFormData dueFormData) async {
    try {
      DueEntity dueEntity = dueFormData.dueEntity;
      final DueModel dueModel = DueModel.fromJson(dueEntity.toJson());

      final String shopId = dueFormData.shopId;

      final String customerId = dueFormData.customerId;

      bool isUpdated = await iDueServiceFireStoreDataSource.updateDue(
        due: dueModel,
        shopId: shopId,
        customerId: customerId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'DueRepositoryFireStoreDataSourceImpl | updateDue | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteDue(DueDeleteData dueDeleteData) async {
    try {
      String dueId = dueDeleteData.dueId;

      String shopId = dueDeleteData.shopId;

      String customerId = dueDeleteData.customerId;

      bool hasDeleted = await iDueServiceFireStoreDataSource.deleteDue(
        dueId: dueId,
        shopId: shopId,
        customerId: customerId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'DueRepositoryFireStoreDataSourceImpl | deleteDue | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, DueEntity>> getDue(DueQuery dueQuery) async {
    try {
      final String? dueId = dueQuery.dueId;

      final String? shopId = dueQuery.shopId;

      final String? customerId = dueQuery.customerId;

      if (dueId == null || shopId == null || customerId == null) {
        return const Left<FireStoreDbFailure, DueEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final DueEntity? due = await iDueServiceFireStoreDataSource.getDue(
        dueId: dueId,
        shopId: shopId,
        customerId: customerId,
      );

      if (due == null) {
        return const Left<DbFailure, DueEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, DueEntity>(due);
    } catch (e) {
      debugPrint('DueRepositoryFireStoreDataSourceImpl | getDue | error: $e');
      return const Left<DbFailure, DueEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<DueEntity>>> getStreamAllDues(DueListQuery dueListQuery) {
    try {
      final String? shopId = dueListQuery.shopId;

      final String? customerId = dueListQuery.customerId;

      if (shopId == null || customerId == null) {
        return none();
      }

      return optionOf<Stream<List<DueEntity>>>(
          iDueServiceFireStoreDataSource.getStreamAllDues(
        shopId: shopId,
        customerId: customerId,
      ));
    } catch (e) {
      debugPrint(
          'DueRepositoryFireStoreDataSourceImpl | getStreamAllDues | error: $e');
      return none();
    }
  }
}
