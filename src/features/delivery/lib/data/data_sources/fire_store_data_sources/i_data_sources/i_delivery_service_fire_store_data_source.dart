import 'package:delivery/data/models/delivery_model.dart';
import 'package:delivery/domain/entities/delivery_entity.dart';

abstract class IDeliveryServiceFireStoreDataSource {
  Future<String?> saveDelivery({
    required DeliveryModel delivery,
    required String shopId,
    required String branchId,
  });

  Future<bool> updateDelivery({
    required DeliveryModel delivery,
    required String shopId,
    required String branchId,
  });

  Future<bool> deleteDelivery({
    required String deliveryId,
    required String shopId,
    required String branchId,
  });

  Future<DeliveryEntity?> getDelivery({
    required String deliveryId,
    required String shopId,
    required String branchId,
  });

  Stream<List<DeliveryEntity>>? getStreamAllDeliveries({
    required String shopId,
    required String branchId,
  });
}
