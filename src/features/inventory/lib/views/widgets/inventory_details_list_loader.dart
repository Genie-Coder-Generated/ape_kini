import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:inventory/domain/entities/inventory_entity.dart';
import 'package:inventory/view_models/inventory_list_cubit/inventory_list_cubit.dart';
import 'package:inventory/views/widgets/inventory_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class InventoryDetailsListLoader extends StatelessWidget {
  const InventoryDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<InventoryListCubit, InventoryListState>(
        bloc: context.read<InventoryListCubit>()..loadAllInventories(),
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is InventoryListLoaded) {
            final List<InventoryEntity> inventories = state.inventoryList;
            debugPrint(
                'InventoryList | inventories length: ${inventories.length}');

            return InventoryDetailsListBuilder(inventories: inventories);
          } else if (state is InventoryListLoading) {
            return const BuildLoading();
          } else if (state is InventoryListLoadingFailed) {
            return ErrorMsgBuilder(title: state.message);
          } else {
            return const StateMessageBuilder(title: 'No Inventory Available.');
          }
        });
  }
}
