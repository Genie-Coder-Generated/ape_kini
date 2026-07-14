import 'package:equatable/equatable.dart';

class ExpenseQuery extends Equatable {
  final String? expenseId;

  final String? shopId;
  final String? branchId;

  const ExpenseQuery({
    this.expenseId,
    this.shopId,
    this.branchId,
  });

  @override
  List<Object?> get props => [
        expenseId,
        shopId,
        branchId,
      ];
}
