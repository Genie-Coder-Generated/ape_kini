import 'package:salary/data/enums/salary_status.dart';

import 'package:salary/domain/entities/salary_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:data_parser/data_parser.dart';

class SalaryFormManager {
  SalaryFormManager({
    required this.totalSalaryFieldCubit,
    required this.salaryMonthFieldCubit,
    required this.baseSalaryFieldCubit,
    required this.bonusFieldCubit,
    required this.deductionFieldCubit,
    required this.salaryStatusFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit totalSalaryFieldCubit;

  final TextFieldCubit salaryMonthFieldCubit;

  final TextFieldCubit baseSalaryFieldCubit;

  final TextFieldCubit bonusFieldCubit;

  final TextFieldCubit deductionFieldCubit;

  final EnumOptionCubit<SalaryStatus> salaryStatusFieldCubit;

  // ------- Getters -------

  TextFieldCubit get totalSalaryCubit => totalSalaryFieldCubit;

  TextFieldCubit get salaryMonthCubit => salaryMonthFieldCubit;

  TextFieldCubit get baseSalaryCubit => baseSalaryFieldCubit;

  TextFieldCubit get bonusCubit => bonusFieldCubit;

  TextFieldCubit get deductionCubit => deductionFieldCubit;

  EnumOptionCubit<SalaryStatus> get salaryStatusCubit => salaryStatusFieldCubit;

  // ------- Value getters -------

  double? get totalSalary => totalSalaryFieldCubit.state.value?.toDouble();

  String? get salaryMonth => salaryMonthFieldCubit.state.value;

  double? get baseSalary => baseSalaryFieldCubit.state.value?.toDouble();

  double? get bonus => bonusFieldCubit.state.value?.toDouble();

  double? get deduction => deductionFieldCubit.state.value?.toDouble();

  SalaryStatus? get salaryStatus =>
      salaryStatusFieldCubit.state.selectedOption?.type;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [
      baseSalaryFieldCubit.validate(force: isCreating),
    ];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    totalSalaryFieldCubit.clear();

    salaryMonthFieldCubit.clear();

    baseSalaryFieldCubit.clear();

    bonusFieldCubit.clear();

    deductionFieldCubit.clear();

    salaryStatusFieldCubit.unSelectOption();

    debugPrint('SalaryFormManager | clear |'
        '\n totalSalary: ${totalSalaryFieldCubit.state.value}'
        '\n salaryMonth: ${salaryMonthFieldCubit.state.value}'
        '\n baseSalary: ${baseSalaryFieldCubit.state.value}'
        '\n bonus: ${bonusFieldCubit.state.value}'
        '\n deduction: ${deductionFieldCubit.state.value}'
        '\n salaryStatus: ${salaryStatusFieldCubit.state.selectedOption?.type?.name}');
  }

  /// ------- Get SalaryEntity from form -------
  SalaryEntity? getSalaryEntity({
    String? salaryId,
  }) {
    // Validation is only required if creating a new salary
    final bool isCreating = salaryId == null;

    if (!validate(isCreating: isCreating)) return null;

    return SalaryEntity(
      id: salaryId,
      totalSalary: totalSalary,
      salaryMonth: salaryMonth,
      baseSalary: baseSalary,
      bonus: bonus,
      deduction: deduction,
      createdAt: isCreating ? DateTime.now() : null,
      paidAt: DateTime.now(),
      updatedAt: DateTime.now(),
      salaryStatus: salaryStatus,
    );
  }
}
