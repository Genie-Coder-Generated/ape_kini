import 'package:cart/data/models/cart_model.dart';
import 'package:cart/domain/entities/cart_entity.dart';

extension CartModelToEntity on CartModel {
  CartEntity toEntity() {
    return CartEntity(
        id: id,
        grandTotal: grandTotal,
        subTotal: subTotal,
        discountTotal: discountTotal,
        vatTotal: vatTotal,
        deliveryCharge: deliveryCharge,
        createdAt: createdAt,
        updatedAt: updatedAt,
        shop: shop,
        customer: customer,
        deliveryAddress: deliveryAddress,
        paymentMethod: paymentMethod);
  }
}

extension CartEntityToModel on CartEntity {
  CartModel toModel() {
    return CartModel(
        id: id,
        grandTotal: grandTotal,
        subTotal: subTotal,
        discountTotal: discountTotal,
        vatTotal: vatTotal,
        deliveryCharge: deliveryCharge,
        createdAt: createdAt,
        updatedAt: updatedAt,
        shop: shop,
        customer: customer,
        deliveryAddress: deliveryAddress,
        paymentMethod: paymentMethod);
  }
}
