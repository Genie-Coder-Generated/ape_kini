import 'package:shop/data/enums/seller_type.dart';

import 'package:subscription_plan/data/enums/billing_cycle.dart';

import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:subscription_plan/applications/data/builders/i_builder/i_subscription_plan_data_builder.dart';
import 'package:subscription_plan/applications/data/models/subscription_plan_form_data.dart';
import 'package:subscription_plan/applications/managers/subscription_plan_data_manager.dart';
import 'package:subscription_plan/applications/managers/subscription_plan_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:subscription_plan/subscription_plan.dart';

part 'edit_subscription_plan_state.dart';

class EditSubscriptionPlanCubit extends Cubit<EditSubscriptionPlanState> {
  EditSubscriptionPlanCubit({
    required this.subscriptionPlanFormManager,
    required this.subscriptionPlanDataManager,
    required this.subscriptionPlanDataBuilder,
  }) : super(const EditSubscriptionPlanState());

  // ------- Field declarations -------
  final SubscriptionPlanFormManager subscriptionPlanFormManager;
  final SubscriptionPlanDataManager subscriptionPlanDataManager;
  final ISubscriptionPlanDataBuilder subscriptionPlanDataBuilder;

  TextFieldCubit get nameFieldCubit => subscriptionPlanFormManager.nameCubit;

  TextFieldCubit get displayNameFieldCubit =>
      subscriptionPlanFormManager.displayNameCubit;

  TextFieldCubit get descriptionFieldCubit =>
      subscriptionPlanFormManager.descriptionCubit;

  TextFieldCubit get priceFieldCubit => subscriptionPlanFormManager.priceCubit;

  TextFieldCubit get currencyFieldCubit =>
      subscriptionPlanFormManager.currencyCubit;

  TextFieldCubit get durationDaysFieldCubit =>
      subscriptionPlanFormManager.durationDaysCubit;

  TextFieldCubit get trialDaysFieldCubit =>
      subscriptionPlanFormManager.trialDaysCubit;

  EnumOptionCubit<BillingCycle> get billingCycleNameFieldCubit =>
      subscriptionPlanFormManager.billingCycleManager.nameCubit;

  SwitchCubit get isActiveSwitchCubit =>
      subscriptionPlanFormManager.isActiveCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    subscriptionPlanFormManager.clear();
    emit(const EditSubscriptionPlanState());
  }

  void initialize(SubscriptionPlanEntity? subscriptionPlan) {
    final bool isUpdate = subscriptionPlan?.id != null;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        subscriptionPlanId: subscriptionPlan?.id,
      ),
    );

    if (!isUpdate || subscriptionPlan == null) return;

    nameFieldCubit.onChanged(subscriptionPlan.name);

    displayNameFieldCubit.onChanged(subscriptionPlan.displayName);

    descriptionFieldCubit.onChanged(subscriptionPlan.description);

    priceFieldCubit.onChanged(subscriptionPlan.price?.toFormattedString());

    currencyFieldCubit.onChanged(subscriptionPlan.currency);

    durationDaysFieldCubit.onChanged(subscriptionPlan.durationDays.toString());

    trialDaysFieldCubit.onChanged(subscriptionPlan.trialDays.toString());

    isActiveSwitchCubit.toggle(value: subscriptionPlan.isActive);
  }

  // -------- Submit SubscriptionPlan Edit Form -------------
  void submitSubscriptionPlanForm({String? subscriptionPlanId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        subscriptionPlanFormManager.validate(
            isCreating: subscriptionPlanId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed(
              'SubscriptionPlan Form validation failed')));
      return;
    }

    submit(subscriptionPlanId: subscriptionPlanId);
  }

  // ----- Save / Update the SubscriptionPlan Entity -------
  Future<void> submit({String? subscriptionPlanId}) async {
    final SubscriptionPlanFormData? subscriptionPlanFormData =
        _buildSubscriptionPlanFormData(subscriptionPlanId: subscriptionPlanId);

    if (subscriptionPlanFormData == null) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Invalid SubscriptionPlan Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (subscriptionPlanId == null) {
        subscriptionPlanId =
            await subscriptionPlanDataManager.saveSubscriptionPlanInfo(
                subscriptionPlanFormData: subscriptionPlanFormData);
      } else {
        await subscriptionPlanDataManager.updateSubscriptionPlanInfo(
            subscriptionPlanFormData: subscriptionPlanFormData);
      }

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  SubscriptionPlanFormData? _buildSubscriptionPlanFormData(
      {String? subscriptionPlanId}) {
    final SubscriptionPlanEntity? subscriptionPlanEntity =
        subscriptionPlanFormManager.getSubscriptionPlanEntity(
      subscriptionPlanId: subscriptionPlanId ?? state.subscriptionPlanId,
    );

    return subscriptionPlanDataBuilder.buildFormData(
      subscriptionPlanEntity: subscriptionPlanEntity,
    );
  }
}
