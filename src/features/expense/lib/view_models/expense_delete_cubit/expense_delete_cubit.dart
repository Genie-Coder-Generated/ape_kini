import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:expense/expense.dart';
import 'package:expense/applications/data/models/expense_delete_data.dart';
import 'package:expense/applications/managers/expense_data_manager.dart';
import 'package:expense/applications/data/builders/i_builder/i_expense_data_builder.dart';
import 'package:expense/applications/managers/expense_form_manager.dart';
import 'package:expense/domain/entities/expense_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

import 'package:expense/applications/managers/expense_image_state_manager.dart';

part 'expense_delete_state.dart';

class ExpenseDeleteCubit extends Cubit<ExpenseDeleteState> {
  ExpenseDeleteCubit({
    required this.expenseFormManager,
    required this.expenseDataBuilder,
    required this.expenseDataManager,
    required this.expenseImageStateManager,
    required this.shopSelectionCubit,
    required this.branchSelectionCubit,
  }) : super(const ExpenseDeleteState());

  final ExpenseFormManager expenseFormManager;
  final ExpenseDataManager expenseDataManager;
  final IExpenseDataBuilder expenseDataBuilder;

  final ExpenseImageStateManager expenseImageStateManager;

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  ImageFieldCubit get receiptUrlFieldCubit =>
      expenseFormManager.receiptUrlCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteExpenseFromForm({
    required String expenseId,
  }) async {
    await deleteExpense(
      expenseId: expenseId,
      receiptUrl: receiptUrlFieldCubit.state.imageUrl,
      receiptUrlCubit: receiptUrlFieldCubit,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteExpenseByEntity({
    required ExpenseEntity expenseEntity,
  }) async {
    await deleteExpense(
      expenseId: expenseEntity.id,
      receiptUrl: expenseEntity.receiptUrl,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteExpense({
    required String? expenseId,
    String? receiptUrl,
    ImageFieldCubit? receiptUrlCubit,
  }) async {
    final ExpenseDeleteData? deleteData = _buildExpenseDeleteData(
      expenseId: expenseId,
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
        // 1. Erase Expense document data
        expenseDataManager.deleteExpenseInfo(
          expenseDeleteData: deleteData,
        ),

        // 2. Clean up Expense Images

        expenseImageStateManager.deleteImage(
          imgUrl: receiptUrl,
          cubit: receiptUrlCubit,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('ExpenseDeleteCubit | deleteExpense | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  ExpenseDeleteData? _buildExpenseDeleteData({
    required String? expenseId,
  }) {
    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? branchId = branchSelectionCubit.selectedBranch?.id;

    return expenseDataBuilder.buildDeleteData(
      expenseId: expenseId,
      shopId: shopId,
      branchId: branchId,
    );
  }
}
