import 'package:delivery_history/applications/data/models/delivery_history_delete_data.dart';
import 'package:delivery_history/applications/data/models/delivery_history_form_data.dart';
import 'package:delivery_history/domain/entities/delivery_history_entity.dart';

import 'i_builder/i_delivery_history_data_builder.dart';

class DeliveryHistoryDataBuilder implements IDeliveryHistoryDataBuilder {
  const DeliveryHistoryDataBuilder();

  @override
  DeliveryHistoryFormData? buildFormData({
    required DeliveryHistoryEntity? deliveryHistoryEntity,
    required String? riderId,
  }) {
    if (deliveryHistoryEntity == null || riderId == null || riderId.isEmpty) {
      return null;
    }

    return DeliveryHistoryFormData(
      deliveryHistoryEntity: deliveryHistoryEntity,
      riderId: riderId,
    );
  }

  @override
  DeliveryHistoryDeleteData? buildDeleteData({
    required String? deliveryHistoryId,
    required String? riderId,
  }) {
    if (deliveryHistoryId == null || riderId == null || riderId.isEmpty) {
      return null;
    }

    return DeliveryHistoryDeleteData(
      deliveryHistoryId: deliveryHistoryId,
      riderId: riderId,
    );
  }
}
