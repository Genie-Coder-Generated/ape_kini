import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cart/view_models/edit_cart_cubit/edit_cart_cubit.dart';
import 'package:cart/view_models/cart_selection_cubit/cart_selection_cubit.dart';
import 'package:cart/domain/entities/cart_entity.dart';
import 'package:cart/views/widgets/cart_edit_form.dart';

class CartEditScreen extends StatelessWidget {
  const CartEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartSelectionCubit, CartSelectionState>(
      builder: (context, state) {
        final CartEntity? cart = _getSelectedCart(state);

        return WidgetInitializer<CartEntity?>(
          args: cart,
          onInit: (entity) => context.read<EditCartCubit>().initialize(entity),
          // Cart Edit Form to Add or Update Cart Info
          child: CartEditForm(cart: cart),
        );
      },
    );
  }

  CartEntity? _getSelectedCart(CartSelectionState state) {
    return state is CartSelected ? state.cartEntity : null;
  }
}
