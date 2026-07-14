import 'package:delivery_history/data/models/delivery_history_model.dart';
import 'package:delivery_history/domain/entities/delivery_history_entity.dart';

extension DeliveryHistoryModelToEntity on DeliveryHistoryModel {
  DeliveryHistoryEntity toEntity() {
    return DeliveryHistoryEntity(
        orderId: orderId,
        id: id,
        deliveryFee: deliveryFee,
        tipAmount: tipAmount,
        distanceKm: distanceKm,
        pickedUpAt: pickedUpAt,
        deliveredAt: deliveredAt,
        createdAt: createdAt,
        customer: customer,
        shop: shop,
        deliveryOutcome: deliveryOutcome,
        notes: notes);
  }
}

extension DeliveryHistoryEntityToModel on DeliveryHistoryEntity {
  DeliveryHistoryModel toModel() {
    return DeliveryHistoryModel(
        orderId: orderId,
        id: id,
        deliveryFee: deliveryFee,
        tipAmount: tipAmount,
        distanceKm: distanceKm,
        pickedUpAt: pickedUpAt,
        deliveredAt: deliveredAt,
        createdAt: createdAt,
        customer: customer,
        shop: shop,
        deliveryOutcome: deliveryOutcome,
        notes: notes);
  }
}
