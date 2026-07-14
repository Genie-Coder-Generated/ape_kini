import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:salary/domain/entities/salary_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:salary/constants/salary_router_path_const.dart';

// Salary selection state class
part 'salary_selection_state.dart';

// Start Salary Selection Cubit from here
class SalarySelectionCubit extends Cubit<SalarySelectionState>
    implements Disposable {
  SalarySelectionCubit() : super(SalarySelectInitial());

  void selectSalary({required SalaryEntity salaryEntity}) {
    debugPrint('SelectSalaryCubit | selectSalary | ${salaryEntity.toString()}');
    emit(SalarySelected(salaryEntity));
  }

  void unSelectSalary() => emit(SalaryUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
