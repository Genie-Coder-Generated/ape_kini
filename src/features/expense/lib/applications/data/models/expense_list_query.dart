import 'package:equatable/equatable.dart';

class ExpenseListQuery extends Equatable {
  final String? shopId;
  final String? branchId;

  const ExpenseListQuery({
    this.shopId,
    this.branchId,
  });

  @override
  List<Object?> get props => [
        shopId,
        branchId,
      ];
}
