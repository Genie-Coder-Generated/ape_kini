import 'package:payment/data/enums/payment_purpose.dart';

import 'package:payment/data/enums/payment_status.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:payment_ref/payment_ref.dart';

// Auto generate PaymentRef entity from json and to json
part 'payment_ref_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class PaymentRefEntity extends Equatable {
  // todo! create your required fields

  final String? id;

  final String? paymentId;

  final String? referenceId;

  final String? referenceLabel;

  @JsonKey(defaultValue: 0)
  final double? amount;

  final DateTime? createdAt;

  final PaymentPurpose? purpose;

  final PaymentStatus? paymentStatus;

  const PaymentRefEntity({
    this.id,
    this.paymentId,
    this.referenceId,
    this.referenceLabel,
    this.amount,
    this.createdAt,
    this.purpose,
    this.paymentStatus,
  });

  PaymentRefEntity copyWith({
    String? id,
    String? paymentId,
    String? referenceId,
    String? referenceLabel,
    double? amount,
    DateTime? createdAt,
    PaymentPurpose? purpose,
    PaymentStatus? paymentStatus,
  }) {
    return PaymentRefEntity(
      id: id ?? this.id,
      paymentId: paymentId ?? this.paymentId,
      referenceId: referenceId ?? this.referenceId,
      referenceLabel: referenceLabel ?? this.referenceLabel,
      amount: amount ?? this.amount,
      createdAt: createdAt ?? this.createdAt,
      purpose: purpose ?? this.purpose,
      paymentStatus: paymentStatus ?? this.paymentStatus,
    );
  }

  factory PaymentRefEntity.fromJson(Map<String, dynamic> json) =>
      _$PaymentRefEntityFromJson(json);

  Map<String, dynamic> toJson() => _$PaymentRefEntityToJson(this);

  @override
  List<Object?> get props => [
        id,
        paymentId,
        referenceId,
        referenceLabel,
        amount,
        createdAt,
        purpose,
        paymentStatus,
      ];
}
