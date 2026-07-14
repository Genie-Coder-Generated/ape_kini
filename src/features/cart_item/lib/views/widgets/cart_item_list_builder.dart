import 'package:flutter/material.dart';
import 'package:cart_item/domain/entities/cart_item_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:cart_item/views/widgets/cart_item_list_item.dart';

class CartItemListBuilder extends StatelessWidget {
  const CartItemListBuilder({super.key, required this.cartItems});

  final List<CartItemEntity> cartItems;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<CartItemEntity>(
      listData: cartItems,
      child: (CartItemEntity cartItem) => CartItemListItem(cartItem: cartItem),
    );
  }
}
