import 'package:json_annotation/json_annotation.dart';
import 'package:shop/domain/entities/business_settings_entity.dart';
// import 'package:shop/shop.dart';

import 'package:shop/domain/entities/contact_visibility_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Shop entity from json and to json
part 'business_settings_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class BusinessSettingsModel extends BusinessSettingsEntity {
  const BusinessSettingsModel({
    super.deliveryCharge,
    super.minimumOrder,
    super.contactVisibility,
    super.allowCashOnDelivery,
    super.allowOnlinePayment,
    super.allowDuePayment,
    super.allowSelfPickUp,
    super.allowHomeDelivery,
    super.currency,
    super.timezone,
    super.language,
    super.autoAcceptOrders,
    super.emailNotifications,
    super.smsNotifications,
  });

  factory BusinessSettingsModel.fromJson(Map<String, dynamic> json) =>
      _$BusinessSettingsModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$BusinessSettingsModelToJson(this);
}
