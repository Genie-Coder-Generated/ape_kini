import 'package:flutter/material.dart';
import 'package:cart/domain/entities/cart_entity.dart';
import 'package:cart/views/widgets/cart_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class CartDetailsListBuilder extends StatelessWidget {
  const CartDetailsListBuilder({super.key, required this.carts});

  final List<CartEntity> carts;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<CartEntity>(
      child: Column(
        children: carts
            .map((CartEntity cart) => CartDetailsListItem(cart: cart))
            .toList(),
      ),
    );
  }
}
