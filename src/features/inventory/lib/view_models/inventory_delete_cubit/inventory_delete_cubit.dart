import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory/inventory.dart';
import 'package:inventory/applications/data/models/inventory_delete_data.dart';
import 'package:inventory/applications/managers/inventory_data_manager.dart';
import 'package:inventory/applications/data/builders/i_builder/i_inventory_data_builder.dart';
import 'package:inventory/applications/managers/inventory_form_manager.dart';
import 'package:inventory/domain/entities/inventory_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

part 'inventory_delete_state.dart';

class InventoryDeleteCubit extends Cubit<InventoryDeleteState> {
  InventoryDeleteCubit({
    required this.inventoryFormManager,
    required this.inventoryDataBuilder,
    required this.inventoryDataManager,
    required this.shopSelectionCubit,
    required this.branchSelectionCubit,
  }) : super(const InventoryDeleteState());

  final InventoryFormManager inventoryFormManager;
  final InventoryDataManager inventoryDataManager;
  final IInventoryDataBuilder inventoryDataBuilder;

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteInventoryFromForm({
    required String inventoryId,
  }) async {
    await deleteInventory(
      inventoryId: inventoryId,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteInventoryByEntity({
    required InventoryEntity inventoryEntity,
  }) async {
    await deleteInventory(
      inventoryId: inventoryEntity.batchId,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteInventory({
    required String? inventoryId,
  }) async {
    final InventoryDeleteData? deleteData = _buildInventoryDeleteData(
      inventoryId: inventoryId,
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
        // 1. Erase Inventory document data
        inventoryDataManager.deleteInventoryInfo(
          inventoryDeleteData: deleteData,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('InventoryDeleteCubit | deleteInventory | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  InventoryDeleteData? _buildInventoryDeleteData({
    required String? inventoryId,
  }) {
    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? branchId = branchSelectionCubit.selectedBranch?.id;

    return inventoryDataBuilder.buildDeleteData(
      inventoryId: inventoryId,
      shopId: shopId,
      branchId: branchId,
    );
  }
}
