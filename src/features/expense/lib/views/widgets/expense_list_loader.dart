import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:expense/domain/entities/expense_entity.dart';
import 'package:expense/view_models/expense_list_cubit/expense_list_cubit.dart';
import 'package:expense/view_models/expense_search_cubit/expense_search_cubit.dart';
import 'package:expense/views/widgets/expense_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class ExpenseListLoader extends StatelessWidget {
  const ExpenseListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExpenseSearchCubit, ExpenseSearchState>(
      builder: (context, searchState) {
        // Check if there is an active search query
        if (searchState is ExpenseSearchListLoaded &&
            searchState.expenseSearchList.isNotEmpty) {
          return ExpenseListBuilder(expenses: searchState.expenseSearchList);
        }
        return BlocBuilder<ExpenseListCubit, ExpenseListState>(
            bloc: context.read<ExpenseListCubit>()..loadAllExpenses(),
            buildWhen: (previous, current) =>
                previous != current && current is ExpenseListLoaded,
            builder: (context, state) {
              if (state is ExpenseListLoaded) {
                final List<ExpenseEntity> expenses = state.expenseList;
                debugPrint('ExpenseList | expenses length: ${expenses.length}');

                return ExpenseListBuilder(expenses: expenses);
              } else if (state is ExpenseListLoading) {
                return const BuildLoading();
              } else if (state is ExpenseListLoadingFailed) {
                return ErrorMsgBuilder(title: state.message);
              } else {
                return const StateMessageBuilder(
                    title: 'No Expense Available.');
              }
            });
      },
    );
  }
}
