import 'package:salary/data/enums/salary_status.dart';

import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:salary/applications/data/builders/i_builder/i_salary_data_builder.dart';
import 'package:salary/applications/data/models/salary_form_data.dart';
import 'package:salary/applications/managers/salary_data_manager.dart';
import 'package:salary/applications/managers/salary_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:salary/salary.dart';

part 'edit_salary_state.dart';

class EditSalaryCubit extends Cubit<EditSalaryState> {
  EditSalaryCubit({
    required this.salaryFormManager,
    required this.salaryDataManager,
    required this.salaryDataBuilder,
    required this.shopSelectionCubit,
    required this.staffSelectionCubit,
  }) : super(const EditSalaryState());

  // ------- Field declarations -------
  final SalaryFormManager salaryFormManager;
  final SalaryDataManager salaryDataManager;
  final ISalaryDataBuilder salaryDataBuilder;

  final ShopSelectionCubit shopSelectionCubit;

  final StaffSelectionCubit staffSelectionCubit;

  TextFieldCubit get totalSalaryFieldCubit =>
      salaryFormManager.totalSalaryCubit;

  TextFieldCubit get salaryMonthFieldCubit =>
      salaryFormManager.salaryMonthCubit;

  TextFieldCubit get baseSalaryFieldCubit => salaryFormManager.baseSalaryCubit;

  TextFieldCubit get bonusFieldCubit => salaryFormManager.bonusCubit;

  TextFieldCubit get deductionFieldCubit => salaryFormManager.deductionCubit;

  EnumOptionCubit<SalaryStatus> get salaryStatusNameFieldCubit =>
      salaryFormManager.salaryStatusManager.nameCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    salaryFormManager.clear();
    emit(const EditSalaryState());
  }

  void initialize(SalaryEntity? salary) {
    final bool isUpdate = salary?.id != null;
    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? staffId = staffSelectionCubit.selectedStaff?.id;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        salaryId: salary?.id,
        shopId: shopId,
        staffId: staffId,
      ),
    );

    if (!isUpdate || salary == null) return;

    totalSalaryFieldCubit.onChanged(salary.totalSalary?.toFormattedString());

    salaryMonthFieldCubit.onChanged(salary.salaryMonth);

    baseSalaryFieldCubit.onChanged(salary.baseSalary?.toFormattedString());

    bonusFieldCubit.onChanged(salary.bonus?.toFormattedString());

    deductionFieldCubit.onChanged(salary.deduction?.toFormattedString());
  }

  // -------- Submit Salary Edit Form -------------
  void submitSalaryForm({String? salaryId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        salaryFormManager.validate(isCreating: salaryId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Salary Form validation failed')));
      return;
    }

    submit(salaryId: salaryId);
  }

  // ----- Save / Update the Salary Entity -------
  Future<void> submit({String? salaryId}) async {
    final SalaryFormData? salaryFormData =
        _buildSalaryFormData(salaryId: salaryId);

    if (salaryFormData == null) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Invalid Salary Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (salaryId == null) {
        salaryId = await salaryDataManager.saveSalaryInfo(
            salaryFormData: salaryFormData);
      } else {
        await salaryDataManager.updateSalaryInfo(
            salaryFormData: salaryFormData);
      }

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  SalaryFormData? _buildSalaryFormData({String? salaryId}) {
    final SalaryEntity? salaryEntity = salaryFormManager.getSalaryEntity(
      salaryId: salaryId ?? state.salaryId,
    );

    return salaryDataBuilder.buildFormData(
      salaryEntity: salaryEntity,
      shopId: state.shopId,
      staffId: state.staffId,
    );
  }
}
