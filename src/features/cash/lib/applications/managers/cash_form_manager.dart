import 'package:cash/domain/entities/cash_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:data_parser/data_parser.dart';

class CashFormManager {
  CashFormManager({
    required this.notesFieldCubit,
    required this.closingBalanceFieldCubit,
    required this.dateFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit notesFieldCubit;

  final TextFieldCubit closingBalanceFieldCubit;

  final DateTimeCubit dateFieldCubit;

  // ------- Getters -------

  TextFieldCubit get notesCubit => notesFieldCubit;

  TextFieldCubit get closingBalanceCubit => closingBalanceFieldCubit;

  DateTimeCubit get dateCubit => dateFieldCubit;

  // ------- Value getters -------

  String? get notes => notesFieldCubit.state.value;

  double? get closingBalance =>
      closingBalanceFieldCubit.state.value?.toDouble();

  DateTime? get date => dateFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [
      closingBalanceFieldCubit.validate(force: isCreating),
    ];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    notesFieldCubit.clear();

    closingBalanceFieldCubit.clear();

    dateFieldCubit.clear();

    debugPrint('CashFormManager | clear |'
        '\n notes: ${notesFieldCubit.state.value}'
        '\n closingBalance: ${closingBalanceFieldCubit.state.value}'
        '\n date: ${dateFieldCubit.state.value}');
  }

  /// ------- Get CashEntity from form -------
  CashEntity? getCashEntity({
    String? cashId,
  }) {
    // Validation is only required if creating a new cash
    final bool isCreating = cashId == null;

    if (!validate(isCreating: isCreating)) return null;

    return CashEntity(
      id: cashId,
      notes: notes,
      closingBalance: closingBalance,
      date: date,
      createdAt: isCreating ? DateTime.now() : null,
      updatedAt: DateTime.now(),
    );
  }
}
