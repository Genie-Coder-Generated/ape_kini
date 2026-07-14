import 'package:equatable/equatable.dart';
import 'package:cart_item/domain/entities/cart_item_entity.dart';

class CartItemFormData extends Equatable {
  final CartItemEntity cartItemEntity;

  final String shopId;

  const CartItemFormData({
    required this.cartItemEntity,
    required this.shopId,
  });

  @override
  List<Object?> get props => [
        cartItemEntity,
        shopId,
      ];
}
