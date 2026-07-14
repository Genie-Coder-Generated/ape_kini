import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:order/views/widgets/create_order_float_btn.dart';

import 'package:order/views/widgets/order_app_bar.dart';

import 'package:order/views/widgets/order_list_loader.dart';

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const OrderAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const OrderListLoader(),
      ),
      floatingActionButton: const CreateOrderFloatBtn(),
    );
  }
}
