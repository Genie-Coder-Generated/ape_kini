import 'package:cross_file/cross_file.dart';

import 'package:equatable/equatable.dart';
import 'package:expense/domain/entities/expense_entity.dart';

class ExpenseImageData extends Equatable {
  final String? expenseId;
  final String shopId;
  final String branchId;

  final XFile pickedFile;
  final void Function(double progress)? onProgress;

  const ExpenseImageData({
    this.expenseId,
    required this.shopId,
    required this.branchId,
    required this.pickedFile,
    this.onProgress,
  });

  @override
  List<Object?> get props =>
      [expenseId, shopId, branchId, pickedFile, onProgress];
}
