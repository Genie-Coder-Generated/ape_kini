import 'package:subscription/data/enums/subscription_status.dart';

import 'package:shop/data/enums/lock_reason.dart';

import 'package:subscription/data/enums/subscription_source.dart';

import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:subscription/applications/data/builders/i_builder/i_subscription_data_builder.dart';
import 'package:subscription/applications/data/models/subscription_form_data.dart';
import 'package:subscription/applications/managers/subscription_data_manager.dart';
import 'package:subscription/applications/managers/subscription_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:subscription/subscription.dart';

part 'edit_subscription_state.dart';

class EditSubscriptionCubit extends Cubit<EditSubscriptionState> {
  EditSubscriptionCubit({
    required this.subscriptionFormManager,
    required this.subscriptionDataManager,
    required this.subscriptionDataBuilder,
    required this.shopSelectionCubit,
  }) : super(const EditSubscriptionState());

  // ------- Field declarations -------
  final SubscriptionFormManager subscriptionFormManager;
  final SubscriptionDataManager subscriptionDataManager;
  final ISubscriptionDataBuilder subscriptionDataBuilder;

  final ShopSelectionCubit shopSelectionCubit;

  TextFieldCubit get planNameFieldCubit =>
      subscriptionFormManager.planNameCubit;

  TextFieldCubit get currencyFieldCubit =>
      subscriptionFormManager.currencyCubit;

  TextFieldCubit get amountPaidFieldCubit =>
      subscriptionFormManager.amountPaidCubit;

  SwitchCubit get autoRenewSwitchCubit =>
      subscriptionFormManager.autoRenewCubit;

  DateTimeCubit get startAtFieldCubit => subscriptionFormManager.startAtCubit;

  DateTimeCubit get endAtFieldCubit => subscriptionFormManager.endAtCubit;

  DateTimeCubit get graceEndAtFieldCubit =>
      subscriptionFormManager.graceEndAtCubit;

  DateTimeCubit get cancelledAtFieldCubit =>
      subscriptionFormManager.cancelledAtCubit;

  TextFieldCubit get featuresSnapshotMaxProductsFieldCubit =>
      subscriptionFormManager.featuresSnapshotManager.maxProductsCubit;

  SwitchCubit get featuresSnapshotCanUseAISwitchCubit =>
      subscriptionFormManager.featuresSnapshotManager.canUseAICubit;

  EnumOptionCubit<SubscriptionStatus> get subscriptionStatusNameFieldCubit =>
      subscriptionFormManager.subscriptionStatusManager.nameCubit;

  EnumOptionCubit<LockReason> get lockReasonNameFieldCubit =>
      subscriptionFormManager.lockReasonManager.nameCubit;

  EnumOptionCubit<SubscriptionSource> get subscriptionSourceNameFieldCubit =>
      subscriptionFormManager.subscriptionSourceManager.nameCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    subscriptionFormManager.clear();
    emit(const EditSubscriptionState());
  }

  void initialize(SubscriptionEntity? subscription) {
    final bool isUpdate = subscription?.id != null;
    final String? shopId = shopSelectionCubit.selectedShop?.id;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        subscriptionId: subscription?.id,
        shopId: shopId,
      ),
    );

    if (!isUpdate || subscription == null) return;

    planNameFieldCubit.onChanged(subscription.planName);

    currencyFieldCubit.onChanged(subscription.currency);

    amountPaidFieldCubit.onChanged(subscription.amountPaid.toString());

    autoRenewSwitchCubit.toggle(value: subscription.autoRenew);

    featuresSnapshotMaxProductsFieldCubit
        .onChanged(subscription.featuresSnapshot?.maxProducts.toString());

    featuresSnapshotCanUseAISwitchCubit.toggle(
        value: subscription.featuresSnapshot?.canUseAI);
  }

  // -------- Submit Subscription Edit Form -------------
  void submitSubscriptionForm({String? subscriptionId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        subscriptionFormManager.validate(isCreating: subscriptionId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Subscription Form validation failed')));
      return;
    }

    submit(subscriptionId: subscriptionId);
  }

  // ----- Save / Update the Subscription Entity -------
  Future<void> submit({String? subscriptionId}) async {
    final SubscriptionFormData? subscriptionFormData =
        _buildSubscriptionFormData(subscriptionId: subscriptionId);

    if (subscriptionFormData == null) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Invalid Subscription Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (subscriptionId == null) {
        subscriptionId = await subscriptionDataManager.saveSubscriptionInfo(
            subscriptionFormData: subscriptionFormData);
      } else {
        await subscriptionDataManager.updateSubscriptionInfo(
            subscriptionFormData: subscriptionFormData);
      }

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  SubscriptionFormData? _buildSubscriptionFormData({String? subscriptionId}) {
    final SubscriptionEntity? subscriptionEntity =
        subscriptionFormManager.getSubscriptionEntity(
      subscriptionId: subscriptionId ?? state.subscriptionId,
    );

    return subscriptionDataBuilder.buildFormData(
      subscriptionEntity: subscriptionEntity,
      shopId: state.shopId,
    );
  }
}
