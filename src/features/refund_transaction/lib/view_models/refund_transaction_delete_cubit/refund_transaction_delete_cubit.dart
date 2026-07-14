import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:refund_transaction/refund_transaction.dart';
import 'package:refund_transaction/applications/data/models/refund_transaction_delete_data.dart';
import 'package:refund_transaction/applications/managers/refund_transaction_data_manager.dart';
import 'package:refund_transaction/applications/data/builders/i_builder/i_refund_transaction_data_builder.dart';
import 'package:refund_transaction/applications/managers/refund_transaction_form_manager.dart';
import 'package:refund_transaction/domain/entities/refund_transaction_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

part 'refund_transaction_delete_state.dart';

class RefundTransactionDeleteCubit extends Cubit<RefundTransactionDeleteState> {
  RefundTransactionDeleteCubit({
    required this.refundTransactionFormManager,
    required this.refundTransactionDataBuilder,
    required this.refundTransactionDataManager,
    required this.shopSelectionCubit,
    required this.branchSelectionCubit,
  }) : super(const RefundTransactionDeleteState());

  final RefundTransactionFormManager refundTransactionFormManager;
  final RefundTransactionDataManager refundTransactionDataManager;
  final IRefundTransactionDataBuilder refundTransactionDataBuilder;

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteRefundTransactionFromForm({
    required String refundTransactionId,
  }) async {
    await deleteRefundTransaction(
      refundTransactionId: refundTransactionId,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteRefundTransactionByEntity({
    required RefundTransactionEntity refundTransactionEntity,
  }) async {
    await deleteRefundTransaction(
      refundTransactionId: refundTransactionEntity.refundId,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteRefundTransaction({
    required String? refundTransactionId,
  }) async {
    final RefundTransactionDeleteData? deleteData =
        _buildRefundTransactionDeleteData(
      refundTransactionId: refundTransactionId,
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
        // 1. Erase RefundTransaction document data
        refundTransactionDataManager.deleteRefundTransactionInfo(
          refundTransactionDeleteData: deleteData,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint(
          'RefundTransactionDeleteCubit | deleteRefundTransaction | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  RefundTransactionDeleteData? _buildRefundTransactionDeleteData({
    required String? refundTransactionId,
  }) {
    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? branchId = branchSelectionCubit.selectedBranch?.id;

    return refundTransactionDataBuilder.buildDeleteData(
      refundTransactionId: refundTransactionId,
      shopId: shopId,
      branchId: branchId,
    );
  }
}
