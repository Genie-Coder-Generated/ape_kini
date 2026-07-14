import 'package:delivery/data/models/delivery_model.dart';
import 'package:delivery/domain/entities/delivery_entity.dart';

extension DeliveryModelToEntity on DeliveryModel {
  DeliveryEntity toEntity() {
    return DeliveryEntity(
        id: id,
        proofOfDeliveryImgUrl: proofOfDeliveryImgUrl,
        customerSignatureImgUrl: customerSignatureImgUrl,
        deliveryFee: deliveryFee,
        riderCommission: riderCommission,
        totalPrice: totalPrice,
        assignedAt: assignedAt,
        pickedAt: pickedAt,
        completedAt: completedAt,
        rider: rider,
        deliveredByType: deliveredByType,
        deliveryStatus: deliveryStatus,
        deliveryNotes: deliveryNotes);
  }
}

extension DeliveryEntityToModel on DeliveryEntity {
  DeliveryModel toModel() {
    return DeliveryModel(
        id: id,
        proofOfDeliveryImgUrl: proofOfDeliveryImgUrl,
        customerSignatureImgUrl: customerSignatureImgUrl,
        deliveryFee: deliveryFee,
        riderCommission: riderCommission,
        totalPrice: totalPrice,
        assignedAt: assignedAt,
        pickedAt: pickedAt,
        completedAt: completedAt,
        rider: rider,
        deliveredByType: deliveredByType,
        deliveryStatus: deliveryStatus,
        deliveryNotes: deliveryNotes);
  }
}
