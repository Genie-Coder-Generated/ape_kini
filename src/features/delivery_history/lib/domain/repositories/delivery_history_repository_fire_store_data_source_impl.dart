import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:delivery_history/applications/data/models/delivery_history_form_data.dart';
import 'package:delivery_history/applications/data/models/delivery_history_delete_data.dart';
import 'package:delivery_history/applications/data/models/delivery_history_list_query.dart';
import 'package:delivery_history/applications/data/models/delivery_history_query.dart';
import 'package:delivery_history/data/data_sources/fire_store_data_sources/i_data_sources/i_delivery_history_service_fire_store_data_source.dart';

import '../../data/models/delivery_history_model.dart';
import '../entities/delivery_history_entity.dart';
import 'i_repositories/i_delivery_history_repository.dart';

class DeliveryHistoryRepositoryFireStoreDataSourceImpl
    implements IDeliveryHistoryRepository {
  DeliveryHistoryRepositoryFireStoreDataSourceImpl(
      {required this.iDeliveryHistoryServiceFireStoreDataSource});

  final IDeliveryHistoryServiceFireStoreDataSource
      iDeliveryHistoryServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveDeliveryHistory(
      DeliveryHistoryFormData deliveryHistoryFormData) async {
    try {
      DeliveryHistoryEntity deliveryHistoryEntity =
          deliveryHistoryFormData.deliveryHistoryEntity;
      final DeliveryHistoryModel deliveryHistoryModel =
          DeliveryHistoryModel.fromJson(deliveryHistoryEntity.toJson());

      final String riderId = deliveryHistoryFormData.riderId;

      final String? deliveryHistoryId =
          await iDeliveryHistoryServiceFireStoreDataSource.saveDeliveryHistory(
        deliveryHistory: deliveryHistoryModel,
        riderId: riderId,
      );

      if (deliveryHistoryId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(deliveryHistoryId);
    } catch (e) {
      debugPrint(
          'DeliveryHistoryRepositoryFireStoreDataSourceImpl | saveDeliveryHistory | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateDeliveryHistory(
      DeliveryHistoryFormData deliveryHistoryFormData) async {
    try {
      DeliveryHistoryEntity deliveryHistoryEntity =
          deliveryHistoryFormData.deliveryHistoryEntity;
      final DeliveryHistoryModel deliveryHistoryModel =
          DeliveryHistoryModel.fromJson(deliveryHistoryEntity.toJson());

      final String riderId = deliveryHistoryFormData.riderId;

      bool isUpdated = await iDeliveryHistoryServiceFireStoreDataSource
          .updateDeliveryHistory(
        deliveryHistory: deliveryHistoryModel,
        riderId: riderId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'DeliveryHistoryRepositoryFireStoreDataSourceImpl | updateDeliveryHistory | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteDeliveryHistory(
      DeliveryHistoryDeleteData deliveryHistoryDeleteData) async {
    try {
      String deliveryHistoryId = deliveryHistoryDeleteData.deliveryHistoryId;

      String riderId = deliveryHistoryDeleteData.riderId;

      bool hasDeleted = await iDeliveryHistoryServiceFireStoreDataSource
          .deleteDeliveryHistory(
        deliveryHistoryId: deliveryHistoryId,
        riderId: riderId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'DeliveryHistoryRepositoryFireStoreDataSourceImpl | deleteDeliveryHistory | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, DeliveryHistoryEntity>> getDeliveryHistory(
      DeliveryHistoryQuery deliveryHistoryQuery) async {
    try {
      final String? deliveryHistoryId = deliveryHistoryQuery.deliveryHistoryId;

      final String? riderId = deliveryHistoryQuery.riderId;

      if (deliveryHistoryId == null || riderId == null) {
        return const Left<FireStoreDbFailure, DeliveryHistoryEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final DeliveryHistoryEntity? deliveryHistory =
          await iDeliveryHistoryServiceFireStoreDataSource.getDeliveryHistory(
        deliveryHistoryId: deliveryHistoryId,
        riderId: riderId,
      );

      if (deliveryHistory == null) {
        return const Left<DbFailure, DeliveryHistoryEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, DeliveryHistoryEntity>(deliveryHistory);
    } catch (e) {
      debugPrint(
          'DeliveryHistoryRepositoryFireStoreDataSourceImpl | getDeliveryHistory | error: $e');
      return const Left<DbFailure, DeliveryHistoryEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<DeliveryHistoryEntity>>> getStreamAllDeliveryHistories(
      DeliveryHistoryListQuery deliveryHistoryListQuery) {
    try {
      final String? riderId = deliveryHistoryListQuery.riderId;

      if (riderId == null) {
        return none();
      }

      return optionOf<Stream<List<DeliveryHistoryEntity>>>(
          iDeliveryHistoryServiceFireStoreDataSource
              .getStreamAllDeliveryHistories(
        riderId: riderId,
      ));
    } catch (e) {
      debugPrint(
          'DeliveryHistoryRepositoryFireStoreDataSourceImpl | getStreamAllDeliveryHistories | error: $e');
      return none();
    }
  }
}
