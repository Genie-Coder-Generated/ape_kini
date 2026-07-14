import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:inventory_adjustment/views/widgets/create_inventory_adjustment_float_btn.dart';

import 'package:inventory_adjustment/views/widgets/inventory_adjustment_app_bar.dart';

import 'package:inventory_adjustment/views/widgets/inventory_adjustment_list_loader.dart';

class InventoryAdjustmentScreen extends StatelessWidget {
  const InventoryAdjustmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const InventoryAdjustmentAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const InventoryAdjustmentListLoader(),
      ),
      floatingActionButton: const CreateInventoryAdjustmentFloatBtn(),
    );
  }
}
