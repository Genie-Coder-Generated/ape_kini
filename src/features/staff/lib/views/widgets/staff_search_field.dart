import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:staff/view_models/staff_search_cubit/staff_search_cubit.dart';
import 'package:text_field_builder/text_field_builder.dart';

class StaffSearchField extends StatelessWidget {
  const StaffSearchField({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController searchController =
        TextEditingController(text: '');
    return AppSearchField(
      fieldModel: FieldModel(
        controller: searchController,
        onChanged: (String txt) =>
            context.read<StaffSearchCubit>().filterStaffs(txt),
        onTapSuffixIcon: () =>
            context.read<StaffSearchCubit>().filterStaffs(''),
        radius: 10,
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }
}
