import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:order_item/views/widgets/create_order_item_float_btn.dart';

import 'package:order_item/views/widgets/order_item_details_app_bar.dart';

import 'package:order_item/views/widgets/build_order_item_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:order_item/view_models/order_item_selection_cubit/order_item_selection_cubit.dart';

class OrderItemDetailsScreen extends StatelessWidget {
  const OrderItemDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<OrderItemSelectionCubit>().unSelectOrderItem(),
      child: Scaffold(
        appBar: const OrderItemDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildOrderItemDetails(),
        ),
        floatingActionButton: const CreateOrderItemFloatBtn(),
      ),
    );
  }
}
