import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:revenue/view_models/revenue_search_cubit/revenue_search_cubit.dart';
import 'package:text_field_builder/text_field_builder.dart';

class RevenueSearchField extends StatelessWidget {
  const RevenueSearchField({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController searchController =
        TextEditingController(text: '');
    return AppSearchField(
      fieldModel: FieldModel(
        controller: searchController,
        onChanged: (String txt) =>
            context.read<RevenueSearchCubit>().filterRevenues(txt),
        onTapSuffixIcon: () =>
            context.read<RevenueSearchCubit>().filterRevenues(''),
        radius: 10,
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }
}
