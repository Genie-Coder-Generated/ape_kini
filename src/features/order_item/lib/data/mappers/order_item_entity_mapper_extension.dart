import 'package:order_item/data/models/order_item_model.dart';
import 'package:order_item/domain/entities/order_item_entity.dart';

extension OrderItemModelToEntity on OrderItemModel {
  OrderItemEntity toEntity() {
    return OrderItemEntity(
        id: id,
        grandTotal: grandTotal,
        deliveredQuantityGrandTotal: deliveredQuantityGrandTotal,
        orderedQuantity: orderedQuantity,
        deliveredQuantity: deliveredQuantity,
        totalPrice: totalPrice,
        totalDiscount: totalDiscount,
        totalVat: totalVat,
        addedAt: addedAt,
        updatedAt: updatedAt,
        selectedUnit: selectedUnit);
  }
}

extension OrderItemEntityToModel on OrderItemEntity {
  OrderItemModel toModel() {
    return OrderItemModel(
        id: id,
        grandTotal: grandTotal,
        deliveredQuantityGrandTotal: deliveredQuantityGrandTotal,
        orderedQuantity: orderedQuantity,
        deliveredQuantity: deliveredQuantity,
        totalPrice: totalPrice,
        totalDiscount: totalDiscount,
        totalVat: totalVat,
        addedAt: addedAt,
        updatedAt: updatedAt,
        selectedUnit: selectedUnit);
  }
}
