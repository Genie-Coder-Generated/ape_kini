import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cash/cash.dart';
import 'package:cash/applications/data/models/cash_delete_data.dart';
import 'package:cash/applications/managers/cash_data_manager.dart';
import 'package:cash/applications/data/builders/i_builder/i_cash_data_builder.dart';
import 'package:cash/applications/managers/cash_form_manager.dart';
import 'package:cash/domain/entities/cash_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

part 'cash_delete_state.dart';

class CashDeleteCubit extends Cubit<CashDeleteState> {
  CashDeleteCubit({
    required this.cashFormManager,
    required this.cashDataBuilder,
    required this.cashDataManager,
    required this.shopSelectionCubit,
    required this.branchSelectionCubit,
  }) : super(const CashDeleteState());

  final CashFormManager cashFormManager;
  final CashDataManager cashDataManager;
  final ICashDataBuilder cashDataBuilder;

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteCashFromForm({
    required String cashId,
  }) async {
    await deleteCash(
      cashId: cashId,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteCashByEntity({
    required CashEntity cashEntity,
  }) async {
    await deleteCash(
      cashId: cashEntity.id,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteCash({
    required String? cashId,
  }) async {
    final CashDeleteData? deleteData = _buildCashDeleteData(
      cashId: cashId,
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
        // 1. Erase Cash document data
        cashDataManager.deleteCashInfo(
          cashDeleteData: deleteData,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('CashDeleteCubit | deleteCash | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  CashDeleteData? _buildCashDeleteData({
    required String? cashId,
  }) {
    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? branchId = branchSelectionCubit.selectedBranch?.id;

    return cashDataBuilder.buildDeleteData(
      cashId: cashId,
      shopId: shopId,
      branchId: branchId,
    );
  }
}
