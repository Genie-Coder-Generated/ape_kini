import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:delivery/views/widgets/create_delivery_float_btn.dart';

import 'package:delivery/views/widgets/delivery_app_bar.dart';

import 'package:delivery/views/widgets/delivery_list_loader.dart';

class DeliveryScreen extends StatelessWidget {
  const DeliveryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DeliveryAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const DeliveryListLoader(),
      ),
      floatingActionButton: const CreateDeliveryFloatBtn(),
    );
  }
}
