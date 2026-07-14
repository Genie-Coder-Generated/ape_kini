import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cart_item/view_models/edit_cart_item_cubit/edit_cart_item_cubit.dart';
import 'package:cart_item/view_models/cart_item_selection_cubit/cart_item_selection_cubit.dart';
import 'package:cart_item/domain/entities/cart_item_entity.dart';
import 'package:cart_item/views/widgets/cart_item_edit_form.dart';

class CartItemEditScreen extends StatelessWidget {
  const CartItemEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartItemSelectionCubit, CartItemSelectionState>(
      builder: (context, state) {
        final CartItemEntity? cartItem = _getSelectedCartItem(state);

        return WidgetInitializer<CartItemEntity?>(
          args: cartItem,
          onInit: (entity) =>
              context.read<EditCartItemCubit>().initialize(entity),
          // CartItem Edit Form to Add or Update CartItem Info
          child: CartItemEditForm(cartItem: cartItem),
        );
      },
    );
  }

  CartItemEntity? _getSelectedCartItem(CartItemSelectionState state) {
    return state is CartItemSelected ? state.cartItemEntity : null;
  }
}
