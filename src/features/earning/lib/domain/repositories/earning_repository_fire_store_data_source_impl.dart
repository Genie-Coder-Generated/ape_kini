import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:earning/applications/data/models/earning_form_data.dart';
import 'package:earning/applications/data/models/earning_delete_data.dart';
import 'package:earning/applications/data/models/earning_list_query.dart';
import 'package:earning/applications/data/models/earning_query.dart';
import 'package:earning/data/data_sources/fire_store_data_sources/i_data_sources/i_earning_service_fire_store_data_source.dart';

import '../../data/models/earning_model.dart';
import '../entities/earning_entity.dart';
import 'i_repositories/i_earning_repository.dart';

class EarningRepositoryFireStoreDataSourceImpl implements IEarningRepository {
  EarningRepositoryFireStoreDataSourceImpl(
      {required this.iEarningServiceFireStoreDataSource});

  final IEarningServiceFireStoreDataSource iEarningServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveEarning(
      EarningFormData earningFormData) async {
    try {
      EarningEntity earningEntity = earningFormData.earningEntity;
      final EarningModel earningModel =
          EarningModel.fromJson(earningEntity.toJson());

      final String riderId = earningFormData.riderId;

      final String? earningId =
          await iEarningServiceFireStoreDataSource.saveEarning(
        earning: earningModel,
        riderId: riderId,
      );

      if (earningId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(earningId);
    } catch (e) {
      debugPrint(
          'EarningRepositoryFireStoreDataSourceImpl | saveEarning | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateEarning(
      EarningFormData earningFormData) async {
    try {
      EarningEntity earningEntity = earningFormData.earningEntity;
      final EarningModel earningModel =
          EarningModel.fromJson(earningEntity.toJson());

      final String riderId = earningFormData.riderId;

      bool isUpdated = await iEarningServiceFireStoreDataSource.updateEarning(
        earning: earningModel,
        riderId: riderId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'EarningRepositoryFireStoreDataSourceImpl | updateEarning | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteEarning(
      EarningDeleteData earningDeleteData) async {
    try {
      String earningId = earningDeleteData.earningId;

      String riderId = earningDeleteData.riderId;

      bool hasDeleted = await iEarningServiceFireStoreDataSource.deleteEarning(
        earningId: earningId,
        riderId: riderId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'EarningRepositoryFireStoreDataSourceImpl | deleteEarning | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, EarningEntity>> getEarning(
      EarningQuery earningQuery) async {
    try {
      final String? earningId = earningQuery.earningId;

      final String? riderId = earningQuery.riderId;

      if (earningId == null || riderId == null) {
        return const Left<FireStoreDbFailure, EarningEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final EarningEntity? earning =
          await iEarningServiceFireStoreDataSource.getEarning(
        earningId: earningId,
        riderId: riderId,
      );

      if (earning == null) {
        return const Left<DbFailure, EarningEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, EarningEntity>(earning);
    } catch (e) {
      debugPrint(
          'EarningRepositoryFireStoreDataSourceImpl | getEarning | error: $e');
      return const Left<DbFailure, EarningEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<EarningEntity>>> getStreamAllEarnings(
      EarningListQuery earningListQuery) {
    try {
      final String? riderId = earningListQuery.riderId;

      if (riderId == null) {
        return none();
      }

      return optionOf<Stream<List<EarningEntity>>>(
          iEarningServiceFireStoreDataSource.getStreamAllEarnings(
        riderId: riderId,
      ));
    } catch (e) {
      debugPrint(
          'EarningRepositoryFireStoreDataSourceImpl | getStreamAllEarnings | error: $e');
      return none();
    }
  }
}
