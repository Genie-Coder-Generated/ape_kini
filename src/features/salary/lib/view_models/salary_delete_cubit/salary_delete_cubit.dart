import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:salary/salary.dart';
import 'package:salary/applications/data/models/salary_delete_data.dart';
import 'package:salary/applications/managers/salary_data_manager.dart';
import 'package:salary/applications/data/builders/i_builder/i_salary_data_builder.dart';
import 'package:salary/applications/managers/salary_form_manager.dart';
import 'package:salary/domain/entities/salary_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

part 'salary_delete_state.dart';

class SalaryDeleteCubit extends Cubit<SalaryDeleteState> {
  SalaryDeleteCubit({
    required this.salaryFormManager,
    required this.salaryDataBuilder,
    required this.salaryDataManager,
    required this.shopSelectionCubit,
    required this.staffSelectionCubit,
  }) : super(const SalaryDeleteState());

  final SalaryFormManager salaryFormManager;
  final SalaryDataManager salaryDataManager;
  final ISalaryDataBuilder salaryDataBuilder;

  final ShopSelectionCubit shopSelectionCubit;

  final StaffSelectionCubit staffSelectionCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteSalaryFromForm({
    required String salaryId,
  }) async {
    await deleteSalary(
      salaryId: salaryId,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteSalaryByEntity({
    required SalaryEntity salaryEntity,
  }) async {
    await deleteSalary(
      salaryId: salaryEntity.id,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteSalary({
    required String? salaryId,
  }) async {
    final SalaryDeleteData? deleteData = _buildSalaryDeleteData(
      salaryId: salaryId,
    );

    if (deleteData == null) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Missing required data identifiers.')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      await Future.wait([
        // 1. Erase Salary document data
        salaryDataManager.deleteSalaryInfo(
          salaryDeleteData: deleteData,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('SalaryDeleteCubit | deleteSalary | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  SalaryDeleteData? _buildSalaryDeleteData({
    required String? salaryId,
  }) {
    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? staffId = staffSelectionCubit.selectedStaff?.id;

    return salaryDataBuilder.buildDeleteData(
      salaryId: salaryId,
      shopId: shopId,
      staffId: staffId,
    );
  }
}
