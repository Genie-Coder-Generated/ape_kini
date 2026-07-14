import 'package:shop/domain/entities/business_settings_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:shop/domain/entities/contact_visibility_entity.dart';

import 'package:shop/applications/managers/contact_visibility_form_manager.dart';

import 'package:data_parser/data_parser.dart';

class BusinessSettingsFormManager {
  BusinessSettingsFormManager({
    required this.deliveryChargeFieldCubit,
    required this.minimumOrderFieldCubit,
    required this.contactVisibilityFormManager,
    required this.allowCashOnDeliverySwitchCubit,
    required this.allowOnlinePaymentSwitchCubit,
    required this.allowDuePaymentSwitchCubit,
    required this.allowSelfPickUpSwitchCubit,
    required this.allowHomeDeliverySwitchCubit,
    required this.currencyFieldCubit,
    required this.timezoneFieldCubit,
    required this.languageFieldCubit,
    required this.autoAcceptOrdersSwitchCubit,
    required this.emailNotificationsSwitchCubit,
    required this.smsNotificationsSwitchCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit deliveryChargeFieldCubit;

  final TextFieldCubit minimumOrderFieldCubit;

  final ContactVisibilityFormManager contactVisibilityFormManager;

  final SwitchCubit allowCashOnDeliverySwitchCubit;

  final SwitchCubit allowOnlinePaymentSwitchCubit;

  final SwitchCubit allowDuePaymentSwitchCubit;

  final SwitchCubit allowSelfPickUpSwitchCubit;

  final SwitchCubit allowHomeDeliverySwitchCubit;

  final TextFieldCubit currencyFieldCubit;

  final TextFieldCubit timezoneFieldCubit;

  final TextFieldCubit languageFieldCubit;

  final SwitchCubit autoAcceptOrdersSwitchCubit;

  final SwitchCubit emailNotificationsSwitchCubit;

  final SwitchCubit smsNotificationsSwitchCubit;

  // ------- Getters -------

  TextFieldCubit get deliveryChargeCubit => deliveryChargeFieldCubit;

  TextFieldCubit get minimumOrderCubit => minimumOrderFieldCubit;

  ContactVisibilityFormManager get contactVisibilityManager =>
      contactVisibilityFormManager;

  SwitchCubit get allowCashOnDeliveryCubit => allowCashOnDeliverySwitchCubit;

  SwitchCubit get allowOnlinePaymentCubit => allowOnlinePaymentSwitchCubit;

  SwitchCubit get allowDuePaymentCubit => allowDuePaymentSwitchCubit;

  SwitchCubit get allowSelfPickUpCubit => allowSelfPickUpSwitchCubit;

  SwitchCubit get allowHomeDeliveryCubit => allowHomeDeliverySwitchCubit;

  TextFieldCubit get currencyCubit => currencyFieldCubit;

  TextFieldCubit get timezoneCubit => timezoneFieldCubit;

  TextFieldCubit get languageCubit => languageFieldCubit;

  SwitchCubit get autoAcceptOrdersCubit => autoAcceptOrdersSwitchCubit;

  SwitchCubit get emailNotificationsCubit => emailNotificationsSwitchCubit;

  SwitchCubit get smsNotificationsCubit => smsNotificationsSwitchCubit;

  // ------- Value getters -------

  double? get deliveryCharge =>
      deliveryChargeFieldCubit.state.value?.toDouble();

  double? get minimumOrder => minimumOrderFieldCubit.state.value?.toDouble();

  ContactVisibilityEntity? get contactVisibility =>
      contactVisibilityFormManager.getContactVisibilityEntity();

  bool? get allowCashOnDelivery => allowCashOnDeliverySwitchCubit.state.value;

  bool? get allowOnlinePayment => allowOnlinePaymentSwitchCubit.state.value;

  bool? get allowDuePayment => allowDuePaymentSwitchCubit.state.value;

  bool? get allowSelfPickUp => allowSelfPickUpSwitchCubit.state.value;

  bool? get allowHomeDelivery => allowHomeDeliverySwitchCubit.state.value;

  String? get currency => currencyFieldCubit.state.value;

  String? get timezone => timezoneFieldCubit.state.value;

  String? get language => languageFieldCubit.state.value;

  bool? get autoAcceptOrders => autoAcceptOrdersSwitchCubit.state.value;

  bool? get emailNotifications => emailNotificationsSwitchCubit.state.value;

  bool? get smsNotifications => smsNotificationsSwitchCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [
      contactVisibilityFormManager.validate(isCreating: isCreating),
    ];

    return errors.every((error) => error == true);
  }

  // ------- Clear all -------
  void clear() {
    deliveryChargeFieldCubit.clear();

    minimumOrderFieldCubit.clear();

    contactVisibilityFormManager.clear();

    allowCashOnDeliverySwitchCubit.clear();

    allowOnlinePaymentSwitchCubit.clear();

    allowDuePaymentSwitchCubit.clear();

    allowSelfPickUpSwitchCubit.clear();

    allowHomeDeliverySwitchCubit.clear();

    currencyFieldCubit.clear();

    timezoneFieldCubit.clear();

    languageFieldCubit.clear();

    autoAcceptOrdersSwitchCubit.clear();

    emailNotificationsSwitchCubit.clear();

    smsNotificationsSwitchCubit.clear();

    debugPrint('BusinessSettingsFormManager | clear |'
        '\n deliveryCharge: ${deliveryChargeFieldCubit.state.value}'
        '\n minimumOrder: ${minimumOrderFieldCubit.state.value}'
        '\n allowCashOnDelivery: ${allowCashOnDeliverySwitchCubit.state.value}'
        '\n allowOnlinePayment: ${allowOnlinePaymentSwitchCubit.state.value}'
        '\n allowDuePayment: ${allowDuePaymentSwitchCubit.state.value}'
        '\n allowSelfPickUp: ${allowSelfPickUpSwitchCubit.state.value}'
        '\n allowHomeDelivery: ${allowHomeDeliverySwitchCubit.state.value}'
        '\n currency: ${currencyFieldCubit.state.value}'
        '\n timezone: ${timezoneFieldCubit.state.value}'
        '\n language: ${languageFieldCubit.state.value}'
        '\n autoAcceptOrders: ${autoAcceptOrdersSwitchCubit.state.value}'
        '\n emailNotifications: ${emailNotificationsSwitchCubit.state.value}'
        '\n smsNotifications: ${smsNotificationsSwitchCubit.state.value}');
  }

  /// ------- Get BusinessSettingsEntity from form -------
  BusinessSettingsEntity? getBusinessSettingsEntity({
    String? shopId,
  }) {
    // Validation is only required if creating a new shop
    final bool isCreating = shopId == null;

    if (!validate(isCreating: isCreating)) return null;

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
      smsNotifications: smsNotifications,
    );
  }
}
