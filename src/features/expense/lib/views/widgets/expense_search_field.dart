import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:expense/view_models/expense_search_cubit/expense_search_cubit.dart';
import 'package:text_field_builder/text_field_builder.dart';

class ExpenseSearchField extends StatelessWidget {
  const ExpenseSearchField({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController searchController =
        TextEditingController(text: '');
    return AppSearchField(
      fieldModel: FieldModel(
        controller: searchController,
        onChanged: (String txt) =>
            context.read<ExpenseSearchCubit>().filterExpenses(txt),
        onTapSuffixIcon: () =>
            context.read<ExpenseSearchCubit>().filterExpenses(''),
        radius: 10,
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }
}
