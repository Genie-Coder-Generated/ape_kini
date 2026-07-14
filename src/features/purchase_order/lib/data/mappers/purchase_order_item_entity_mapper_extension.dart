import 'package:purchase_order/data/models/purchase_order_item_model.dart';
import 'package:purchase_order/domain/entities/purchase_order_item_entity.dart';

extension PurchaseOrderItemModelToEntity on PurchaseOrderItemModel {
  PurchaseOrderItemEntity toEntity() {
    return PurchaseOrderItemEntity(
        productId: productId,
        productName: productName,
        quantity: quantity,
        unitPrice: unitPrice,
        totalPrice: totalPrice,
        receivedQuantity: receivedQuantity);
  }
}

extension PurchaseOrderItemEntityToModel on PurchaseOrderItemEntity {
  PurchaseOrderItemModel toModel() {
    return PurchaseOrderItemModel(
        productId: productId,
        productName: productName,
        quantity: quantity,
        unitPrice: unitPrice,
        totalPrice: totalPrice,
        receivedQuantity: receivedQuantity);
  }
}
