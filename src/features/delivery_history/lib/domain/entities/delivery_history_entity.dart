import 'package:delivery_history/data/enums/delivery_outcome.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:delivery_history/delivery_history.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

// Auto generate DeliveryHistory entity from json and to json
part 'delivery_history_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class DeliveryHistoryEntity extends Equatable {
  // todo! create your required fields

  final String? orderId;

  final String? id;

  @JsonKey(defaultValue: 0)
  final double? deliveryFee;

  @JsonKey(defaultValue: 0)
  final double? tipAmount;

  @JsonKey(defaultValue: 0)
  final double? distanceKm;

  final DateTime? pickedUpAt;

  final DateTime? deliveredAt;

  final DateTime? createdAt;

  final ProfileEntity? customer;

  final ProfileEntity? shop;

  final DeliveryOutcome? deliveryOutcome;

  final String? notes;

  const DeliveryHistoryEntity({
    this.orderId,
    this.id,
    this.deliveryFee,
    this.tipAmount,
    this.distanceKm,
    this.pickedUpAt,
    this.deliveredAt,
    this.createdAt,
    this.customer,
    this.shop,
    this.deliveryOutcome,
    this.notes,
  });

  DeliveryHistoryEntity copyWith({
    String? orderId,
    String? id,
    double? deliveryFee,
    double? tipAmount,
    double? distanceKm,
    DateTime? pickedUpAt,
    DateTime? deliveredAt,
    DateTime? createdAt,
    ProfileEntity? customer,
    ProfileEntity? shop,
    DeliveryOutcome? deliveryOutcome,
    String? notes,
  }) {
    return DeliveryHistoryEntity(
      orderId: orderId ?? this.orderId,
      id: id ?? this.id,
      deliveryFee: deliveryFee ?? this.deliveryFee,
      tipAmount: tipAmount ?? this.tipAmount,
      distanceKm: distanceKm ?? this.distanceKm,
      pickedUpAt: pickedUpAt ?? this.pickedUpAt,
      deliveredAt: deliveredAt ?? this.deliveredAt,
      createdAt: createdAt ?? this.createdAt,
      customer: customer ?? this.customer,
      shop: shop ?? this.shop,
      deliveryOutcome: deliveryOutcome ?? this.deliveryOutcome,
      notes: notes ?? this.notes,
    );
  }

  factory DeliveryHistoryEntity.fromJson(Map<String, dynamic> json) =>
      _$DeliveryHistoryEntityFromJson(json);

  Map<String, dynamic> toJson() => _$DeliveryHistoryEntityToJson(this);

  @override
  List<Object?> get props => [
        orderId,
        id,
        deliveryFee,
        tipAmount,
        distanceKm,
        pickedUpAt,
        deliveredAt,
        createdAt,
        customer,
        shop,
        deliveryOutcome,
        notes,
      ];
}
