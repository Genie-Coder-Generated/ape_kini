import 'package:subscription_plan/domain/entities/plan_features_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:data_parser/data_parser.dart';

class PlanFeaturesFormManager {
  PlanFeaturesFormManager({
    required this.maxProductsFieldCubit,
    required this.maxStaffFieldCubit,
    required this.maxOrdersFieldCubit,
    required this.storageGBFieldCubit,
    required this.analyticsEnabledSwitchCubit,
    required this.prioritySupportSwitchCubit,
    required this.customDomainSwitchCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit maxProductsFieldCubit;

  final TextFieldCubit maxStaffFieldCubit;

  final TextFieldCubit maxOrdersFieldCubit;

  final TextFieldCubit storageGBFieldCubit;

  final SwitchCubit analyticsEnabledSwitchCubit;

  final SwitchCubit prioritySupportSwitchCubit;

  final SwitchCubit customDomainSwitchCubit;

  // ------- Getters -------

  TextFieldCubit get maxProductsCubit => maxProductsFieldCubit;

  TextFieldCubit get maxStaffCubit => maxStaffFieldCubit;

  TextFieldCubit get maxOrdersCubit => maxOrdersFieldCubit;

  TextFieldCubit get storageGBCubit => storageGBFieldCubit;

  SwitchCubit get analyticsEnabledCubit => analyticsEnabledSwitchCubit;

  SwitchCubit get prioritySupportCubit => prioritySupportSwitchCubit;

  SwitchCubit get customDomainCubit => customDomainSwitchCubit;

  // ------- Value getters -------

  int? get maxProducts => maxProductsFieldCubit.state.value?.toInt();

  int? get maxStaff => maxStaffFieldCubit.state.value?.toInt();

  int? get maxOrders => maxOrdersFieldCubit.state.value?.toInt();

  int? get storageGB => storageGBFieldCubit.state.value?.toInt();

  bool? get analyticsEnabled => analyticsEnabledSwitchCubit.state.value;

  bool? get prioritySupport => prioritySupportSwitchCubit.state.value;

  bool? get customDomain => customDomainSwitchCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    maxProductsFieldCubit.clear();

    maxStaffFieldCubit.clear();

    maxOrdersFieldCubit.clear();

    storageGBFieldCubit.clear();

    analyticsEnabledSwitchCubit.clear();

    prioritySupportSwitchCubit.clear();

    customDomainSwitchCubit.clear();

    debugPrint('PlanFeaturesFormManager | clear |'
        '\n maxProducts: ${maxProductsFieldCubit.state.value}'
        '\n maxStaff: ${maxStaffFieldCubit.state.value}'
        '\n maxOrders: ${maxOrdersFieldCubit.state.value}'
        '\n storageGB: ${storageGBFieldCubit.state.value}'
        '\n analyticsEnabled: ${analyticsEnabledSwitchCubit.state.value}'
        '\n prioritySupport: ${prioritySupportSwitchCubit.state.value}'
        '\n customDomain: ${customDomainSwitchCubit.state.value}');
  }

  /// ------- Get PlanFeaturesEntity from form -------
  PlanFeaturesEntity? getPlanFeaturesEntity({
    String? subscriptionPlanId,
  }) {
    // Validation is only required if creating a new subscriptionPlan
    final bool isCreating = subscriptionPlanId == null;

    if (!validate(isCreating: isCreating)) return null;

    return PlanFeaturesEntity(
      maxProducts: maxProducts,
      maxStaff: maxStaff,
      maxOrders: maxOrders,
      storageGB: storageGB,
      analyticsEnabled: analyticsEnabled,
      prioritySupport: prioritySupport,
      customDomain: customDomain,
    );
  }
}
