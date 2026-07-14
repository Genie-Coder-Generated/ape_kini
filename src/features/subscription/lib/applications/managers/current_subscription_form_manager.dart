import 'package:subscription/data/enums/subscription_source.dart';

import 'package:subscription/data/enums/subscription_status.dart';

import 'package:subscription/domain/entities/current_subscription_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:subscription_plan/domain/entities/plan_features_entity.dart';

class CurrentSubscriptionFormManager {
  CurrentSubscriptionFormManager({
    required this.startAtFieldCubit,
    required this.endAtFieldCubit,
    required this.graceEndAtFieldCubit,
    required this.subscriptionSourceFieldCubit,
    required this.subscriptionStatusFieldCubit,
    required this.planIdFieldCubit,
    required this.planNameFieldCubit,
    required this.autoRenewSwitchCubit,
  });

  // ------- Declare Fields -------

  final DateTimeCubit startAtFieldCubit;

  final DateTimeCubit endAtFieldCubit;

  final DateTimeCubit graceEndAtFieldCubit;

  final EnumOptionCubit<SubscriptionSource> subscriptionSourceFieldCubit;

  final EnumOptionCubit<SubscriptionStatus> subscriptionStatusFieldCubit;

  final TextFieldCubit planIdFieldCubit;

  final TextFieldCubit planNameFieldCubit;

  final SwitchCubit autoRenewSwitchCubit;

  // ------- Getters -------

  DateTimeCubit get startAtCubit => startAtFieldCubit;

  DateTimeCubit get endAtCubit => endAtFieldCubit;

  DateTimeCubit get graceEndAtCubit => graceEndAtFieldCubit;

  EnumOptionCubit<SubscriptionSource> get subscriptionSourceCubit =>
      subscriptionSourceFieldCubit;

  EnumOptionCubit<SubscriptionStatus> get subscriptionStatusCubit =>
      subscriptionStatusFieldCubit;

  TextFieldCubit get planIdCubit => planIdFieldCubit;

  TextFieldCubit get planNameCubit => planNameFieldCubit;

  SwitchCubit get autoRenewCubit => autoRenewSwitchCubit;

  // ------- Value getters -------

  DateTime? get startAt => startAtFieldCubit.state.value;

  DateTime? get endAt => endAtFieldCubit.state.value;

  DateTime? get graceEndAt => graceEndAtFieldCubit.state.value;

  SubscriptionSource? get subscriptionSource =>
      subscriptionSourceFieldCubit.state.selectedOption?.type;

  SubscriptionStatus? get subscriptionStatus =>
      subscriptionStatusFieldCubit.state.selectedOption?.type;

  String? get planId => planIdFieldCubit.state.value;

  String? get planName => planNameFieldCubit.state.value;

  bool? get autoRenew => autoRenewSwitchCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    startAtFieldCubit.clear();

    endAtFieldCubit.clear();

    graceEndAtFieldCubit.clear();

    subscriptionSourceFieldCubit.unSelectOption();

    subscriptionStatusFieldCubit.unSelectOption();

    planIdFieldCubit.clear();

    planNameFieldCubit.clear();

    autoRenewSwitchCubit.clear();

    debugPrint('CurrentSubscriptionFormManager | clear |'
        '\n startAt: ${startAtFieldCubit.state.value}'
        '\n endAt: ${endAtFieldCubit.state.value}'
        '\n graceEndAt: ${graceEndAtFieldCubit.state.value}'
        '\n subscriptionSource: ${subscriptionSourceFieldCubit.state.selectedOption?.type?.name}'
        '\n subscriptionStatus: ${subscriptionStatusFieldCubit.state.selectedOption?.type?.name}'
        '\n planId: ${planIdFieldCubit.state.value}'
        '\n planName: ${planNameFieldCubit.state.value}'
        '\n autoRenew: ${autoRenewSwitchCubit.state.value}');
  }

  /// ------- Get CurrentSubscriptionEntity from form -------
  CurrentSubscriptionEntity? getCurrentSubscriptionEntity({
    String? subscriptionId,
  }) {
    // Validation is only required if creating a new subscription
    final bool isCreating = subscriptionId == null;

    if (!validate(isCreating: isCreating)) return null;

    return CurrentSubscriptionEntity(
      startAt: startAt,
      endAt: endAt,
      graceEndAt: graceEndAt,
      subscriptionSource: subscriptionSource,
      subscriptionStatus: subscriptionStatus,
      planId: planId,
      planName: planName,
      autoRenew: autoRenew,
    );
  }
}
