import 'package:shop/data/enums/shop_status.dart';

import 'package:shop/data/enums/lock_reason.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:shop/shop.dart';

// Auto generate Shop entity from json and to json
part 'system_status_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class SystemStatusEntity extends Equatable {
  // todo! create your required fields

  final DateTime? lockedAt;

  final ShopStatus? shopStatus;

  final LockReason? lockReason;

  const SystemStatusEntity({
    this.lockedAt,
    this.shopStatus,
    this.lockReason,
  });

  SystemStatusEntity copyWith({
    DateTime? lockedAt,
    ShopStatus? shopStatus,
    LockReason? lockReason,
  }) {
    return SystemStatusEntity(
      lockedAt: lockedAt ?? this.lockedAt,
      shopStatus: shopStatus ?? this.shopStatus,
      lockReason: lockReason ?? this.lockReason,
    );
  }

  factory SystemStatusEntity.fromJson(Map<String, dynamic> json) =>
      _$SystemStatusEntityFromJson(json);

  Map<String, dynamic> toJson() => _$SystemStatusEntityToJson(this);

  @override
  List<Object?> get props => [
        lockedAt,
        shopStatus,
        lockReason,
      ];
}
