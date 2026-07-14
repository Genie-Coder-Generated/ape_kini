import 'package:shop/data/enums/seller_type.dart';

import 'package:subscription_plan/data/enums/billing_cycle.dart';

import 'package:subscription_plan/domain/entities/subscription_plan_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:subscription_plan/domain/entities/plan_features_entity.dart';

import 'package:data_parser/data_parser.dart';

class SubscriptionPlanFormManager {
  SubscriptionPlanFormManager({
    required this.forSellersFieldCubit,
    required this.nameFieldCubit,
    required this.displayNameFieldCubit,
    required this.descriptionFieldCubit,
    required this.priceFieldCubit,
    required this.currencyFieldCubit,
    required this.durationDaysFieldCubit,
    required this.trialDaysFieldCubit,
    required this.billingCycleFieldCubit,
    required this.isActiveSwitchCubit,
  });

  // ------- Declare Fields -------

  final MultiEnumOptionCubit<SellerType> forSellersFieldCubit;

  final TextFieldCubit nameFieldCubit;

  final TextFieldCubit displayNameFieldCubit;

  final TextFieldCubit descriptionFieldCubit;

  final TextFieldCubit priceFieldCubit;

  final TextFieldCubit currencyFieldCubit;

  final TextFieldCubit durationDaysFieldCubit;

  final TextFieldCubit trialDaysFieldCubit;

  final EnumOptionCubit<BillingCycle> billingCycleFieldCubit;

  final SwitchCubit isActiveSwitchCubit;

  // ------- Getters -------

  MultiEnumOptionCubit<SellerType> get forSellersCubit => forSellersFieldCubit;

  TextFieldCubit get nameCubit => nameFieldCubit;

  TextFieldCubit get displayNameCubit => displayNameFieldCubit;

  TextFieldCubit get descriptionCubit => descriptionFieldCubit;

  TextFieldCubit get priceCubit => priceFieldCubit;

  TextFieldCubit get currencyCubit => currencyFieldCubit;

  TextFieldCubit get durationDaysCubit => durationDaysFieldCubit;

  TextFieldCubit get trialDaysCubit => trialDaysFieldCubit;

  EnumOptionCubit<BillingCycle> get billingCycleCubit => billingCycleFieldCubit;

  SwitchCubit get isActiveCubit => isActiveSwitchCubit;

  // ------- Value getters -------

  List<SellerType>? get forSellers => forSellersFieldCubit.selectedTypes;

  String? get name => nameFieldCubit.state.value;

  String? get displayName => displayNameFieldCubit.state.value;

  String? get description => descriptionFieldCubit.state.value;

  double? get price => priceFieldCubit.state.value?.toDouble();

  String? get currency => currencyFieldCubit.state.value;

  int? get durationDays => durationDaysFieldCubit.state.value?.toInt();

  int? get trialDays => trialDaysFieldCubit.state.value?.toInt();

  BillingCycle? get billingCycle =>
      billingCycleFieldCubit.state.selectedOption?.type;

  bool? get isActive => isActiveSwitchCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    forSellersFieldCubit.clearSelection();

    nameFieldCubit.clear();

    displayNameFieldCubit.clear();

    descriptionFieldCubit.clear();

    priceFieldCubit.clear();

    currencyFieldCubit.clear();

    durationDaysFieldCubit.clear();

    trialDaysFieldCubit.clear();

    billingCycleFieldCubit.unSelectOption();

    isActiveSwitchCubit.clear();

    debugPrint('SubscriptionPlanFormManager | clear |'
        '\n forSellers: ${forSellersFieldCubit.state.selectedTypes}'
        '\n name: ${nameFieldCubit.state.value}'
        '\n displayName: ${displayNameFieldCubit.state.value}'
        '\n description: ${descriptionFieldCubit.state.value}'
        '\n price: ${priceFieldCubit.state.value}'
        '\n currency: ${currencyFieldCubit.state.value}'
        '\n durationDays: ${durationDaysFieldCubit.state.value}'
        '\n trialDays: ${trialDaysFieldCubit.state.value}'
        '\n billingCycle: ${billingCycleFieldCubit.state.selectedOption?.type?.name}'
        '\n isActive: ${isActiveSwitchCubit.state.value}');
  }

  /// ------- Get SubscriptionPlanEntity from form -------
  SubscriptionPlanEntity? getSubscriptionPlanEntity({
    String? subscriptionPlanId,
  }) {
    // Validation is only required if creating a new subscriptionPlan
    final bool isCreating = subscriptionPlanId == null;

    if (!validate(isCreating: isCreating)) return null;

    return SubscriptionPlanEntity(
      forSellers: forSellers,
      id: subscriptionPlanId,
      name: name,
      displayName: displayName,
      description: description,
      price: price,
      currency: currency,
      durationDays: durationDays,
      trialDays: trialDays,
      billingCycle: billingCycle,
      isActive: isActive,
    );
  }
}
