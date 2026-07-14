import 'package:flutter/material.dart';
import 'package:cart/domain/entities/cart_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:cart/views/widgets/cart_list_item.dart';

class CartListBuilder extends StatelessWidget {
  const CartListBuilder({super.key, required this.carts});

  final List<CartEntity> carts;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<CartEntity>(
      listData: carts,
      child: (CartEntity cart) => CartListItem(cart: cart),
    );
  }
}
