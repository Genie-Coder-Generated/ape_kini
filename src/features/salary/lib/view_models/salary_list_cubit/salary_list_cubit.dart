import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:salary/domain/entities/salary_entity.dart';
import 'package:salary/applications/data/models/salary_list_query.dart';
import 'package:salary/salary.dart';

// ----- Salary List Cubit state ------
part 'salary_list_state.dart';

// Salary List Cubit
class SalaryListCubit extends Cubit<SalaryListState> {
  SalaryListCubit(
      {required this.shopSelectionCubit,
      required this.staffSelectionCubit,
      required this.getAllSalaries})
      : super(SalaryListInitial());

  final GetAllSalaries getAllSalaries;

  final ShopSelectionCubit shopSelectionCubit;

  final StaffSelectionCubit staffSelectionCubit;

  // One Time Load Salary List
  Future<void> loadAllSalaries() async {
    String? shopId = getShopId();
    String? staffId = getStaffId();
    debugPrint('SalaryCubit | loadAllSalaries | ');
    getAllSalaries.loadFutureData(
      params: SalaryListQuery(
        shopId: shopId,
        staffId: staffId,
      ),
      onLoading: () => emit(SalaryListLoading()),
      onEmpty: () => emit(SalaryListEmpty()),
      onSuccess: (salaryList) => emit(SalaryListLoaded(salaryList: salaryList)),
      onFailed: (message) => emit(SalaryListLoadingFailed(message: message)),
    );
  }

  // Uses Selection Cubit to get Selected ID

  String? getShopId() {
    if (shopSelectionCubit.state is ShopSelected) {
      return (shopSelectionCubit.state as ShopSelected).shopEntity.id;
    }
    return null;
  }

  String? getStaffId() {
    if (staffSelectionCubit.state is StaffSelected) {
      return (staffSelectionCubit.state as StaffSelected).staffEntity.id;
    }
    return null;
  }
}
