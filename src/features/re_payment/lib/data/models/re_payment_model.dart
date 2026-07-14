import 'package:payment_transaction/data/enums/payment_method.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:re_payment/domain/entities/re_payment_entity.dart';
// import 'package:re_payment/re_payment.dart';

import 'package:staff/domain/entities/staff_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate RePayment entity from json and to json
part 're_payment_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class RePaymentModel extends RePaymentEntity {
  const RePaymentModel({
    super.transactionId,
    super.linkedDueId,
    super.id,
    super.receiptUrl,
    super.note,
    super.amount,
    super.createdAt,
    super.updatedAt,
    super.receivedBy,
    super.paymentMethod,
  });

  factory RePaymentModel.fromJson(Map<String, dynamic> json) =>
      _$RePaymentModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$RePaymentModelToJson(this);
}
