import 'package:withdrawal_request/data/enums/withdrawal_method.dart';

import 'package:withdrawal_request/data/enums/withdrawal_status.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:withdrawal_request/withdrawal_request.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

// Auto generate WithdrawalRequest entity from json and to json
part 'withdrawal_request_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class WithdrawalRequestEntity extends Equatable {
  // todo! create your required fields

  final String? id;

  final String? accountNumber;

  @JsonKey(defaultValue: 0)
  final double? amount;

  final DateTime? processedAt;

  final DateTime? createdAt;

  final ProfileEntity? shop;

  final ProfileEntity? processedBy;

  final WithdrawalMethod? paymentMethod;

  final WithdrawalStatus? status;

  const WithdrawalRequestEntity({
    this.id,
    this.accountNumber,
    this.amount,
    this.processedAt,
    this.createdAt,
    this.shop,
    this.processedBy,
    this.paymentMethod,
    this.status,
  });

  WithdrawalRequestEntity copyWith({
    String? id,
    String? accountNumber,
    double? amount,
    DateTime? processedAt,
    DateTime? createdAt,
    ProfileEntity? shop,
    ProfileEntity? processedBy,
    WithdrawalMethod? paymentMethod,
    WithdrawalStatus? status,
  }) {
    return WithdrawalRequestEntity(
      id: id ?? this.id,
      accountNumber: accountNumber ?? this.accountNumber,
      amount: amount ?? this.amount,
      processedAt: processedAt ?? this.processedAt,
      createdAt: createdAt ?? this.createdAt,
      shop: shop ?? this.shop,
      processedBy: processedBy ?? this.processedBy,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      status: status ?? this.status,
    );
  }

  factory WithdrawalRequestEntity.fromJson(Map<String, dynamic> json) =>
      _$WithdrawalRequestEntityFromJson(json);

  Map<String, dynamic> toJson() => _$WithdrawalRequestEntityToJson(this);

  @override
  List<Object?> get props => [
        id,
        accountNumber,
        amount,
        processedAt,
        createdAt,
        shop,
        processedBy,
        paymentMethod,
        status,
      ];
}
