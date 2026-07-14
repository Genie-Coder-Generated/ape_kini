import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:order/views/widgets/create_order_float_btn.dart';

import 'package:order/views/widgets/order_details_app_bar.dart';

import 'package:order/views/widgets/build_order_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:order/view_models/order_selection_cubit/order_selection_cubit.dart';

class OrderDetailsScreen extends StatelessWidget {
  const OrderDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<OrderSelectionCubit>().unSelectOrder(),
      child: Scaffold(
        appBar: const OrderDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildOrderDetails(),
        ),
        floatingActionButton: const CreateOrderFloatBtn(),
      ),
    );
  }
}
