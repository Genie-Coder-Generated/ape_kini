import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:expense/expense.dart';
import 'package:expense/applications/managers/expense_data_manager.dart';
import 'package:expense/domain/entities/expense_entity.dart';
import 'package:expense/applications/data/models/expense_form_data.dart';

import 'package:shop/view_models/shop_selection_cubit/shop_selection_cubit.dart';

import 'package:branch/view_models/branch_selection_cubit/branch_selection_cubit.dart';

// Expense save list item state
part 'save_expense_list_state.dart';

// Start Expense Save List Item Cubit from here
class SaveExpenseListCubit extends Cubit<SaveExpenseListState> {
  SaveExpenseListCubit({
    required this.expenseDataManager,
    required this.shopSelectionCubit,
    required this.branchSelectionCubit,
  }) : super(SaveExpenseListInitial());

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  final ExpenseDataManager expenseDataManager;

  Future<void> saveExpenses({required List<ExpenseEntity> expenses}) async {
    emit(ExpenseListSaving());

    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? branchId = branchSelectionCubit.selectedBranch?.id;

    if (shopId == null ||
        shopId.isEmpty ||
        branchId == null ||
        branchId.isEmpty) {
      emit(ExpenseSubmissionFailed(message: 'Selection Data not Found'));
      return;
    }

    for (var expenseEntity in expenses) {
      emit(ExpenseSaving());

      final ExpenseFormData expenseFormData = ExpenseFormData(
        expenseEntity: expenseEntity,
        shopId: shopId,
        branchId: branchId,
      );

      expenseDataManager.saveExpenseInfo(expenseFormData: expenseFormData);
    }

    emit(ExpenseListSaved());
  }
}
