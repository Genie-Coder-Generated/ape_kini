import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:cart/domain/entities/cart_entity.dart';
import 'package:cart/view_models/cart_list_cubit/cart_list_cubit.dart';
import 'package:cart/views/widgets/cart_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class CartDetailsListLoader extends StatelessWidget {
  const CartDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartListCubit, CartListState>(
        bloc: context.read<CartListCubit>()..loadAllCarts(),
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is CartListLoaded) {
            final List<CartEntity> carts = state.cartList;
            debugPrint('CartList | carts length: ${carts.length}');

            return CartDetailsListBuilder(carts: carts);
          } else if (state is CartListLoading) {
            return const BuildLoading();
          } else if (state is CartListLoadingFailed) {
            return ErrorMsgBuilder(title: state.message);
          } else {
            return const StateMessageBuilder(title: 'No Cart Available.');
          }
        });
  }
}
