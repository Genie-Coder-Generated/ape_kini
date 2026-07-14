import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:order/assets/mock_data/fake_order_data.dart';
import 'package:order/view_models/save_order_list_cubit/save_order_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class OrderListSaveRequestForm extends StatelessWidget {
  const OrderListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () =>
            context.read<SaveOrderListCubit>().saveOrders(orders: fakeOrders),
      ),
    );
  }
}
