import 'package:payment/data/enums/payment_purpose.dart';

import 'package:payment/data/enums/payment_status.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:payment_ref/domain/entities/payment_ref_entity.dart';
// import 'package:payment_ref/payment_ref.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate PaymentRef entity from json and to json
part 'payment_ref_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class PaymentRefModel extends PaymentRefEntity {
  const PaymentRefModel({
    super.id,
    super.paymentId,
    super.referenceId,
    super.referenceLabel,
    super.amount,
    super.createdAt,
    super.purpose,
    super.paymentStatus,
  });

  factory PaymentRefModel.fromJson(Map<String, dynamic> json) =>
      _$PaymentRefModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$PaymentRefModelToJson(this);
}
