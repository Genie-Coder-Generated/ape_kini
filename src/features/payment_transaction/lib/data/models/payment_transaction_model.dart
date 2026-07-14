import 'package:payment_transaction/data/enums/payment_method.dart';

import 'package:payment_transaction/data/enums/payment_gateway.dart';

import 'package:payment_transaction/data/enums/transaction_status.dart';

import 'package:payment_transaction/data/enums/verification_status.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:payment_transaction/domain/entities/payment_transaction_entity.dart';
// import 'package:payment_transaction/payment_transaction.dart';

import 'package:common/domain/entities/profile_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate PaymentTransaction entity from json and to json
part 'payment_transaction_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class PaymentTransactionModel extends PaymentTransactionEntity {
  const PaymentTransactionModel({
    super.paymentId,
    super.id,
    super.gatewayPaymentId,
    super.senderNumber,
    super.amount,
    super.gatewayFeeAmount,
    super.netReceivedAmount,
    super.attemptCount,
    super.verifiedAt,
    super.completedAt,
    super.createdAt,
    super.verifiedBy,
    super.paymentMethod,
    super.gateway,
    super.transactionStatus,
    super.verificationStatus,
    super.failureReason,
    super.rawResponse,
  });

  factory PaymentTransactionModel.fromJson(Map<String, dynamic> json) =>
      _$PaymentTransactionModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$PaymentTransactionModelToJson(this);
}
