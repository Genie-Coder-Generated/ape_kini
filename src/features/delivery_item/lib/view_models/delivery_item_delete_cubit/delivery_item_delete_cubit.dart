import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:delivery_item/delivery_item.dart';
import 'package:delivery_item/applications/data/models/delivery_item_delete_data.dart';
import 'package:delivery_item/applications/managers/delivery_item_data_manager.dart';
import 'package:delivery_item/applications/data/builders/i_builder/i_delivery_item_data_builder.dart';
import 'package:delivery_item/applications/managers/delivery_item_form_manager.dart';
import 'package:delivery_item/domain/entities/delivery_item_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

part 'delivery_item_delete_state.dart';

class DeliveryItemDeleteCubit extends Cubit<DeliveryItemDeleteState> {
  DeliveryItemDeleteCubit({
    required this.deliveryItemFormManager,
    required this.deliveryItemDataBuilder,
    required this.deliveryItemDataManager,
    required this.shopSelectionCubit,
    required this.branchSelectionCubit,
    required this.deliverySelectionCubit,
  }) : super(const DeliveryItemDeleteState());

  final DeliveryItemFormManager deliveryItemFormManager;
  final DeliveryItemDataManager deliveryItemDataManager;
  final IDeliveryItemDataBuilder deliveryItemDataBuilder;

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  final DeliverySelectionCubit deliverySelectionCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteDeliveryItemFromForm({
    required String deliveryItemId,
  }) async {
    await deleteDeliveryItem(
      deliveryItemId: deliveryItemId,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteDeliveryItemByEntity({
    required DeliveryItemEntity deliveryItemEntity,
  }) async {
    await deleteDeliveryItem(
      deliveryItemId: deliveryItemEntity.id,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteDeliveryItem({
    required String? deliveryItemId,
  }) async {
    final DeliveryItemDeleteData? deleteData = _buildDeliveryItemDeleteData(
      deliveryItemId: deliveryItemId,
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
        // 1. Erase DeliveryItem document data
        deliveryItemDataManager.deleteDeliveryItemInfo(
          deliveryItemDeleteData: deleteData,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('DeliveryItemDeleteCubit | deleteDeliveryItem | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  DeliveryItemDeleteData? _buildDeliveryItemDeleteData({
    required String? deliveryItemId,
  }) {
    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? branchId = branchSelectionCubit.selectedBranch?.id;
    final String? deliveryId = deliverySelectionCubit.selectedDelivery?.id;

    return deliveryItemDataBuilder.buildDeleteData(
      deliveryItemId: deliveryItemId,
      shopId: shopId,
      branchId: branchId,
      deliveryId: deliveryId,
    );
  }
}
