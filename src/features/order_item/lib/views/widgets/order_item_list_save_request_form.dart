import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:order_item/assets/mock_data/fake_order_item_data.dart';
import 'package:order_item/view_models/save_order_item_list_cubit/save_order_item_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class OrderItemListSaveRequestForm extends StatelessWidget {
  const OrderItemListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () => context
            .read<SaveOrderItemListCubit>()
            .saveOrderItems(orderItems: fakeOrderItems),
      ),
    );
  }
}
