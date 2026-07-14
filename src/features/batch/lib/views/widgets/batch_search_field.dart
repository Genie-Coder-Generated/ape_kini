import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:batch/view_models/batch_search_cubit/batch_search_cubit.dart';
import 'package:text_field_builder/text_field_builder.dart';

class BatchSearchField extends StatelessWidget {
  const BatchSearchField({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController searchController =
        TextEditingController(text: '');
    return AppSearchField(
      fieldModel: FieldModel(
        controller: searchController,
        onChanged: (String txt) =>
            context.read<BatchSearchCubit>().filterBatchs(txt),
        onTapSuffixIcon: () =>
            context.read<BatchSearchCubit>().filterBatchs(''),
        radius: 10,
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }
}
