import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sell_transaction/sell_transaction.dart';
import 'package:sell_transaction/applications/data/models/sell_transaction_delete_data.dart';
import 'package:sell_transaction/applications/managers/sell_transaction_data_manager.dart';
import 'package:sell_transaction/applications/data/builders/i_builder/i_sell_transaction_data_builder.dart';
import 'package:sell_transaction/applications/managers/sell_transaction_form_manager.dart';
import 'package:sell_transaction/domain/entities/sell_transaction_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

part 'sell_transaction_delete_state.dart';

class SellTransactionDeleteCubit extends Cubit<SellTransactionDeleteState> {
  SellTransactionDeleteCubit({
    required this.sellTransactionFormManager,
    required this.sellTransactionDataBuilder,
    required this.sellTransactionDataManager,
    required this.shopSelectionCubit,
    required this.branchSelectionCubit,
  }) : super(const SellTransactionDeleteState());

  final SellTransactionFormManager sellTransactionFormManager;
  final SellTransactionDataManager sellTransactionDataManager;
  final ISellTransactionDataBuilder sellTransactionDataBuilder;

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteSellTransactionFromForm({
    required String sellTransactionId,
  }) async {
    await deleteSellTransaction(
      sellTransactionId: sellTransactionId,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteSellTransactionByEntity({
    required SellTransactionEntity sellTransactionEntity,
  }) async {
    await deleteSellTransaction(
      sellTransactionId: sellTransactionEntity.transactionId,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteSellTransaction({
    required String? sellTransactionId,
  }) async {
    final SellTransactionDeleteData? deleteData =
        _buildSellTransactionDeleteData(
      sellTransactionId: sellTransactionId,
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
        // 1. Erase SellTransaction document data
        sellTransactionDataManager.deleteSellTransactionInfo(
          sellTransactionDeleteData: deleteData,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint(
          'SellTransactionDeleteCubit | deleteSellTransaction | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  SellTransactionDeleteData? _buildSellTransactionDeleteData({
    required String? sellTransactionId,
  }) {
    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? branchId = branchSelectionCubit.selectedBranch?.id;

    return sellTransactionDataBuilder.buildDeleteData(
      sellTransactionId: sellTransactionId,
      shopId: shopId,
      branchId: branchId,
    );
  }
}
