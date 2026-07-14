import 'package:shop/data/enums/shop_status.dart';

import 'package:shop/data/enums/lock_reason.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:shop/domain/entities/system_status_entity.dart';
// import 'package:shop/shop.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Shop entity from json and to json
part 'system_status_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class SystemStatusModel extends SystemStatusEntity {
  const SystemStatusModel({
    super.lockedAt,
    super.shopStatus,
    super.lockReason,
  });

  factory SystemStatusModel.fromJson(Map<String, dynamic> json) =>
      _$SystemStatusModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$SystemStatusModelToJson(this);
}
