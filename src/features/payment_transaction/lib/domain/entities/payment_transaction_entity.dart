import 'package:payment_transaction/data/enums/payment_method.dart';

import 'package:payment_transaction/data/enums/payment_gateway.dart';

import 'package:payment_transaction/data/enums/transaction_status.dart';

import 'package:payment_transaction/data/enums/verification_status.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:payment_transaction/payment_transaction.dart';

import 'package:common/domain/entities/profile_entity.dart';

// Auto generate PaymentTransaction entity from json and to json
part 'payment_transaction_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class PaymentTransactionEntity extends Equatable {
  // todo! create your required fields

  final String? paymentId;

  final String? id;

  final String? gatewayPaymentId;

  final String? senderNumber;

  @JsonKey(defaultValue: 0)
  final double? amount;

  @JsonKey(defaultValue: 0)
  final double? gatewayFeeAmount;

  @JsonKey(defaultValue: 0)
  final double? netReceivedAmount;

  @JsonKey(defaultValue: 0)
  final int? attemptCount;

  final DateTime? verifiedAt;

  final DateTime? completedAt;

  final DateTime? createdAt;

  final ProfileEntity? verifiedBy;

  final PaymentMethod? paymentMethod;

  final PaymentGateway? gateway;

  final TransactionStatus? transactionStatus;

  final VerificationStatus? verificationStatus;

  final String? failureReason;

  final Map<String, dynamic>? rawResponse;

  const PaymentTransactionEntity({
    this.paymentId,
    this.id,
    this.gatewayPaymentId,
    this.senderNumber,
    this.amount,
    this.gatewayFeeAmount,
    this.netReceivedAmount,
    this.attemptCount,
    this.verifiedAt,
    this.completedAt,
    this.createdAt,
    this.verifiedBy,
    this.paymentMethod,
    this.gateway,
    this.transactionStatus,
    this.verificationStatus,
    this.failureReason,
    this.rawResponse,
  });

  PaymentTransactionEntity copyWith({
    String? paymentId,
    String? id,
    String? gatewayPaymentId,
    String? senderNumber,
    double? amount,
    double? gatewayFeeAmount,
    double? netReceivedAmount,
    int? attemptCount,
    DateTime? verifiedAt,
    DateTime? completedAt,
    DateTime? createdAt,
    ProfileEntity? verifiedBy,
    PaymentMethod? paymentMethod,
    PaymentGateway? gateway,
    TransactionStatus? transactionStatus,
    VerificationStatus? verificationStatus,
    String? failureReason,
    Map<String, dynamic>? rawResponse,
  }) {
    return PaymentTransactionEntity(
      paymentId: paymentId ?? this.paymentId,
      id: id ?? this.id,
      gatewayPaymentId: gatewayPaymentId ?? this.gatewayPaymentId,
      senderNumber: senderNumber ?? this.senderNumber,
      amount: amount ?? this.amount,
      gatewayFeeAmount: gatewayFeeAmount ?? this.gatewayFeeAmount,
      netReceivedAmount: netReceivedAmount ?? this.netReceivedAmount,
      attemptCount: attemptCount ?? this.attemptCount,
      verifiedAt: verifiedAt ?? this.verifiedAt,
      completedAt: completedAt ?? this.completedAt,
      createdAt: createdAt ?? this.createdAt,
      verifiedBy: verifiedBy ?? this.verifiedBy,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      gateway: gateway ?? this.gateway,
      transactionStatus: transactionStatus ?? this.transactionStatus,
      verificationStatus: verificationStatus ?? this.verificationStatus,
      failureReason: failureReason ?? this.failureReason,
      rawResponse: rawResponse ?? this.rawResponse,
    );
  }

  factory PaymentTransactionEntity.fromJson(Map<String, dynamic> json) =>
      _$PaymentTransactionEntityFromJson(json);

  Map<String, dynamic> toJson() => _$PaymentTransactionEntityToJson(this);

  @override
  List<Object?> get props => [
        paymentId,
        id,
        gatewayPaymentId,
        senderNumber,
        amount,
        gatewayFeeAmount,
        netReceivedAmount,
        attemptCount,
        verifiedAt,
        completedAt,
        createdAt,
        verifiedBy,
        paymentMethod,
        gateway,
        transactionStatus,
        verificationStatus,
        failureReason,
        rawResponse,
      ];
}
