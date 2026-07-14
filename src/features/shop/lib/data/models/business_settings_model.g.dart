// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'business_settings_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BusinessSettingsModel _$BusinessSettingsModelFromJson(
        Map<String, dynamic> json) =>
    BusinessSettingsModel(
      deliveryCharge: json['deliveryCharge'] as double?,
      minimumOrder: json['minimumOrder'] as double?,
      contactVisibility: json['contactVisibility'] == null
          ? null
          : ContactVisibilityEntity.fromJson(
              json['contactVisibility'] as Map<String, dynamic>,
            ),
      allowCashOnDelivery: json['allowCashOnDelivery'] as bool?,
      allowOnlinePayment: json['allowOnlinePayment'] as bool?,
      allowDuePayment: json['allowDuePayment'] as bool?,
      allowSelfPickUp: json['allowSelfPickUp'] as bool?,
      allowHomeDelivery: json['allowHomeDelivery'] as bool?,
      currency: json['currency'] as String?,
      timezone: json['timezone'] as String?,
      language: json['language'] as String?,
      autoAcceptOrders: json['autoAcceptOrders'] as bool?,
      emailNotifications: json['emailNotifications'] as bool?,
      smsNotifications: json['smsNotifications'] as bool?,
    );

Map<String, dynamic> _$BusinessSettingsModelToJson(
  BusinessSettingsModel instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('deliveryCharge', instance.deliveryCharge);

  writeNotNull('minimumOrder', instance.minimumOrder);

  writeNotNull('contactVisibility', instance.contactVisibility);

  writeNotNull('allowCashOnDelivery', instance.allowCashOnDelivery);

  writeNotNull('allowOnlinePayment', instance.allowOnlinePayment);

  writeNotNull('allowDuePayment', instance.allowDuePayment);

  writeNotNull('allowSelfPickUp', instance.allowSelfPickUp);

  writeNotNull('allowHomeDelivery', instance.allowHomeDelivery);

  writeNotNull('currency', instance.currency);

  writeNotNull('timezone', instance.timezone);

  writeNotNull('language', instance.language);

  writeNotNull('autoAcceptOrders', instance.autoAcceptOrders);

  writeNotNull('emailNotifications', instance.emailNotifications);

  writeNotNull('smsNotifications', instance.smsNotifications);

  return val;
}
