import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:batch_loss/batch_loss.dart';
import 'package:batch_loss/applications/data/models/batch_loss_delete_data.dart';
import 'package:batch_loss/applications/managers/batch_loss_data_manager.dart';
import 'package:batch_loss/applications/data/builders/i_builder/i_batch_loss_data_builder.dart';
import 'package:batch_loss/applications/managers/batch_loss_form_manager.dart';
import 'package:batch_loss/domain/entities/batch_loss_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

import 'package:batch_loss/applications/managers/batch_loss_image_state_manager.dart';

part 'batch_loss_delete_state.dart';

class BatchLossDeleteCubit extends Cubit<BatchLossDeleteState> {
  BatchLossDeleteCubit({
    required this.batchLossFormManager,
    required this.batchLossDataBuilder,
    required this.batchLossDataManager,
    required this.batchLossImageStateManager,
    required this.shopSelectionCubit,
    required this.branchSelectionCubit,
  }) : super(const BatchLossDeleteState());

  final BatchLossFormManager batchLossFormManager;
  final BatchLossDataManager batchLossDataManager;
  final IBatchLossDataBuilder batchLossDataBuilder;

  final BatchLossImageStateManager batchLossImageStateManager;

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  ImageFieldCubit get supplierImgUrlFieldCubit =>
      batchLossFormManager.supplierImgUrlCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteBatchLossFromForm({
    required String batchLossId,
  }) async {
    await deleteBatchLoss(
      batchLossId: batchLossId,
      supplierImgUrl: supplierImgUrlFieldCubit.state.imageUrl,
      supplierImgUrlCubit: supplierImgUrlFieldCubit,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteBatchLossByEntity({
    required BatchLossEntity batchLossEntity,
  }) async {
    await deleteBatchLoss(
      batchLossId: batchLossEntity.id,
      supplierImgUrl: batchLossEntity.supplierImgUrl,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteBatchLoss({
    required String? batchLossId,
    String? supplierImgUrl,
    ImageFieldCubit? supplierImgUrlCubit,
  }) async {
    final BatchLossDeleteData? deleteData = _buildBatchLossDeleteData(
      batchLossId: batchLossId,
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
        // 1. Erase BatchLoss document data
        batchLossDataManager.deleteBatchLossInfo(
          batchLossDeleteData: deleteData,
        ),

        // 2. Clean up BatchLoss Images

        batchLossImageStateManager.deleteImage(
          imgUrl: supplierImgUrl,
          cubit: supplierImgUrlCubit,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('BatchLossDeleteCubit | deleteBatchLoss | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  BatchLossDeleteData? _buildBatchLossDeleteData({
    required String? batchLossId,
  }) {
    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? branchId = branchSelectionCubit.selectedBranch?.id;

    return batchLossDataBuilder.buildDeleteData(
      batchLossId: batchLossId,
      shopId: shopId,
      branchId: branchId,
    );
  }
}
