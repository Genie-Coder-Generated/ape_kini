import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:inventory_adjustment/views/widgets/create_inventory_adjustment_float_btn.dart';

import 'package:inventory_adjustment/views/widgets/inventory_adjustment_details_app_bar.dart';

import 'package:inventory_adjustment/views/widgets/build_inventory_adjustment_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory_adjustment/view_models/inventory_adjustment_selection_cubit/inventory_adjustment_selection_cubit.dart';

class InventoryAdjustmentDetailsScreen extends StatelessWidget {
  const InventoryAdjustmentDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) => context
          .read<InventoryAdjustmentSelectionCubit>()
          .unSelectInventoryAdjustment(),
      child: Scaffold(
        appBar: const InventoryAdjustmentDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildInventoryAdjustmentDetails(),
        ),
        floatingActionButton: const CreateInventoryAdjustmentFloatBtn(),
      ),
    );
  }
}
