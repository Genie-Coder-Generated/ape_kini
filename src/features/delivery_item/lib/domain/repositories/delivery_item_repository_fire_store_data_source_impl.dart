import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:delivery_item/applications/data/models/delivery_item_form_data.dart';
import 'package:delivery_item/applications/data/models/delivery_item_delete_data.dart';
import 'package:delivery_item/applications/data/models/delivery_item_list_query.dart';
import 'package:delivery_item/applications/data/models/delivery_item_query.dart';
import 'package:delivery_item/data/data_sources/fire_store_data_sources/i_data_sources/i_delivery_item_service_fire_store_data_source.dart';

import '../../data/models/delivery_item_model.dart';
import '../entities/delivery_item_entity.dart';
import 'i_repositories/i_delivery_item_repository.dart';

class DeliveryItemRepositoryFireStoreDataSourceImpl
    implements IDeliveryItemRepository {
  DeliveryItemRepositoryFireStoreDataSourceImpl(
      {required this.iDeliveryItemServiceFireStoreDataSource});

  final IDeliveryItemServiceFireStoreDataSource
      iDeliveryItemServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveDeliveryItem(
      DeliveryItemFormData deliveryItemFormData) async {
    try {
      DeliveryItemEntity deliveryItemEntity =
          deliveryItemFormData.deliveryItemEntity;
      final DeliveryItemModel deliveryItemModel =
          DeliveryItemModel.fromJson(deliveryItemEntity.toJson());

      final String shopId = deliveryItemFormData.shopId;

      final String branchId = deliveryItemFormData.branchId;

      final String deliveryId = deliveryItemFormData.deliveryId;

      final String? deliveryItemId =
          await iDeliveryItemServiceFireStoreDataSource.saveDeliveryItem(
        deliveryItem: deliveryItemModel,
        shopId: shopId,
        branchId: branchId,
        deliveryId: deliveryId,
      );

      if (deliveryItemId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(deliveryItemId);
    } catch (e) {
      debugPrint(
          'DeliveryItemRepositoryFireStoreDataSourceImpl | saveDeliveryItem | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateDeliveryItem(
      DeliveryItemFormData deliveryItemFormData) async {
    try {
      DeliveryItemEntity deliveryItemEntity =
          deliveryItemFormData.deliveryItemEntity;
      final DeliveryItemModel deliveryItemModel =
          DeliveryItemModel.fromJson(deliveryItemEntity.toJson());

      final String shopId = deliveryItemFormData.shopId;

      final String branchId = deliveryItemFormData.branchId;

      final String deliveryId = deliveryItemFormData.deliveryId;

      bool isUpdated =
          await iDeliveryItemServiceFireStoreDataSource.updateDeliveryItem(
        deliveryItem: deliveryItemModel,
        shopId: shopId,
        branchId: branchId,
        deliveryId: deliveryId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'DeliveryItemRepositoryFireStoreDataSourceImpl | updateDeliveryItem | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteDeliveryItem(
      DeliveryItemDeleteData deliveryItemDeleteData) async {
    try {
      String deliveryItemId = deliveryItemDeleteData.deliveryItemId;

      String shopId = deliveryItemDeleteData.shopId;

      String branchId = deliveryItemDeleteData.branchId;

      String deliveryId = deliveryItemDeleteData.deliveryId;

      bool hasDeleted =
          await iDeliveryItemServiceFireStoreDataSource.deleteDeliveryItem(
        deliveryItemId: deliveryItemId,
        shopId: shopId,
        branchId: branchId,
        deliveryId: deliveryId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'DeliveryItemRepositoryFireStoreDataSourceImpl | deleteDeliveryItem | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, DeliveryItemEntity>> getDeliveryItem(
      DeliveryItemQuery deliveryItemQuery) async {
    try {
      final String? deliveryItemId = deliveryItemQuery.deliveryItemId;

      final String? shopId = deliveryItemQuery.shopId;

      final String? branchId = deliveryItemQuery.branchId;

      final String? deliveryId = deliveryItemQuery.deliveryId;

      if (deliveryItemId == null ||
          shopId == null ||
          branchId == null ||
          deliveryId == null) {
        return const Left<FireStoreDbFailure, DeliveryItemEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final DeliveryItemEntity? deliveryItem =
          await iDeliveryItemServiceFireStoreDataSource.getDeliveryItem(
        deliveryItemId: deliveryItemId,
        shopId: shopId,
        branchId: branchId,
        deliveryId: deliveryId,
      );

      if (deliveryItem == null) {
        return const Left<DbFailure, DeliveryItemEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, DeliveryItemEntity>(deliveryItem);
    } catch (e) {
      debugPrint(
          'DeliveryItemRepositoryFireStoreDataSourceImpl | getDeliveryItem | error: $e');
      return const Left<DbFailure, DeliveryItemEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<DeliveryItemEntity>>> getStreamAllDeliveryItems(
      DeliveryItemListQuery deliveryItemListQuery) {
    try {
      final String? shopId = deliveryItemListQuery.shopId;

      final String? branchId = deliveryItemListQuery.branchId;

      final String? deliveryId = deliveryItemListQuery.deliveryId;

      if (shopId == null || branchId == null || deliveryId == null) {
        return none();
      }

      return optionOf<Stream<List<DeliveryItemEntity>>>(
          iDeliveryItemServiceFireStoreDataSource.getStreamAllDeliveryItems(
        shopId: shopId,
        branchId: branchId,
        deliveryId: deliveryId,
      ));
    } catch (e) {
      debugPrint(
          'DeliveryItemRepositoryFireStoreDataSourceImpl | getStreamAllDeliveryItems | error: $e');
      return none();
    }
  }
}
