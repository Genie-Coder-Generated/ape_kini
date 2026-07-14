import 'package:shop/data/enums/seller_type.dart';

import 'package:payment/data/enums/payment_purpose.dart';

import 'package:payment/data/enums/payment_status.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:payment/domain/entities/payment_entity.dart';
// import 'package:payment/payment.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Payment entity from json and to json
part 'payment_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class PaymentModel extends PaymentEntity {
  const PaymentModel({
    super.referenceId,
    super.id,
    super.amount,
    super.createdAt,
    super.paidAt,
    super.shop,
    super.paidBy,
    super.sellerType,
    super.purpose,
    super.paymentStatus,
    super.referenceLabel,
    super.currency,
    super.invoiceUrl,
  });

  factory PaymentModel.fromJson(Map<String, dynamic> json) =>
      _$PaymentModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$PaymentModelToJson(this);
}
