import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:inventory/views/widgets/create_inventory_float_btn.dart';

import 'package:inventory/views/widgets/inventory_app_bar.dart';

import 'package:inventory/views/widgets/inventory_list_loader.dart';

class InventoryScreen extends StatelessWidget {
  const InventoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const InventoryAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const InventoryListLoader(),
      ),
      floatingActionButton: const CreateInventoryFloatBtn(),
    );
  }
}
