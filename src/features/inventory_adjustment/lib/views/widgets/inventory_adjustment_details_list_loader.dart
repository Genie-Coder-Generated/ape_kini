import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:inventory_adjustment/domain/entities/inventory_adjustment_entity.dart';
import 'package:inventory_adjustment/view_models/inventory_adjustment_list_cubit/inventory_adjustment_list_cubit.dart';
import 'package:inventory_adjustment/views/widgets/inventory_adjustment_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class InventoryAdjustmentDetailsListLoader extends StatelessWidget {
  const InventoryAdjustmentDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<InventoryAdjustmentListCubit,
            InventoryAdjustmentListState>(
        bloc: context.read<InventoryAdjustmentListCubit>()
          ..loadAllInventoryAdjustments(),
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is InventoryAdjustmentListLoaded) {
            final List<InventoryAdjustmentEntity> inventoryAdjustments =
                state.inventoryAdjustmentList;
            debugPrint(
                'InventoryAdjustmentList | inventoryAdjustments length: ${inventoryAdjustments.length}');

            return InventoryAdjustmentDetailsListBuilder(
                inventoryAdjustments: inventoryAdjustments);
          } else if (state is InventoryAdjustmentListLoading) {
            return const BuildLoading();
          } else if (state is InventoryAdjustmentListLoadingFailed) {
            return ErrorMsgBuilder(title: state.message);
          } else {
            return const StateMessageBuilder(
                title: 'No InventoryAdjustment Available.');
          }
        });
  }
}
