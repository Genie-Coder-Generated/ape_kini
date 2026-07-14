import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:delivery/applications/data/models/delivery_form_data.dart';
import 'package:delivery/applications/data/models/delivery_delete_data.dart';
import 'package:delivery/applications/data/models/delivery_list_query.dart';
import 'package:delivery/applications/data/models/delivery_query.dart';
import 'package:delivery/data/data_sources/fire_store_data_sources/i_data_sources/i_delivery_service_fire_store_data_source.dart';

import '../../data/models/delivery_model.dart';
import '../entities/delivery_entity.dart';
import 'i_repositories/i_delivery_repository.dart';

class DeliveryRepositoryFireStoreDataSourceImpl implements IDeliveryRepository {
  DeliveryRepositoryFireStoreDataSourceImpl(
      {required this.iDeliveryServiceFireStoreDataSource});

  final IDeliveryServiceFireStoreDataSource iDeliveryServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveDelivery(
      DeliveryFormData deliveryFormData) async {
    try {
      DeliveryEntity deliveryEntity = deliveryFormData.deliveryEntity;
      final DeliveryModel deliveryModel =
          DeliveryModel.fromJson(deliveryEntity.toJson());

      final String shopId = deliveryFormData.shopId;

      final String branchId = deliveryFormData.branchId;

      final String? deliveryId =
          await iDeliveryServiceFireStoreDataSource.saveDelivery(
        delivery: deliveryModel,
        shopId: shopId,
        branchId: branchId,
      );

      if (deliveryId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(deliveryId);
    } catch (e) {
      debugPrint(
          'DeliveryRepositoryFireStoreDataSourceImpl | saveDelivery | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateDelivery(
      DeliveryFormData deliveryFormData) async {
    try {
      DeliveryEntity deliveryEntity = deliveryFormData.deliveryEntity;
      final DeliveryModel deliveryModel =
          DeliveryModel.fromJson(deliveryEntity.toJson());

      final String shopId = deliveryFormData.shopId;

      final String branchId = deliveryFormData.branchId;

      bool isUpdated = await iDeliveryServiceFireStoreDataSource.updateDelivery(
        delivery: deliveryModel,
        shopId: shopId,
        branchId: branchId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'DeliveryRepositoryFireStoreDataSourceImpl | updateDelivery | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteDelivery(
      DeliveryDeleteData deliveryDeleteData) async {
    try {
      String deliveryId = deliveryDeleteData.deliveryId;

      String shopId = deliveryDeleteData.shopId;

      String branchId = deliveryDeleteData.branchId;

      bool hasDeleted =
          await iDeliveryServiceFireStoreDataSource.deleteDelivery(
        deliveryId: deliveryId,
        shopId: shopId,
        branchId: branchId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'DeliveryRepositoryFireStoreDataSourceImpl | deleteDelivery | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, DeliveryEntity>> getDelivery(
      DeliveryQuery deliveryQuery) async {
    try {
      final String? deliveryId = deliveryQuery.deliveryId;

      final String? shopId = deliveryQuery.shopId;

      final String? branchId = deliveryQuery.branchId;

      if (deliveryId == null || shopId == null || branchId == null) {
        return const Left<FireStoreDbFailure, DeliveryEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final DeliveryEntity? delivery =
          await iDeliveryServiceFireStoreDataSource.getDelivery(
        deliveryId: deliveryId,
        shopId: shopId,
        branchId: branchId,
      );

      if (delivery == null) {
        return const Left<DbFailure, DeliveryEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, DeliveryEntity>(delivery);
    } catch (e) {
      debugPrint(
          'DeliveryRepositoryFireStoreDataSourceImpl | getDelivery | error: $e');
      return const Left<DbFailure, DeliveryEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<DeliveryEntity>>> getStreamAllDeliveries(
      DeliveryListQuery deliveryListQuery) {
    try {
      final String? shopId = deliveryListQuery.shopId;

      final String? branchId = deliveryListQuery.branchId;

      if (shopId == null || branchId == null) {
        return none();
      }

      return optionOf<Stream<List<DeliveryEntity>>>(
          iDeliveryServiceFireStoreDataSource.getStreamAllDeliveries(
        shopId: shopId,
        branchId: branchId,
      ));
    } catch (e) {
      debugPrint(
          'DeliveryRepositoryFireStoreDataSourceImpl | getStreamAllDeliveries | error: $e');
      return none();
    }
  }
}
