import 'package:expense/domain/entities/expense_entity.dart';
import 'package:reusable_list_view/extensions/list_filter_extension.dart';

List<ExpenseEntity> searchExpenses({
  required List<ExpenseEntity> allExpenses,
  String? query,
}) {
  query = query?.trim().toLowerCase() ?? '';
  if (query.isEmpty) {
    return allExpenses;
  }

  return allExpenses.filter([
    (expense) => expense.id,
    (expense) => expense.receiptUrl,
    (expense) => expense.title,
    (expense) => expense.description,
    (expense) => expense.referenceId,
  ], query);
}
