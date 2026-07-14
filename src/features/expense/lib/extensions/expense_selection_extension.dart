import 'package:expense/domain/entities/expense_entity.dart';
import 'package:expense/view_models/expense_selection_cubit/expense_selection_cubit.dart';

extension ExpenseSelectionExtension on ExpenseSelectionCubit {
  ExpenseEntity? get selectedExpense {
    final state = this.state;
    return state is ExpenseSelected ? state.expenseEntity : null;
  }
}
