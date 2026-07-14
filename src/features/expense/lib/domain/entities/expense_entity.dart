import 'package:expense/data/enums/expense_category.dart';

import 'package:payment_transaction/data/enums/payment_method.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:expense/expense.dart';

import 'package:staff/domain/entities/staff_entity.dart';

// Auto generate Expense entity from json and to json
part 'expense_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ExpenseEntity extends Equatable {
  // todo! create your required fields

  final String? id;

  final String? receiptUrl;

  final String? title;

  final String? description;

  final String? referenceId;

  @JsonKey(defaultValue: 0)
  final double? amount;

  @JsonKey(defaultValue: true)
  final bool? isVerified;

  final DateTime? expenseDate;

  final DateTime? createdAt;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? updatedAt;

  final StaffEntity? recordedBy;

  final ExpenseCategory? expenseCategory;

  final PaymentMethod? paymentMethod;

  const ExpenseEntity({
    this.id,
    this.receiptUrl,
    this.title,
    this.description,
    this.referenceId,
    this.amount,
    this.isVerified,
    this.expenseDate,
    this.createdAt,
    this.updatedAt,
    this.recordedBy,
    this.expenseCategory,
    this.paymentMethod,
  });

  ExpenseEntity copyWith({
    String? id,
    String? receiptUrl,
    String? title,
    String? description,
    String? referenceId,
    double? amount,
    bool? isVerified,
    DateTime? expenseDate,
    DateTime? createdAt,
    DateTime? updatedAt,
    StaffEntity? recordedBy,
    ExpenseCategory? expenseCategory,
    PaymentMethod? paymentMethod,
  }) {
    return ExpenseEntity(
      id: id ?? this.id,
      receiptUrl: receiptUrl ?? this.receiptUrl,
      title: title ?? this.title,
      description: description ?? this.description,
      referenceId: referenceId ?? this.referenceId,
      amount: amount ?? this.amount,
      isVerified: isVerified ?? this.isVerified,
      expenseDate: expenseDate ?? this.expenseDate,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      recordedBy: recordedBy ?? this.recordedBy,
      expenseCategory: expenseCategory ?? this.expenseCategory,
      paymentMethod: paymentMethod ?? this.paymentMethod,
    );
  }

  ExpenseEntity copyWithImageInfo({
    required ExpenseEntity entity,
    FileResponseEntity? fileResponseEntity,
  }) {
    return entity.copyWith(
      id: fileResponseEntity?.fileName,
      receiptUrl: fileResponseEntity?.imgUrl,
    );
  }

  factory ExpenseEntity.fromJson(Map<String, dynamic> json) =>
      _$ExpenseEntityFromJson(json);

  Map<String, dynamic> toJson() => _$ExpenseEntityToJson(this);

  @override
  List<Object?> get props => [
        id,
        receiptUrl,
        title,
        description,
        referenceId,
        amount,
        isVerified,
        expenseDate,
        createdAt,
        updatedAt,
        recordedBy,
        expenseCategory,
        paymentMethod,
      ];
}
