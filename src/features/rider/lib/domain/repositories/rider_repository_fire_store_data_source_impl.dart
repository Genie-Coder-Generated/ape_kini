import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:rider/applications/data/models/rider_form_data.dart';
import 'package:rider/applications/data/models/rider_delete_data.dart';
import 'package:rider/applications/data/models/rider_list_query.dart';
import 'package:rider/applications/data/models/rider_query.dart';
import 'package:rider/data/data_sources/fire_store_data_sources/i_data_sources/i_rider_service_fire_store_data_source.dart';

import '../../data/models/rider_model.dart';
import '../entities/rider_entity.dart';
import 'i_repositories/i_rider_repository.dart';

class RiderRepositoryFireStoreDataSourceImpl implements IRiderRepository {
  RiderRepositoryFireStoreDataSourceImpl(
      {required this.iRiderServiceFireStoreDataSource});

  final IRiderServiceFireStoreDataSource iRiderServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveRider(
      RiderFormData riderFormData) async {
    try {
      RiderEntity riderEntity = riderFormData.riderEntity;
      final RiderModel riderModel = RiderModel.fromJson(riderEntity.toJson());

      final String? riderId = await iRiderServiceFireStoreDataSource.saveRider(
        rider: riderModel,
      );

      if (riderId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(riderId);
    } catch (e) {
      debugPrint(
          'RiderRepositoryFireStoreDataSourceImpl | saveRider | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateRider(
      RiderFormData riderFormData) async {
    try {
      RiderEntity riderEntity = riderFormData.riderEntity;
      final RiderModel riderModel = RiderModel.fromJson(riderEntity.toJson());

      bool isUpdated = await iRiderServiceFireStoreDataSource.updateRider(
        rider: riderModel,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'RiderRepositoryFireStoreDataSourceImpl | updateRider | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteRider(
      RiderDeleteData riderDeleteData) async {
    try {
      String riderId = riderDeleteData.riderId;

      bool hasDeleted = await iRiderServiceFireStoreDataSource.deleteRider(
        riderId: riderId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'RiderRepositoryFireStoreDataSourceImpl | deleteRider | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, RiderEntity>> getRider(RiderQuery riderQuery) async {
    try {
      final String? riderId = riderQuery.riderId;

      if (riderId == null) {
        return const Left<FireStoreDbFailure, RiderEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final RiderEntity? rider =
          await iRiderServiceFireStoreDataSource.getRider(
        riderId: riderId,
      );

      if (rider == null) {
        return const Left<DbFailure, RiderEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, RiderEntity>(rider);
    } catch (e) {
      debugPrint(
          'RiderRepositoryFireStoreDataSourceImpl | getRider | error: $e');
      return const Left<DbFailure, RiderEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<RiderEntity>>> getStreamAllRiders(
      RiderListQuery riderListQuery) {
    try {
      return optionOf<Stream<List<RiderEntity>>>(
          iRiderServiceFireStoreDataSource.getStreamAllRiders());
    } catch (e) {
      debugPrint(
          'RiderRepositoryFireStoreDataSourceImpl | getStreamAllRiders | error: $e');
      return none();
    }
  }
}
