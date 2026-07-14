import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory/view_models/inventory_search_cubit/inventory_search_cubit.dart';
import 'package:text_field_builder/text_field_builder.dart';

class InventorySearchField extends StatelessWidget {
  const InventorySearchField({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController searchController =
        TextEditingController(text: '');
    return AppSearchField(
      fieldModel: FieldModel(
        controller: searchController,
        onChanged: (String txt) =>
            context.read<InventorySearchCubit>().filterInventories(txt),
        onTapSuffixIcon: () =>
            context.read<InventorySearchCubit>().filterInventories(''),
        radius: 10,
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }
}
