import 'package:shop/data/enums/seller_type.dart';

import 'package:payment/data/enums/payment_purpose.dart';

import 'package:payment/data/enums/payment_status.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:payment/payment.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

// Auto generate Payment entity from json and to json
part 'payment_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class PaymentEntity extends Equatable {
  // todo! create your required fields

  final String? referenceId;

  final String? id;

  @JsonKey(defaultValue: 0)
  final double? amount;

  final DateTime? createdAt;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? paidAt;

  final ProfileEntity? shop;

  final ProfileEntity? paidBy;

  final SellerType? sellerType;

  final PaymentPurpose? purpose;

  final PaymentStatus? paymentStatus;

  final String? referenceLabel;

  final String? currency;

  final String? invoiceUrl;

  const PaymentEntity({
    this.referenceId,
    this.id,
    this.amount,
    this.createdAt,
    this.paidAt,
    this.shop,
    this.paidBy,
    this.sellerType,
    this.purpose,
    this.paymentStatus,
    this.referenceLabel,
    this.currency,
    this.invoiceUrl,
  });

  PaymentEntity copyWith({
    String? referenceId,
    String? id,
    double? amount,
    DateTime? createdAt,
    DateTime? paidAt,
    ProfileEntity? shop,
    ProfileEntity? paidBy,
    SellerType? sellerType,
    PaymentPurpose? purpose,
    PaymentStatus? paymentStatus,
    String? referenceLabel,
    String? currency,
    String? invoiceUrl,
  }) {
    return PaymentEntity(
      referenceId: referenceId ?? this.referenceId,
      id: id ?? this.id,
      amount: amount ?? this.amount,
      createdAt: createdAt ?? this.createdAt,
      paidAt: paidAt ?? this.paidAt,
      shop: shop ?? this.shop,
      paidBy: paidBy ?? this.paidBy,
      sellerType: sellerType ?? this.sellerType,
      purpose: purpose ?? this.purpose,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      referenceLabel: referenceLabel ?? this.referenceLabel,
      currency: currency ?? this.currency,
      invoiceUrl: invoiceUrl ?? this.invoiceUrl,
    );
  }

  factory PaymentEntity.fromJson(Map<String, dynamic> json) =>
      _$PaymentEntityFromJson(json);

  Map<String, dynamic> toJson() => _$PaymentEntityToJson(this);

  @override
  List<Object?> get props => [
        referenceId,
        id,
        amount,
        createdAt,
        paidAt,
        shop,
        paidBy,
        sellerType,
        purpose,
        paymentStatus,
        referenceLabel,
        currency,
        invoiceUrl,
      ];
}
