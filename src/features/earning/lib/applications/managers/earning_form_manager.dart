import 'package:earning/data/enums/earning_type.dart';

import 'package:earning/data/enums/earning_status.dart';

import 'package:earning/domain/entities/earning_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:data_parser/data_parser.dart';

class EarningFormManager {
  EarningFormManager({
    required this.amountFieldCubit,
    required this.processedAtFieldCubit,
    required this.earningTypeFieldCubit,
    required this.statusFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit amountFieldCubit;

  final DateTimeCubit processedAtFieldCubit;

  final EnumOptionCubit<EarningType> earningTypeFieldCubit;

  final EnumOptionCubit<EarningStatus> statusFieldCubit;

  // ------- Getters -------

  TextFieldCubit get amountCubit => amountFieldCubit;

  DateTimeCubit get processedAtCubit => processedAtFieldCubit;

  EnumOptionCubit<EarningType> get earningTypeCubit => earningTypeFieldCubit;

  EnumOptionCubit<EarningStatus> get statusCubit => statusFieldCubit;

  // ------- Value getters -------

  double? get amount => amountFieldCubit.state.value?.toDouble();

  DateTime? get processedAt => processedAtFieldCubit.state.value;

  EarningType? get earningType =>
      earningTypeFieldCubit.state.selectedOption?.type;

  EarningStatus? get status => statusFieldCubit.state.selectedOption?.type;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    amountFieldCubit.clear();

    processedAtFieldCubit.clear();

    earningTypeFieldCubit.unSelectOption();

    statusFieldCubit.unSelectOption();

    debugPrint('EarningFormManager | clear |'
        '\n amount: ${amountFieldCubit.state.value}'
        '\n processedAt: ${processedAtFieldCubit.state.value}'
        '\n earningType: ${earningTypeFieldCubit.state.selectedOption?.type?.name}'
        '\n status: ${statusFieldCubit.state.selectedOption?.type?.name}');
  }

  /// ------- Get EarningEntity from form -------
  EarningEntity? getEarningEntity({
    String? earningId,
  }) {
    // Validation is only required if creating a new earning
    final bool isCreating = earningId == null;

    if (!validate(isCreating: isCreating)) return null;

    return EarningEntity(
      id: earningId,
      amount: amount,
      processedAt: processedAt,
      createdAt: isCreating ? DateTime.now() : null,
      earningType: earningType,
      status: status,
    );
  }
}
