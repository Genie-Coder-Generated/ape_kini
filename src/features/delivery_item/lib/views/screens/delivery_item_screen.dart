import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:delivery_item/views/widgets/create_delivery_item_float_btn.dart';

import 'package:delivery_item/views/widgets/delivery_item_app_bar.dart';

import 'package:delivery_item/views/widgets/delivery_item_list_loader.dart';

class DeliveryItemScreen extends StatelessWidget {
  const DeliveryItemScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DeliveryItemAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const DeliveryItemListLoader(),
      ),
      floatingActionButton: const CreateDeliveryItemFloatBtn(),
    );
  }
}
