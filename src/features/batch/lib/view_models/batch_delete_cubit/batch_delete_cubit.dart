import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:batch/batch.dart';
import 'package:batch/applications/data/models/batch_delete_data.dart';
import 'package:batch/applications/managers/batch_data_manager.dart';
import 'package:batch/applications/data/builders/i_builder/i_batch_data_builder.dart';
import 'package:batch/applications/managers/batch_form_manager.dart';
import 'package:batch/domain/entities/batch_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

part 'batch_delete_state.dart';

class BatchDeleteCubit extends Cubit<BatchDeleteState> {
  BatchDeleteCubit({
    required this.batchFormManager,
    required this.batchDataBuilder,
    required this.batchDataManager,
    required this.shopSelectionCubit,
    required this.productSelectionCubit,
  }) : super(const BatchDeleteState());

  final BatchFormManager batchFormManager;
  final BatchDataManager batchDataManager;
  final IBatchDataBuilder batchDataBuilder;

  final ShopSelectionCubit shopSelectionCubit;

  final ProductSelectionCubit productSelectionCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteBatchFromForm({
    required String batchId,
  }) async {
    await deleteBatch(
      batchId: batchId,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteBatchByEntity({
    required BatchEntity batchEntity,
  }) async {
    await deleteBatch(
      batchId: batchEntity.batchId,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteBatch({
    required String? batchId,
  }) async {
    final BatchDeleteData? deleteData = _buildBatchDeleteData(
      batchId: batchId,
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
        // 1. Erase Batch document data
        batchDataManager.deleteBatchInfo(
          batchDeleteData: deleteData,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('BatchDeleteCubit | deleteBatch | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  BatchDeleteData? _buildBatchDeleteData({
    required String? batchId,
  }) {
    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? productId = productSelectionCubit.selectedProduct?.id;

    return batchDataBuilder.buildDeleteData(
      batchId: batchId,
      shopId: shopId,
      productId: productId,
    );
  }
}
