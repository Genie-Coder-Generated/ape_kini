import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory/assets/mock_data/fake_inventory_data.dart';
import 'package:inventory/view_models/save_inventory_list_cubit/save_inventory_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class InventoryListSaveRequestForm extends StatelessWidget {
  const InventoryListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () => context
            .read<SaveInventoryListCubit>()
            .saveInventories(inventories: fakeInventories),
      ),
    );
  }
}
