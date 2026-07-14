import 'package:commission_rule/data/enums/commission_applies_to.dart';

import 'package:commission_rule/domain/entities/commission_rule_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:data_parser/data_parser.dart';

class CommissionRuleFormManager {
  CommissionRuleFormManager({
    required this.nameFieldCubit,
    required this.descriptionFieldCubit,
    required this.commissionPercentFieldCubit,
    required this.minAmountFieldCubit,
    required this.maxAmountFieldCubit,
    required this.isActiveSwitchCubit,
    required this.appliesToFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit nameFieldCubit;

  final TextFieldCubit descriptionFieldCubit;

  final TextFieldCubit commissionPercentFieldCubit;

  final TextFieldCubit minAmountFieldCubit;

  final TextFieldCubit maxAmountFieldCubit;

  final SwitchCubit isActiveSwitchCubit;

  final EnumOptionCubit<CommissionAppliesTo> appliesToFieldCubit;

  // ------- Getters -------

  TextFieldCubit get nameCubit => nameFieldCubit;

  TextFieldCubit get descriptionCubit => descriptionFieldCubit;

  TextFieldCubit get commissionPercentCubit => commissionPercentFieldCubit;

  TextFieldCubit get minAmountCubit => minAmountFieldCubit;

  TextFieldCubit get maxAmountCubit => maxAmountFieldCubit;

  SwitchCubit get isActiveCubit => isActiveSwitchCubit;

  EnumOptionCubit<CommissionAppliesTo> get appliesToCubit =>
      appliesToFieldCubit;

  // ------- Value getters -------

  String? get name => nameFieldCubit.state.value;

  String? get description => descriptionFieldCubit.state.value;

  double? get commissionPercent =>
      commissionPercentFieldCubit.state.value?.toDouble();

  double? get minAmount => minAmountFieldCubit.state.value?.toDouble();

  double? get maxAmount => maxAmountFieldCubit.state.value?.toDouble();

  bool? get isActive => isActiveSwitchCubit.state.value;

  CommissionAppliesTo? get appliesTo =>
      appliesToFieldCubit.state.selectedOption?.type;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [
      nameFieldCubit.validate(force: isCreating),
      commissionPercentFieldCubit.validate(force: isCreating),
    ];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    nameFieldCubit.clear();

    descriptionFieldCubit.clear();

    commissionPercentFieldCubit.clear();

    minAmountFieldCubit.clear();

    maxAmountFieldCubit.clear();

    isActiveSwitchCubit.clear();

    appliesToFieldCubit.unSelectOption();

    debugPrint('CommissionRuleFormManager | clear |'
        '\n name: ${nameFieldCubit.state.value}'
        '\n description: ${descriptionFieldCubit.state.value}'
        '\n commissionPercent: ${commissionPercentFieldCubit.state.value}'
        '\n minAmount: ${minAmountFieldCubit.state.value}'
        '\n maxAmount: ${maxAmountFieldCubit.state.value}'
        '\n isActive: ${isActiveSwitchCubit.state.value}'
        '\n appliesTo: ${appliesToFieldCubit.state.selectedOption?.type?.name}');
  }

  /// ------- Get CommissionRuleEntity from form -------
  CommissionRuleEntity? getCommissionRuleEntity({
    String? commissionRuleId,
  }) {
    // Validation is only required if creating a new commissionRule
    final bool isCreating = commissionRuleId == null;

    if (!validate(isCreating: isCreating)) return null;

    return CommissionRuleEntity(
      id: commissionRuleId,
      name: name,
      description: description,
      commissionPercent: commissionPercent,
      minAmount: minAmount,
      maxAmount: maxAmount,
      isActive: isActive,
      createdAt: isCreating ? DateTime.now() : null,
      updatedAt: DateTime.now(),
      appliesTo: appliesTo,
    );
  }
}
