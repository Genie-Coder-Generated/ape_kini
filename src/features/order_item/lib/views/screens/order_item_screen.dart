import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:order_item/views/widgets/create_order_item_float_btn.dart';

import 'package:order_item/views/widgets/order_item_app_bar.dart';

import 'package:order_item/views/widgets/order_item_list_loader.dart';

class OrderItemScreen extends StatelessWidget {
  const OrderItemScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const OrderItemAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const OrderItemListLoader(),
      ),
      floatingActionButton: const CreateOrderItemFloatBtn(),
    );
  }
}
