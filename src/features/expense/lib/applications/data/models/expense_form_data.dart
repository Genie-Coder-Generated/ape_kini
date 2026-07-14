import 'package:equatable/equatable.dart';
import 'package:expense/domain/entities/expense_entity.dart';

import 'package:cross_file/cross_file.dart';

class ExpenseFormData extends Equatable {
  final ExpenseEntity expenseEntity;

  final String shopId;
  final String branchId;

  final XFile? pickedFile;

  const ExpenseFormData({
    required this.expenseEntity,
    required this.shopId,
    required this.branchId,
    this.pickedFile,
  });

  @override
  List<Object?> get props => [expenseEntity, shopId, branchId, pickedFile];
}
