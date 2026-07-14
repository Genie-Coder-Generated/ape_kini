import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory_adjustment/inventory_adjustment.dart';
import 'package:inventory_adjustment/applications/data/models/inventory_adjustment_delete_data.dart';
import 'package:inventory_adjustment/applications/managers/inventory_adjustment_data_manager.dart';
import 'package:inventory_adjustment/applications/data/builders/i_builder/i_inventory_adjustment_data_builder.dart';
import 'package:inventory_adjustment/applications/managers/inventory_adjustment_form_manager.dart';
import 'package:inventory_adjustment/domain/entities/inventory_adjustment_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

part 'inventory_adjustment_delete_state.dart';

class InventoryAdjustmentDeleteCubit
    extends Cubit<InventoryAdjustmentDeleteState> {
  InventoryAdjustmentDeleteCubit({
    required this.inventoryAdjustmentFormManager,
    required this.inventoryAdjustmentDataBuilder,
    required this.inventoryAdjustmentDataManager,
    required this.shopSelectionCubit,
  }) : super(const InventoryAdjustmentDeleteState());

  final InventoryAdjustmentFormManager inventoryAdjustmentFormManager;
  final InventoryAdjustmentDataManager inventoryAdjustmentDataManager;
  final IInventoryAdjustmentDataBuilder inventoryAdjustmentDataBuilder;

  final ShopSelectionCubit shopSelectionCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteInventoryAdjustmentFromForm({
    required String inventoryAdjustmentId,
  }) async {
    await deleteInventoryAdjustment(
      inventoryAdjustmentId: inventoryAdjustmentId,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteInventoryAdjustmentByEntity({
    required InventoryAdjustmentEntity inventoryAdjustmentEntity,
  }) async {
    await deleteInventoryAdjustment(
      inventoryAdjustmentId: inventoryAdjustmentEntity.id,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteInventoryAdjustment({
    required String? inventoryAdjustmentId,
  }) async {
    final InventoryAdjustmentDeleteData? deleteData =
        _buildInventoryAdjustmentDeleteData(
      inventoryAdjustmentId: inventoryAdjustmentId,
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
        // 1. Erase InventoryAdjustment document data
        inventoryAdjustmentDataManager.deleteInventoryAdjustmentInfo(
          inventoryAdjustmentDeleteData: deleteData,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint(
          'InventoryAdjustmentDeleteCubit | deleteInventoryAdjustment | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  InventoryAdjustmentDeleteData? _buildInventoryAdjustmentDeleteData({
    required String? inventoryAdjustmentId,
  }) {
    final String? shopId = shopSelectionCubit.selectedShop?.id;

    return inventoryAdjustmentDataBuilder.buildDeleteData(
      inventoryAdjustmentId: inventoryAdjustmentId,
      shopId: shopId,
    );
  }
}
