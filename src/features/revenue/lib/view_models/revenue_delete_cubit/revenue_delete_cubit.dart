import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:revenue/revenue.dart';
import 'package:revenue/applications/data/models/revenue_delete_data.dart';
import 'package:revenue/applications/managers/revenue_data_manager.dart';
import 'package:revenue/applications/data/builders/i_builder/i_revenue_data_builder.dart';
import 'package:revenue/applications/managers/revenue_form_manager.dart';
import 'package:revenue/domain/entities/revenue_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

part 'revenue_delete_state.dart';

class RevenueDeleteCubit extends Cubit<RevenueDeleteState> {
  RevenueDeleteCubit({
    required this.revenueFormManager,
    required this.revenueDataBuilder,
    required this.revenueDataManager,
    required this.shopSelectionCubit,
    required this.branchSelectionCubit,
  }) : super(const RevenueDeleteState());

  final RevenueFormManager revenueFormManager;
  final RevenueDataManager revenueDataManager;
  final IRevenueDataBuilder revenueDataBuilder;

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteRevenueFromForm({
    required String revenueId,
  }) async {
    await deleteRevenue(
      revenueId: revenueId,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteRevenueByEntity({
    required RevenueEntity revenueEntity,
  }) async {
    await deleteRevenue(
      revenueId: revenueEntity.id,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteRevenue({
    required String? revenueId,
  }) async {
    final RevenueDeleteData? deleteData = _buildRevenueDeleteData(
      revenueId: revenueId,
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
        // 1. Erase Revenue document data
        revenueDataManager.deleteRevenueInfo(
          revenueDeleteData: deleteData,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('RevenueDeleteCubit | deleteRevenue | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  RevenueDeleteData? _buildRevenueDeleteData({
    required String? revenueId,
  }) {
    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? branchId = branchSelectionCubit.selectedBranch?.id;

    return revenueDataBuilder.buildDeleteData(
      revenueId: revenueId,
      shopId: shopId,
      branchId: branchId,
    );
  }
}
