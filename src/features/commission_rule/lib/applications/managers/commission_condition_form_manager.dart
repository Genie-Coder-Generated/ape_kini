import 'package:commission_rule/domain/entities/commission_condition_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:data_parser/data_parser.dart';

class CommissionConditionFormManager {
  CommissionConditionFormManager({
    required this.minOrderAmountFieldCubit,
    required this.maxOrderAmountFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit minOrderAmountFieldCubit;

  final TextFieldCubit maxOrderAmountFieldCubit;

  // ------- Getters -------

  TextFieldCubit get minOrderAmountCubit => minOrderAmountFieldCubit;

  TextFieldCubit get maxOrderAmountCubit => maxOrderAmountFieldCubit;

  // ------- Value getters -------

  double? get minOrderAmount =>
      minOrderAmountFieldCubit.state.value?.toDouble();

  double? get maxOrderAmount =>
      maxOrderAmountFieldCubit.state.value?.toDouble();

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    minOrderAmountFieldCubit.clear();

    maxOrderAmountFieldCubit.clear();

    debugPrint('CommissionConditionFormManager | clear |'
        '\n minOrderAmount: ${minOrderAmountFieldCubit.state.value}'
        '\n maxOrderAmount: ${maxOrderAmountFieldCubit.state.value}');
  }

  /// ------- Get CommissionConditionEntity from form -------
  CommissionConditionEntity? getCommissionConditionEntity({
    String? commissionRuleId,
  }) {
    // Validation is only required if creating a new commissionRule
    final bool isCreating = commissionRuleId == null;

    if (!validate(isCreating: isCreating)) return null;

    return CommissionConditionEntity(
      minOrderAmount: minOrderAmount,
      maxOrderAmount: maxOrderAmount,
    );
  }
}
