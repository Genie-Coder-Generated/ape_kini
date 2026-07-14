import 'package:expense/data/enums/expense_category.dart';

import 'package:payment_transaction/data/enums/payment_method.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:expense/domain/entities/expense_entity.dart';
// import 'package:expense/expense.dart';

import 'package:staff/domain/entities/staff_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Expense entity from json and to json
part 'expense_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ExpenseModel extends ExpenseEntity {
  const ExpenseModel({
    super.id,
    super.receiptUrl,
    super.title,
    super.description,
    super.referenceId,
    super.amount,
    super.isVerified,
    super.expenseDate,
    super.createdAt,
    super.updatedAt,
    super.recordedBy,
    super.expenseCategory,
    super.paymentMethod,
  });

  factory ExpenseModel.fromJson(Map<String, dynamic> json) =>
      _$ExpenseModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ExpenseModelToJson(this);
}
