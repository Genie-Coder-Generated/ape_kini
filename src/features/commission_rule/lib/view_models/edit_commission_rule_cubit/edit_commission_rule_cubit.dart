import 'package:commission_rule/data/enums/commission_applies_to.dart';

import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:commission_rule/applications/data/builders/i_builder/i_commission_rule_data_builder.dart';
import 'package:commission_rule/applications/data/models/commission_rule_form_data.dart';
import 'package:commission_rule/applications/managers/commission_rule_data_manager.dart';
import 'package:commission_rule/applications/managers/commission_rule_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:commission_rule/commission_rule.dart';

part 'edit_commission_rule_state.dart';

class EditCommissionRuleCubit extends Cubit<EditCommissionRuleState> {
  EditCommissionRuleCubit({
    required this.commissionRuleFormManager,
    required this.commissionRuleDataManager,
    required this.commissionRuleDataBuilder,
  }) : super(const EditCommissionRuleState());

  // ------- Field declarations -------
  final CommissionRuleFormManager commissionRuleFormManager;
  final CommissionRuleDataManager commissionRuleDataManager;
  final ICommissionRuleDataBuilder commissionRuleDataBuilder;

  TextFieldCubit get nameFieldCubit => commissionRuleFormManager.nameCubit;

  TextFieldCubit get descriptionFieldCubit =>
      commissionRuleFormManager.descriptionCubit;

  TextFieldCubit get commissionPercentFieldCubit =>
      commissionRuleFormManager.commissionPercentCubit;

  TextFieldCubit get minAmountFieldCubit =>
      commissionRuleFormManager.minAmountCubit;

  TextFieldCubit get maxAmountFieldCubit =>
      commissionRuleFormManager.maxAmountCubit;

  SwitchCubit get isActiveSwitchCubit =>
      commissionRuleFormManager.isActiveCubit;

  EnumOptionCubit<CommissionAppliesTo> get appliesToNameFieldCubit =>
      commissionRuleFormManager.appliesToManager.nameCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    commissionRuleFormManager.clear();
    emit(const EditCommissionRuleState());
  }

  void initialize(CommissionRuleEntity? commissionRule) {
    final bool isUpdate = commissionRule?.id != null;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        commissionRuleId: commissionRule?.id,
      ),
    );

    if (!isUpdate || commissionRule == null) return;

    nameFieldCubit.onChanged(commissionRule.name);

    descriptionFieldCubit.onChanged(commissionRule.description);

    commissionPercentFieldCubit
        .onChanged(commissionRule.commissionPercent?.toFormattedString());

    minAmountFieldCubit
        .onChanged(commissionRule.minAmount?.toFormattedString());

    maxAmountFieldCubit
        .onChanged(commissionRule.maxAmount?.toFormattedString());

    isActiveSwitchCubit.toggle(value: commissionRule.isActive);
  }

  // -------- Submit CommissionRule Edit Form -------------
  void submitCommissionRuleForm({String? commissionRuleId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        commissionRuleFormManager.validate(
            isCreating: commissionRuleId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('CommissionRule Form validation failed')));
      return;
    }

    submit(commissionRuleId: commissionRuleId);
  }

  // ----- Save / Update the CommissionRule Entity -------
  Future<void> submit({String? commissionRuleId}) async {
    final CommissionRuleFormData? commissionRuleFormData =
        _buildCommissionRuleFormData(commissionRuleId: commissionRuleId);

    if (commissionRuleFormData == null) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Invalid CommissionRule Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (commissionRuleId == null) {
        commissionRuleId =
            await commissionRuleDataManager.saveCommissionRuleInfo(
                commissionRuleFormData: commissionRuleFormData);
      } else {
        await commissionRuleDataManager.updateCommissionRuleInfo(
            commissionRuleFormData: commissionRuleFormData);
      }

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  CommissionRuleFormData? _buildCommissionRuleFormData(
      {String? commissionRuleId}) {
    final CommissionRuleEntity? commissionRuleEntity =
        commissionRuleFormManager.getCommissionRuleEntity(
      commissionRuleId: commissionRuleId ?? state.commissionRuleId,
    );

    return commissionRuleDataBuilder.buildFormData(
      commissionRuleEntity: commissionRuleEntity,
    );
  }
}
