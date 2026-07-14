import 'package:cart_item/data/models/cart_item_model.dart';
import 'package:cart_item/domain/entities/cart_item_entity.dart';

extension CartItemModelToEntity on CartItemModel {
  CartItemEntity toEntity() {
    return CartItemEntity(
        id: id,
        quantity: quantity,
        totalWeight: totalWeight,
        subTotal: subTotal,
        totalDiscount: totalDiscount,
        totalVat: totalVat,
        grandTotal: grandTotal,
        addedAt: addedAt,
        updatedAt: updatedAt,
        product: product,
        selectedUnit: selectedUnit);
  }
}

extension CartItemEntityToModel on CartItemEntity {
  CartItemModel toModel() {
    return CartItemModel(
        id: id,
        quantity: quantity,
        totalWeight: totalWeight,
        subTotal: subTotal,
        totalDiscount: totalDiscount,
        totalVat: totalVat,
        grandTotal: grandTotal,
        addedAt: addedAt,
        updatedAt: updatedAt,
        product: product,
        selectedUnit: selectedUnit);
  }
}
