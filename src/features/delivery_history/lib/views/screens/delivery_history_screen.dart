import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:delivery_history/views/widgets/create_delivery_history_float_btn.dart';

import 'package:delivery_history/views/widgets/delivery_history_app_bar.dart';

import 'package:delivery_history/views/widgets/delivery_history_list_loader.dart';

class DeliveryHistoryScreen extends StatelessWidget {
  const DeliveryHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DeliveryHistoryAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const DeliveryHistoryListLoader(),
      ),
      floatingActionButton: const CreateDeliveryHistoryFloatBtn(),
    );
  }
}
