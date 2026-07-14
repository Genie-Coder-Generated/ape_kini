import 'package:expense/data/models/expense_model.dart';
import 'package:expense/domain/entities/expense_entity.dart';

extension ExpenseModelToEntity on ExpenseModel {
  ExpenseEntity toEntity() {
    return ExpenseEntity(
        id: id,
        receiptUrl: receiptUrl,
        title: title,
        description: description,
        referenceId: referenceId,
        amount: amount,
        isVerified: isVerified,
        expenseDate: expenseDate,
        createdAt: createdAt,
        updatedAt: updatedAt,
        recordedBy: recordedBy,
        expenseCategory: expenseCategory,
        paymentMethod: paymentMethod);
  }
}

extension ExpenseEntityToModel on ExpenseEntity {
  ExpenseModel toModel() {
    return ExpenseModel(
        id: id,
        receiptUrl: receiptUrl,
        title: title,
        description: description,
        referenceId: referenceId,
        amount: amount,
        isVerified: isVerified,
        expenseDate: expenseDate,
        createdAt: createdAt,
        updatedAt: updatedAt,
        recordedBy: recordedBy,
        expenseCategory: expenseCategory,
        paymentMethod: paymentMethod);
  }
}
