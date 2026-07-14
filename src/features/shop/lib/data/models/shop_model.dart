import 'package:json_annotation/json_annotation.dart';
import 'package:shop/domain/entities/shop_entity.dart';
// import 'package:shop/shop.dart';

import 'package:shop/domain/entities/contact_entity.dart';

import 'package:common/domain/entities/address_entity.dart';

import 'package:shop/domain/entities/public_shop_entity.dart';

import 'package:shop/domain/entities/business_settings_entity.dart';

import 'package:shop/domain/entities/system_status_entity.dart';

import 'package:subscription/domain/entities/current_subscription_entity.dart';

import 'package:subscription/domain/entities/access_control_entity.dart';

import 'package:shop/domain/entities/shop_metrics_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Shop entity from json and to json
part 'shop_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ShopModel extends ShopEntity {
  const ShopModel({
    super.ownerId,
    super.id,
    super.createdAt,
    super.updatedAt,
    super.contact,
    super.address,
    super.publicProfile,
    super.businessSettings,
    super.systemStatus,
    super.currentSubscription,
    super.accessControl,
    super.shopMetrics,
  });

  factory ShopModel.fromJson(Map<String, dynamic> json) =>
      _$ShopModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ShopModelToJson(this);
}
