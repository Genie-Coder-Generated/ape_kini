import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:cart_item/domain/entities/cart_item_entity.dart';
import 'package:cart_item/view_models/cart_item_list_cubit/cart_item_list_cubit.dart';
import 'package:cart_item/views/widgets/cart_item_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class CartItemDetailsListLoader extends StatelessWidget {
  const CartItemDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartItemListCubit, CartItemListState>(
        bloc: context.read<CartItemListCubit>()..loadAllCartItems(),
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is CartItemListLoaded) {
            final List<CartItemEntity> cartItems = state.cartItemList;
            debugPrint('CartItemList | cartItems length: ${cartItems.length}');

            return CartItemDetailsListBuilder(cartItems: cartItems);
          } else if (state is CartItemListLoading) {
            return const BuildLoading();
          } else if (state is CartItemListLoadingFailed) {
            return ErrorMsgBuilder(title: state.message);
          } else {
            return const StateMessageBuilder(title: 'No CartItem Available.');
          }
        });
  }
}
