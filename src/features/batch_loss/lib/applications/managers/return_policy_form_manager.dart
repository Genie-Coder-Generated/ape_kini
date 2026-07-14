import 'package:batch_loss/data/enums/return_reason.dart';

import 'package:batch_loss/data/enums/return_reason.dart';

import 'package:batch_loss/domain/entities/return_policy_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:data_parser/data_parser.dart';

class ReturnPolicyFormManager {
  ReturnPolicyFormManager({
    required this.allowedReasonsFieldCubit,
    required this.disallowedReasonsFieldCubit,
    required this.maxDaysAfterPurchaseFieldCubit,
    required this.allowReturnSwitchCubit,
  });

  // ------- Declare Fields -------

  final MultiEnumOptionCubit<ReturnReason> allowedReasonsFieldCubit;

  final MultiEnumOptionCubit<ReturnReason> disallowedReasonsFieldCubit;

  final TextFieldCubit maxDaysAfterPurchaseFieldCubit;

  final SwitchCubit allowReturnSwitchCubit;

  // ------- Getters -------

  MultiEnumOptionCubit<ReturnReason> get allowedReasonsCubit =>
      allowedReasonsFieldCubit;

  MultiEnumOptionCubit<ReturnReason> get disallowedReasonsCubit =>
      disallowedReasonsFieldCubit;

  TextFieldCubit get maxDaysAfterPurchaseCubit =>
      maxDaysAfterPurchaseFieldCubit;

  SwitchCubit get allowReturnCubit => allowReturnSwitchCubit;

  // ------- Value getters -------

  List<ReturnReason>? get allowedReasons =>
      allowedReasonsFieldCubit.selectedTypes;

  List<ReturnReason>? get disallowedReasons =>
      disallowedReasonsFieldCubit.selectedTypes;

  int? get maxDaysAfterPurchase =>
      maxDaysAfterPurchaseFieldCubit.state.value?.toInt();

  bool? get allowReturn => allowReturnSwitchCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    allowedReasonsFieldCubit.clearSelection();

    disallowedReasonsFieldCubit.clearSelection();

    maxDaysAfterPurchaseFieldCubit.clear();

    allowReturnSwitchCubit.clear();

    debugPrint('ReturnPolicyFormManager | clear |'
        '\n allowedReasons: ${allowedReasonsFieldCubit.state.selectedTypes}'
        '\n disallowedReasons: ${disallowedReasonsFieldCubit.state.selectedTypes}'
        '\n maxDaysAfterPurchase: ${maxDaysAfterPurchaseFieldCubit.state.value}'
        '\n allowReturn: ${allowReturnSwitchCubit.state.value}');
  }

  /// ------- Get ReturnPolicyEntity from form -------
  ReturnPolicyEntity? getReturnPolicyEntity({
    String? batchLossId,
  }) {
    // Validation is only required if creating a new batchLoss
    final bool isCreating = batchLossId == null;

    if (!validate(isCreating: isCreating)) return null;

    return ReturnPolicyEntity(
      allowedReasons: allowedReasons,
      disallowedReasons: disallowedReasons,
      maxDaysAfterPurchase: maxDaysAfterPurchase,
      allowReturn: allowReturn,
    );
  }
}
