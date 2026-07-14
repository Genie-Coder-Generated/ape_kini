import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:expense/domain/entities/expense_entity.dart';
import 'package:expense/applications/data/models/expense_list_query.dart';
import 'package:expense/expense.dart';

// ----- Expense List Cubit state ------
part 'expense_list_state.dart';

// Expense List Cubit
class ExpenseListCubit extends Cubit<ExpenseListState> {
  ExpenseListCubit(
      {required this.shopSelectionCubit,
      required this.branchSelectionCubit,
      required this.getStreamAllExpenses})
      : super(ExpenseListInitial());

  final GetStreamAllExpenses getStreamAllExpenses;

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  // -------- Load Stream Expense List --------
  void loadAllExpenses() {
    String? shopId = getShopId();
    String? branchId = getBranchId();
    debugPrint('ExpenseCubit | loadAllExpenses | ');
    getStreamAllExpenses.loadStreamData(
      params: ExpenseListQuery(
        shopId: shopId,
        branchId: branchId,
      ),
      onLoading: () => emit(ExpenseListLoading()),
      onEmpty: () => emit(ExpenseListEmpty()),
      onSuccess: (expenseList) =>
          emit(ExpenseListLoaded(expenseList: expenseList)),
      onFailed: (message) => emit(ExpenseListLoadingFailed(message: message)),
    );
  }

  // Uses Selection Cubit to get Selected ID

  String? getShopId() {
    if (shopSelectionCubit.state is ShopSelected) {
      return (shopSelectionCubit.state as ShopSelected).shopEntity.id;
    }
    return null;
  }

  String? getBranchId() {
    if (branchSelectionCubit.state is BranchSelected) {
      return (branchSelectionCubit.state as BranchSelected).branchEntity.id;
    }
    return null;
  }
}
