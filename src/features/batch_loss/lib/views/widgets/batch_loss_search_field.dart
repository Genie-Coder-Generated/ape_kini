import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:batch_loss/view_models/batch_loss_search_cubit/batch_loss_search_cubit.dart';
import 'package:text_field_builder/text_field_builder.dart';

class BatchLossSearchField extends StatelessWidget {
  const BatchLossSearchField({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController searchController =
        TextEditingController(text: '');
    return AppSearchField(
      fieldModel: FieldModel(
        controller: searchController,
        onChanged: (String txt) =>
            context.read<BatchLossSearchCubit>().filterBatchLosss(txt),
        onTapSuffixIcon: () =>
            context.read<BatchLossSearchCubit>().filterBatchLosss(''),
        radius: 10,
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }
}
