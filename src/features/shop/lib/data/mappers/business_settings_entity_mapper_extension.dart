import 'package:shop/data/models/business_settings_model.dart';
import 'package:shop/domain/entities/business_settings_entity.dart';

extension BusinessSettingsModelToEntity on BusinessSettingsModel {
  BusinessSettingsEntity toEntity() {
    return BusinessSettingsEntity(
        deliveryCharge: deliveryCharge,
        minimumOrder: minimumOrder,
        contactVisibility: contactVisibility,
        allowCashOnDelivery: allowCashOnDelivery,
        allowOnlinePayment: allowOnlinePayment,
        allowDuePayment: allowDuePayment,
        allowSelfPickUp: allowSelfPickUp,
        allowHomeDelivery: allowHomeDelivery,
        currency: currency,
        timezone: timezone,
        language: language,
        autoAcceptOrders: autoAcceptOrders,
        emailNotifications: emailNotifications,
        smsNotifications: smsNotifications);
  }
}

extension BusinessSettingsEntityToModel on BusinessSettingsEntity {
  BusinessSettingsModel toModel() {
    return BusinessSettingsModel(
        deliveryCharge: deliveryCharge,
        minimumOrder: minimumOrder,
        contactVisibility: contactVisibility,
        allowCashOnDelivery: allowCashOnDelivery,
        allowOnlinePayment: allowOnlinePayment,
        allowDuePayment: allowDuePayment,
        allowSelfPickUp: allowSelfPickUp,
        allowHomeDelivery: allowHomeDelivery,
        currency: currency,
        timezone: timezone,
        language: language,
        autoAcceptOrders: autoAcceptOrders,
        emailNotifications: emailNotifications,
        smsNotifications: smsNotifications);
  }
}
