import 'package:subscription/data/enums/subscription_status.dart';

import 'package:shop/data/enums/lock_reason.dart';

import 'package:subscription/data/enums/subscription_source.dart';

import 'package:subscription/domain/entities/subscription_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:subscription_plan/domain/entities/plan_features_entity.dart';

import 'package:data_parser/data_parser.dart';

class SubscriptionFormManager {
  SubscriptionFormManager({
    required this.planNameFieldCubit,
    required this.currencyFieldCubit,
    required this.amountPaidFieldCubit,
    required this.autoRenewSwitchCubit,
    required this.startAtFieldCubit,
    required this.endAtFieldCubit,
    required this.graceEndAtFieldCubit,
    required this.cancelledAtFieldCubit,
    required this.subscriptionStatusFieldCubit,
    required this.lockReasonFieldCubit,
    required this.subscriptionSourceFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit planNameFieldCubit;

  final TextFieldCubit currencyFieldCubit;

  final TextFieldCubit amountPaidFieldCubit;

  final SwitchCubit autoRenewSwitchCubit;

  final DateTimeCubit startAtFieldCubit;

  final DateTimeCubit endAtFieldCubit;

  final DateTimeCubit graceEndAtFieldCubit;

  final DateTimeCubit cancelledAtFieldCubit;

  final EnumOptionCubit<SubscriptionStatus> subscriptionStatusFieldCubit;

  final EnumOptionCubit<LockReason> lockReasonFieldCubit;

  final EnumOptionCubit<SubscriptionSource> subscriptionSourceFieldCubit;

  // ------- Getters -------

  TextFieldCubit get planNameCubit => planNameFieldCubit;

  TextFieldCubit get currencyCubit => currencyFieldCubit;

  TextFieldCubit get amountPaidCubit => amountPaidFieldCubit;

  SwitchCubit get autoRenewCubit => autoRenewSwitchCubit;

  DateTimeCubit get startAtCubit => startAtFieldCubit;

  DateTimeCubit get endAtCubit => endAtFieldCubit;

  DateTimeCubit get graceEndAtCubit => graceEndAtFieldCubit;

  DateTimeCubit get cancelledAtCubit => cancelledAtFieldCubit;

  EnumOptionCubit<SubscriptionStatus> get subscriptionStatusCubit =>
      subscriptionStatusFieldCubit;

  EnumOptionCubit<LockReason> get lockReasonCubit => lockReasonFieldCubit;

  EnumOptionCubit<SubscriptionSource> get subscriptionSourceCubit =>
      subscriptionSourceFieldCubit;

  // ------- Value getters -------

  String? get planName => planNameFieldCubit.state.value;

  String? get currency => currencyFieldCubit.state.value;

  int? get amountPaid => amountPaidFieldCubit.state.value?.toInt();

  bool? get autoRenew => autoRenewSwitchCubit.state.value;

  DateTime? get startAt => startAtFieldCubit.state.value;

  DateTime? get endAt => endAtFieldCubit.state.value;

  DateTime? get graceEndAt => graceEndAtFieldCubit.state.value;

  DateTime? get cancelledAt => cancelledAtFieldCubit.state.value;

  SubscriptionStatus? get subscriptionStatus =>
      subscriptionStatusFieldCubit.state.selectedOption?.type;

  LockReason? get lockReason => lockReasonFieldCubit.state.selectedOption?.type;

  SubscriptionSource? get subscriptionSource =>
      subscriptionSourceFieldCubit.state.selectedOption?.type;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    planNameFieldCubit.clear();

    currencyFieldCubit.clear();

    amountPaidFieldCubit.clear();

    autoRenewSwitchCubit.clear();

    startAtFieldCubit.clear();

    endAtFieldCubit.clear();

    graceEndAtFieldCubit.clear();

    cancelledAtFieldCubit.clear();

    subscriptionStatusFieldCubit.unSelectOption();

    lockReasonFieldCubit.unSelectOption();

    subscriptionSourceFieldCubit.unSelectOption();

    debugPrint('SubscriptionFormManager | clear |'
        '\n planName: ${planNameFieldCubit.state.value}'
        '\n currency: ${currencyFieldCubit.state.value}'
        '\n amountPaid: ${amountPaidFieldCubit.state.value}'
        '\n autoRenew: ${autoRenewSwitchCubit.state.value}'
        '\n startAt: ${startAtFieldCubit.state.value}'
        '\n endAt: ${endAtFieldCubit.state.value}'
        '\n graceEndAt: ${graceEndAtFieldCubit.state.value}'
        '\n cancelledAt: ${cancelledAtFieldCubit.state.value}'
        '\n subscriptionStatus: ${subscriptionStatusFieldCubit.state.selectedOption?.type?.name}'
        '\n lockReason: ${lockReasonFieldCubit.state.selectedOption?.type?.name}'
        '\n subscriptionSource: ${subscriptionSourceFieldCubit.state.selectedOption?.type?.name}');
  }

  /// ------- Get SubscriptionEntity from form -------
  SubscriptionEntity? getSubscriptionEntity({
    String? subscriptionId,
  }) {
    // Validation is only required if creating a new subscription
    final bool isCreating = subscriptionId == null;

    if (!validate(isCreating: isCreating)) return null;

    return SubscriptionEntity(
      id: subscriptionId,
      planName: planName,
      currency: currency,
      amountPaid: amountPaid,
      autoRenew: autoRenew,
      startAt: startAt,
      endAt: endAt,
      graceEndAt: graceEndAt,
      cancelledAt: cancelledAt,
      createdAt: isCreating ? DateTime.now() : null,
      subscriptionStatus: subscriptionStatus,
      lockReason: lockReason,
      subscriptionSource: subscriptionSource,
    );
  }
}
