import 'package:payment_transaction/data/enums/payment_method.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:re_payment/re_payment.dart';

import 'package:staff/domain/entities/staff_entity.dart';

// Auto generate RePayment entity from json and to json
part 're_payment_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class RePaymentEntity extends Equatable {
  // todo! create your required fields

  final String? transactionId;

  final String? linkedDueId;

  final String? id;

  final String? receiptUrl;

  final String? note;

  @JsonKey(defaultValue: 0)
  final double? amount;

  final DateTime? createdAt;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? updatedAt;

  final StaffEntity? receivedBy;

  final PaymentMethod? paymentMethod;

  const RePaymentEntity({
    this.transactionId,
    this.linkedDueId,
    this.id,
    this.receiptUrl,
    this.note,
    this.amount,
    this.createdAt,
    this.updatedAt,
    this.receivedBy,
    this.paymentMethod,
  });

  RePaymentEntity copyWith({
    String? transactionId,
    String? linkedDueId,
    String? id,
    String? receiptUrl,
    String? note,
    double? amount,
    DateTime? createdAt,
    DateTime? updatedAt,
    StaffEntity? receivedBy,
    PaymentMethod? paymentMethod,
  }) {
    return RePaymentEntity(
      transactionId: transactionId ?? this.transactionId,
      linkedDueId: linkedDueId ?? this.linkedDueId,
      id: id ?? this.id,
      receiptUrl: receiptUrl ?? this.receiptUrl,
      note: note ?? this.note,
      amount: amount ?? this.amount,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      receivedBy: receivedBy ?? this.receivedBy,
      paymentMethod: paymentMethod ?? this.paymentMethod,
    );
  }

  RePaymentEntity copyWithImageInfo({
    required RePaymentEntity entity,
    FileResponseEntity? fileResponseEntity,
  }) {
    return entity.copyWith(
      id: fileResponseEntity?.fileName,
      receiptUrl: fileResponseEntity?.imgUrl,
    );
  }

  factory RePaymentEntity.fromJson(Map<String, dynamic> json) =>
      _$RePaymentEntityFromJson(json);

  Map<String, dynamic> toJson() => _$RePaymentEntityToJson(this);

  @override
  List<Object?> get props => [
        transactionId,
        linkedDueId,
        id,
        receiptUrl,
        note,
        amount,
        createdAt,
        updatedAt,
        receivedBy,
        paymentMethod,
      ];
}
