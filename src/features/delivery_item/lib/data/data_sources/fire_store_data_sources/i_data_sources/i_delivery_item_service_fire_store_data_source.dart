import 'package:delivery_item/data/models/delivery_item_model.dart';
import 'package:delivery_item/domain/entities/delivery_item_entity.dart';

abstract class IDeliveryItemServiceFireStoreDataSource {
  Future<String?> saveDeliveryItem({
    required DeliveryItemModel deliveryItem,
    required String shopId,
    required String branchId,
    required String deliveryId,
  });

  Future<bool> updateDeliveryItem({
    required DeliveryItemModel deliveryItem,
    required String shopId,
    required String branchId,
    required String deliveryId,
  });

  Future<bool> deleteDeliveryItem({
    required String deliveryItemId,
    required String shopId,
    required String branchId,
    required String deliveryId,
  });

  Future<DeliveryItemEntity?> getDeliveryItem({
    required String deliveryItemId,
    required String shopId,
    required String branchId,
    required String deliveryId,
  });

  Stream<List<DeliveryItemEntity>>? getStreamAllDeliveryItems({
    required String shopId,
    required String branchId,
    required String deliveryId,
  });
}
