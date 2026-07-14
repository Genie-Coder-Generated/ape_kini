import 'package:earning/data/enums/earning_type.dart';

import 'package:earning/data/enums/earning_status.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:earning/earning.dart';

// Auto generate Earning entity from json and to json
part 'earning_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class EarningEntity extends Equatable {
  // todo! create your required fields

  final String? deliveryId;

  final String? orderId;

  final String? id;

  @JsonKey(defaultValue: 0)
  final double? amount;

  final DateTime? processedAt;

  final DateTime? createdAt;

  final EarningType? earningType;

  final EarningStatus? status;

  const EarningEntity({
    this.deliveryId,
    this.orderId,
    this.id,
    this.amount,
    this.processedAt,
    this.createdAt,
    this.earningType,
    this.status,
  });

  EarningEntity copyWith({
    String? deliveryId,
    String? orderId,
    String? id,
    double? amount,
    DateTime? processedAt,
    DateTime? createdAt,
    EarningType? earningType,
    EarningStatus? status,
  }) {
    return EarningEntity(
      deliveryId: deliveryId ?? this.deliveryId,
      orderId: orderId ?? this.orderId,
      id: id ?? this.id,
      amount: amount ?? this.amount,
      processedAt: processedAt ?? this.processedAt,
      createdAt: createdAt ?? this.createdAt,
      earningType: earningType ?? this.earningType,
      status: status ?? this.status,
    );
  }

  factory EarningEntity.fromJson(Map<String, dynamic> json) =>
      _$EarningEntityFromJson(json);

  Map<String, dynamic> toJson() => _$EarningEntityToJson(this);

  @override
  List<Object?> get props => [
        deliveryId,
        orderId,
        id,
        amount,
        processedAt,
        createdAt,
        earningType,
        status,
      ];
}
