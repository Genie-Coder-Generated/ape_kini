import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:branch/branch.dart';
import 'package:branch/applications/data/models/branch_delete_data.dart';
import 'package:branch/applications/managers/branch_data_manager.dart';
import 'package:branch/applications/data/builders/i_builder/i_branch_data_builder.dart';
import 'package:branch/applications/managers/branch_form_manager.dart';
import 'package:branch/domain/entities/branch_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

part 'branch_delete_state.dart';

class BranchDeleteCubit extends Cubit<BranchDeleteState> {
  BranchDeleteCubit({
    required this.branchFormManager,
    required this.branchDataBuilder,
    required this.branchDataManager,
    required this.shopSelectionCubit,
  }) : super(const BranchDeleteState());

  final BranchFormManager branchFormManager;
  final BranchDataManager branchDataManager;
  final IBranchDataBuilder branchDataBuilder;

  final ShopSelectionCubit shopSelectionCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteBranchFromForm({
    required String branchId,
  }) async {
    await deleteBranch(
      branchId: branchId,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteBranchByEntity({
    required BranchEntity branchEntity,
  }) async {
    await deleteBranch(
      branchId: branchEntity.id,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteBranch({
    required String? branchId,
  }) async {
    final BranchDeleteData? deleteData = _buildBranchDeleteData(
      branchId: branchId,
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
        // 1. Erase Branch document data
        branchDataManager.deleteBranchInfo(
          branchDeleteData: deleteData,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('BranchDeleteCubit | deleteBranch | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  BranchDeleteData? _buildBranchDeleteData({
    required String? branchId,
  }) {
    final String? shopId = shopSelectionCubit.selectedShop?.id;

    return branchDataBuilder.buildDeleteData(
      branchId: branchId,
      shopId: shopId,
    );
  }
}
