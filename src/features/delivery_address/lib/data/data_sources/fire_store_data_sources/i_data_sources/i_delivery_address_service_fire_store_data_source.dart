import 'package:delivery_address/data/models/delivery_address_model.dart';
import 'package:delivery_address/domain/entities/delivery_address_entity.dart';

abstract class IDeliveryAddressServiceFireStoreDataSource {
  Future<String?> saveDeliveryAddress({
    required DeliveryAddressModel deliveryAddress,
    required String userId,
  });

  Future<bool> updateDeliveryAddress({
    required DeliveryAddressModel deliveryAddress,
    required String userId,
  });

  Future<bool> deleteDeliveryAddress({
    required String deliveryAddressId,
    required String userId,
  });

  Future<DeliveryAddressEntity?> getDeliveryAddress({
    required String deliveryAddressId,
    required String userId,
  });

  Stream<List<DeliveryAddressEntity>>? getStreamAllDeliveryAddresss({
    required String userId,
  });
}
