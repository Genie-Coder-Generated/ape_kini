import 'package:flutter/material.dart';
import 'package:cart_item/domain/entities/cart_item_entity.dart';
import 'package:cart_item/views/widgets/cart_item_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class CartItemDetailsListBuilder extends StatelessWidget {
  const CartItemDetailsListBuilder({super.key, required this.cartItems});

  final List<CartItemEntity> cartItems;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<CartItemEntity>(
      child: Column(
        children: cartItems
            .map((CartItemEntity cartItem) =>
                CartItemDetailsListItem(cartItem: cartItem))
            .toList(),
      ),
    );
  }
}
