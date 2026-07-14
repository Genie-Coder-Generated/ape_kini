import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:delivery_address/views/widgets/create_delivery_address_float_btn.dart';

import 'package:delivery_address/views/widgets/delivery_address_app_bar.dart';

import 'package:delivery_address/views/widgets/delivery_address_list_loader.dart';

class DeliveryAddressScreen extends StatelessWidget {
  const DeliveryAddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DeliveryAddressAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const DeliveryAddressListLoader(),
      ),
      floatingActionButton: const CreateDeliveryAddressFloatBtn(),
    );
  }
}
