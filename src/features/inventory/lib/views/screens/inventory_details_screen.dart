import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:inventory/views/widgets/create_inventory_float_btn.dart';

import 'package:inventory/views/widgets/inventory_details_app_bar.dart';

import 'package:inventory/views/widgets/build_inventory_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory/view_models/inventory_selection_cubit/inventory_selection_cubit.dart';

class InventoryDetailsScreen extends StatelessWidget {
  const InventoryDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<InventorySelectionCubit>().unSelectInventory(),
      child: Scaffold(
        appBar: const InventoryDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildInventoryDetails(),
        ),
        floatingActionButton: const CreateInventoryFloatBtn(),
      ),
    );
  }
}
