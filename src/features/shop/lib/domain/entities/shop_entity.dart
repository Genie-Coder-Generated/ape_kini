import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:shop/shop.dart';

import 'package:shop/domain/entities/contact_entity.dart';

import 'package:common/domain/entities/address_entity.dart';

import 'package:shop/domain/entities/public_shop_entity.dart';

import 'package:shop/domain/entities/business_settings_entity.dart';

import 'package:shop/domain/entities/system_status_entity.dart';

import 'package:subscription/domain/entities/current_subscription_entity.dart';

import 'package:subscription/domain/entities/access_control_entity.dart';

import 'package:shop/domain/entities/shop_metrics_entity.dart';

// Auto generate Shop entity from json and to json
part 'shop_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ShopEntity extends Equatable {
  // todo! create your required fields

  final String? ownerId;

  final String? id;

  final DateTime? createdAt;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? updatedAt;

  final ContactEntity? contact;

  final AddressEntity? address;

  final PublicShopEntity? publicProfile;

  final BusinessSettingsEntity? businessSettings;

  final SystemStatusEntity? systemStatus;

  final CurrentSubscriptionEntity? currentSubscription;

  final AccessControlEntity? accessControl;

  final ShopMetricsEntity? shopMetrics;

  const ShopEntity({
    this.ownerId,
    this.id,
    this.createdAt,
    this.updatedAt,
    this.contact,
    this.address,
    this.publicProfile,
    this.businessSettings,
    this.systemStatus,
    this.currentSubscription,
    this.accessControl,
    this.shopMetrics,
  });

  ShopEntity copyWith({
    String? ownerId,
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    ContactEntity? contact,
    AddressEntity? address,
    PublicShopEntity? publicProfile,
    BusinessSettingsEntity? businessSettings,
    SystemStatusEntity? systemStatus,
    CurrentSubscriptionEntity? currentSubscription,
    AccessControlEntity? accessControl,
    ShopMetricsEntity? shopMetrics,
  }) {
    return ShopEntity(
      ownerId: ownerId ?? this.ownerId,
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      contact: contact ?? this.contact,
      address: address ?? this.address,
      publicProfile: publicProfile ?? this.publicProfile,
      businessSettings: businessSettings ?? this.businessSettings,
      systemStatus: systemStatus ?? this.systemStatus,
      currentSubscription: currentSubscription ?? this.currentSubscription,
      accessControl: accessControl ?? this.accessControl,
      shopMetrics: shopMetrics ?? this.shopMetrics,
    );
  }

  factory ShopEntity.fromJson(Map<String, dynamic> json) =>
      _$ShopEntityFromJson(json);

  Map<String, dynamic> toJson() => _$ShopEntityToJson(this);

  @override
  List<Object?> get props => [
        ownerId,
        id,
        createdAt,
        updatedAt,
        contact,
        address,
        publicProfile,
        businessSettings,
        systemStatus,
        currentSubscription,
        accessControl,
        shopMetrics,
      ];
}
