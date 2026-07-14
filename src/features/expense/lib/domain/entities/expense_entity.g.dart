// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExpenseEntity _$ExpenseEntityFromJson(
  Map<String, dynamic> json,
) =>
    ExpenseEntity(
      id: json['id'] as String?,
      receiptUrl: json['receiptUrl'] as String?,
      title: json['title'] as String?,
      description: json['description'] as String?,
      referenceId: json['referenceId'] as String?,
      amount: json['amount'] as double?,
      isVerified: json['isVerified'] as bool?,
      expenseDate: json['expenseDate'] as DateTime?,
      createdAt: json['createdAt'] as DateTime?,
      updatedAt: json['updatedAt'] as DateTime?,
      recordedBy: json['recordedBy'] == null
          ? null
          : StaffEntity.fromJson(
              json['recordedBy'] as Map<String, dynamic>,
            ),
      expenseCategory: json['expenseCategory'] as ExpenseCategory?,
      paymentMethod: json['paymentMethod'] as PaymentMethod?,
    );

Map<String, dynamic> _$ExpenseEntityToJson(
  ExpenseEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('id', instance.id);

  writeNotNull('receiptUrl', instance.receiptUrl);

  writeNotNull('title', instance.title);

  writeNotNull('description', instance.description);

  writeNotNull('referenceId', instance.referenceId);

  writeNotNull('amount', instance.amount);

  writeNotNull('isVerified', instance.isVerified);

  writeNotNull('expenseDate', instance.expenseDate);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('updatedAt', instance.updatedAt);

  writeNotNull('recordedBy', instance.recordedBy);

  writeNotNull('expenseCategory', instance.expenseCategory);

  writeNotNull('paymentMethod', instance.paymentMethod);

  return val;
}
