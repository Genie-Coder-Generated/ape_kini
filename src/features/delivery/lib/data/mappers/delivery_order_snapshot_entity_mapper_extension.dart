import 'package:delivery/data/models/delivery_order_snapshot_model.dart';
import 'package:delivery/domain/entities/delivery_order_snapshot_entity.dart';

extension DeliveryOrderSnapshotModelToEntity on DeliveryOrderSnapshotModel {
  DeliveryOrderSnapshotEntity toEntity() {
    return DeliveryOrderSnapshotEntity(
        orderId: orderId,
        totalItems: totalItems,
        payableAmount: payableAmount,
        deliveredAt: deliveredAt,
        deliveryAddress: deliveryAddress,
        orderType: orderType,
        customerName: customerName,
        customerPhone: customerPhone,
        deliveryNote: deliveryNote,
        proofOfDelivery: proofOfDelivery,
        customerSignature: customerSignature);
  }
}

extension DeliveryOrderSnapshotEntityToModel on DeliveryOrderSnapshotEntity {
  DeliveryOrderSnapshotModel toModel() {
    return DeliveryOrderSnapshotModel(
        orderId: orderId,
        totalItems: totalItems,
        payableAmount: payableAmount,
        deliveredAt: deliveredAt,
        deliveryAddress: deliveryAddress,
        orderType: orderType,
        customerName: customerName,
        customerPhone: customerPhone,
        deliveryNote: deliveryNote,
        proofOfDelivery: proofOfDelivery,
        customerSignature: customerSignature);
  }
}
