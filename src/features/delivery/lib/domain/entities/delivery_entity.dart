import 'package:delivery/data/enums/delivered_by_type.dart';

import 'package:delivery/data/enums/delivery_status.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:delivery/delivery.dart';

import 'package:common/domain/entities/profile_entity.dart';

// Auto generate Delivery entity from json and to json
part 'delivery_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class DeliveryEntity extends Equatable {
  // todo! create your required fields

  final String? id;

  final String? proofOfDeliveryImgUrl;

  final String? customerSignatureImgUrl;

  @JsonKey(defaultValue: 0)
  final double? deliveryFee;

  @JsonKey(defaultValue: 0)
  final double? riderCommission;

  @JsonKey(defaultValue: 0)
  final double? totalPrice;

  final DateTime? assignedAt;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? pickedAt;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? completedAt;

  final ProfileEntity? rider;

  final DeliveredByType? deliveredByType;

  final DeliveryStatus? deliveryStatus;

  final String? deliveryNotes;

  const DeliveryEntity({
    this.id,
    this.proofOfDeliveryImgUrl,
    this.customerSignatureImgUrl,
    this.deliveryFee,
    this.riderCommission,
    this.totalPrice,
    this.assignedAt,
    this.pickedAt,
    this.completedAt,
    this.rider,
    this.deliveredByType,
    this.deliveryStatus,
    this.deliveryNotes,
  });

  DeliveryEntity copyWith({
    String? id,
    String? proofOfDeliveryImgUrl,
    String? customerSignatureImgUrl,
    double? deliveryFee,
    double? riderCommission,
    double? totalPrice,
    DateTime? assignedAt,
    DateTime? pickedAt,
    DateTime? completedAt,
    ProfileEntity? rider,
    DeliveredByType? deliveredByType,
    DeliveryStatus? deliveryStatus,
    String? deliveryNotes,
  }) {
    return DeliveryEntity(
      id: id ?? this.id,
      proofOfDeliveryImgUrl:
          proofOfDeliveryImgUrl ?? this.proofOfDeliveryImgUrl,
      customerSignatureImgUrl:
          customerSignatureImgUrl ?? this.customerSignatureImgUrl,
      deliveryFee: deliveryFee ?? this.deliveryFee,
      riderCommission: riderCommission ?? this.riderCommission,
      totalPrice: totalPrice ?? this.totalPrice,
      assignedAt: assignedAt ?? this.assignedAt,
      pickedAt: pickedAt ?? this.pickedAt,
      completedAt: completedAt ?? this.completedAt,
      rider: rider ?? this.rider,
      deliveredByType: deliveredByType ?? this.deliveredByType,
      deliveryStatus: deliveryStatus ?? this.deliveryStatus,
      deliveryNotes: deliveryNotes ?? this.deliveryNotes,
    );
  }

  DeliveryEntity copyWithImageInfo({
    required DeliveryEntity entity,
    FileResponseEntity? fileResponseEntity,
  }) {
    return entity.copyWith(
      id: fileResponseEntity?.fileName,
      proofOfDeliveryImgUrl: fileResponseEntity?.imgUrl,
      customerSignatureImgUrl: fileResponseEntity?.imgUrl,
    );
  }

  factory DeliveryEntity.fromJson(Map<String, dynamic> json) =>
      _$DeliveryEntityFromJson(json);

  Map<String, dynamic> toJson() => _$DeliveryEntityToJson(this);

  @override
  List<Object?> get props => [
        id,
        proofOfDeliveryImgUrl,
        customerSignatureImgUrl,
        deliveryFee,
        riderCommission,
        totalPrice,
        assignedAt,
        pickedAt,
        completedAt,
        rider,
        deliveredByType,
        deliveryStatus,
        deliveryNotes,
      ];
}
