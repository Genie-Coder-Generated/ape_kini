import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:salary/salary.dart';
import 'package:salary/applications/managers/salary_data_manager.dart';
import 'package:salary/domain/entities/salary_entity.dart';
import 'package:salary/applications/data/models/salary_form_data.dart';

import 'package:shop/view_models/shop_selection_cubit/shop_selection_cubit.dart';

import 'package:staff/view_models/staff_selection_cubit/staff_selection_cubit.dart';

// Salary save list item state
part 'save_salary_list_state.dart';

// Start Salary Save List Item Cubit from here
class SaveSalaryListCubit extends Cubit<SaveSalaryListState> {
  SaveSalaryListCubit({
    required this.salaryDataManager,
    required this.shopSelectionCubit,
    required this.staffSelectionCubit,
  }) : super(SaveSalaryListInitial());

  final ShopSelectionCubit shopSelectionCubit;

  final StaffSelectionCubit staffSelectionCubit;

  final SalaryDataManager salaryDataManager;

  Future<void> saveSalaries({required List<SalaryEntity> salaries}) async {
    emit(SalaryListSaving());

    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? staffId = staffSelectionCubit.selectedStaff?.id;

    if (shopId == null ||
        shopId.isEmpty ||
        staffId == null ||
        staffId.isEmpty) {
      emit(SalarySubmissionFailed(message: 'Selection Data not Found'));
      return;
    }

    for (var salaryEntity in salaries) {
      emit(SalarySaving());

      final SalaryFormData salaryFormData = SalaryFormData(
        salaryEntity: salaryEntity,
        shopId: shopId,
        staffId: staffId,
      );

      salaryDataManager.saveSalaryInfo(salaryFormData: salaryFormData);
    }

    emit(SalaryListSaved());
  }
}
