import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:shop/shop.dart';

import 'package:shop/domain/entities/contact_visibility_entity.dart';

// Auto generate Shop entity from json and to json
part 'business_settings_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class BusinessSettingsEntity extends Equatable {
  // todo! create your required fields

  @JsonKey(defaultValue: 0)
  final double? deliveryCharge;

  @JsonKey(defaultValue: 0)
  final double? minimumOrder;

  final ContactVisibilityEntity? contactVisibility;

  @JsonKey(defaultValue: true)
  final bool? allowCashOnDelivery;

  @JsonKey(defaultValue: true)
  final bool? allowOnlinePayment;

  @JsonKey(defaultValue: true)
  final bool? allowDuePayment;

  @JsonKey(defaultValue: true)
  final bool? allowSelfPickUp;

  @JsonKey(defaultValue: true)
  final bool? allowHomeDelivery;

  final String? currency;

  final String? timezone;

  final String? language;

  @JsonKey(defaultValue: true)
  final bool? autoAcceptOrders;

  @JsonKey(defaultValue: true)
  final bool? emailNotifications;

  @JsonKey(defaultValue: true)
  final bool? smsNotifications;

  const BusinessSettingsEntity({
    this.deliveryCharge,
    this.minimumOrder,
    this.contactVisibility,
    this.allowCashOnDelivery,
    this.allowOnlinePayment,
    this.allowDuePayment,
    this.allowSelfPickUp,
    this.allowHomeDelivery,
    this.currency,
    this.timezone,
    this.language,
    this.autoAcceptOrders,
    this.emailNotifications,
    this.smsNotifications,
  });

  BusinessSettingsEntity copyWith({
    double? deliveryCharge,
    double? minimumOrder,
    ContactVisibilityEntity? contactVisibility,
    bool? allowCashOnDelivery,
    bool? allowOnlinePayment,
    bool? allowDuePayment,
    bool? allowSelfPickUp,
    bool? allowHomeDelivery,
    String? currency,
    String? timezone,
    String? language,
    bool? autoAcceptOrders,
    bool? emailNotifications,
    bool? smsNotifications,
  }) {
    return BusinessSettingsEntity(
      deliveryCharge: deliveryCharge ?? this.deliveryCharge,
      minimumOrder: minimumOrder ?? this.minimumOrder,
      contactVisibility: contactVisibility ?? this.contactVisibility,
      allowCashOnDelivery: allowCashOnDelivery ?? this.allowCashOnDelivery,
      allowOnlinePayment: allowOnlinePayment ?? this.allowOnlinePayment,
      allowDuePayment: allowDuePayment ?? this.allowDuePayment,
      allowSelfPickUp: allowSelfPickUp ?? this.allowSelfPickUp,
      allowHomeDelivery: allowHomeDelivery ?? this.allowHomeDelivery,
      currency: currency ?? this.currency,
      timezone: timezone ?? this.timezone,
      language: language ?? this.language,
      autoAcceptOrders: autoAcceptOrders ?? this.autoAcceptOrders,
      emailNotifications: emailNotifications ?? this.emailNotifications,
      smsNotifications: smsNotifications ?? this.smsNotifications,
    );
  }

  factory BusinessSettingsEntity.fromJson(Map<String, dynamic> json) =>
      _$BusinessSettingsEntityFromJson(json);

  Map<String, dynamic> toJson() => _$BusinessSettingsEntityToJson(this);

  @override
  List<Object?> get props => [
        deliveryCharge,
        minimumOrder,
        contactVisibility,
        allowCashOnDelivery,
        allowOnlinePayment,
        allowDuePayment,
        allowSelfPickUp,
        allowHomeDelivery,
        currency,
        timezone,
        language,
        autoAcceptOrders,
        emailNotifications,
        smsNotifications,
      ];
}
