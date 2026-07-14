import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cart_item/assets/mock_data/fake_cart_item_data.dart';
import 'package:cart_item/view_models/save_cart_item_list_cubit/save_cart_item_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class CartItemListSaveRequestForm extends StatelessWidget {
  const CartItemListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () => context
            .read<SaveCartItemListCubit>()
            .saveCartItems(cartItems: fakeCartItems),
      ),
    );
  }
}
