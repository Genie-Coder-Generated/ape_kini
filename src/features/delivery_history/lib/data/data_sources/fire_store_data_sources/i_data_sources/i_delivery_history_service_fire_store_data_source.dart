import 'package:delivery_history/data/models/delivery_history_model.dart';
import 'package:delivery_history/domain/entities/delivery_history_entity.dart';

abstract class IDeliveryHistoryServiceFireStoreDataSource {
  Future<String?> saveDeliveryHistory({
    required DeliveryHistoryModel deliveryHistory,
    required String riderId,
  });

  Future<bool> updateDeliveryHistory({
    required DeliveryHistoryModel deliveryHistory,
    required String riderId,
  });

  Future<bool> deleteDeliveryHistory({
    required String deliveryHistoryId,
    required String riderId,
  });

  Future<DeliveryHistoryEntity?> getDeliveryHistory({
    required String deliveryHistoryId,
    required String riderId,
  });

  Stream<List<DeliveryHistoryEntity>>? getStreamAllDeliveryHistories({
    required String riderId,
  });
}
