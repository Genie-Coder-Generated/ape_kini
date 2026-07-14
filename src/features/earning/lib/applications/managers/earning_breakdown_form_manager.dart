import 'package:earning/domain/entities/earning_breakdown_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:data_parser/data_parser.dart';

class EarningBreakdownFormManager {
  EarningBreakdownFormManager({
    required this.baseAmountFieldCubit,
    required this.bonusAmountFieldCubit,
    required this.tipAmountFieldCubit,
    required this.penaltyAmountFieldCubit,
    required this.netAmountFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit baseAmountFieldCubit;

  final TextFieldCubit bonusAmountFieldCubit;

  final TextFieldCubit tipAmountFieldCubit;

  final TextFieldCubit penaltyAmountFieldCubit;

  final TextFieldCubit netAmountFieldCubit;

  // ------- Getters -------

  TextFieldCubit get baseAmountCubit => baseAmountFieldCubit;

  TextFieldCubit get bonusAmountCubit => bonusAmountFieldCubit;

  TextFieldCubit get tipAmountCubit => tipAmountFieldCubit;

  TextFieldCubit get penaltyAmountCubit => penaltyAmountFieldCubit;

  TextFieldCubit get netAmountCubit => netAmountFieldCubit;

  // ------- Value getters -------

  double? get baseAmount => baseAmountFieldCubit.state.value?.toDouble();

  double? get bonusAmount => bonusAmountFieldCubit.state.value?.toDouble();

  double? get tipAmount => tipAmountFieldCubit.state.value?.toDouble();

  double? get penaltyAmount => penaltyAmountFieldCubit.state.value?.toDouble();

  double? get netAmount => netAmountFieldCubit.state.value?.toDouble();

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    baseAmountFieldCubit.clear();

    bonusAmountFieldCubit.clear();

    tipAmountFieldCubit.clear();

    penaltyAmountFieldCubit.clear();

    netAmountFieldCubit.clear();

    debugPrint('EarningBreakdownFormManager | clear |'
        '\n baseAmount: ${baseAmountFieldCubit.state.value}'
        '\n bonusAmount: ${bonusAmountFieldCubit.state.value}'
        '\n tipAmount: ${tipAmountFieldCubit.state.value}'
        '\n penaltyAmount: ${penaltyAmountFieldCubit.state.value}'
        '\n netAmount: ${netAmountFieldCubit.state.value}');
  }

  /// ------- Get EarningBreakdownEntity from form -------
  EarningBreakdownEntity? getEarningBreakdownEntity({
    String? earningId,
  }) {
    // Validation is only required if creating a new earning
    final bool isCreating = earningId == null;

    if (!validate(isCreating: isCreating)) return null;

    return EarningBreakdownEntity(
      baseAmount: baseAmount,
      bonusAmount: bonusAmount,
      tipAmount: tipAmount,
      penaltyAmount: penaltyAmount,
      netAmount: netAmount,
    );
  }
}
