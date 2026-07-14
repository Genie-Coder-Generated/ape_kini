import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:order_item/order_item.dart';
import 'package:order_item/applications/data/models/order_item_delete_data.dart';
import 'package:order_item/applications/managers/order_item_data_manager.dart';
import 'package:order_item/applications/data/builders/i_builder/i_order_item_data_builder.dart';
import 'package:order_item/applications/managers/order_item_form_manager.dart';
import 'package:order_item/domain/entities/order_item_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

part 'order_item_delete_state.dart';

class OrderItemDeleteCubit extends Cubit<OrderItemDeleteState> {
  OrderItemDeleteCubit({
    required this.orderItemFormManager,
    required this.orderItemDataBuilder,
    required this.orderItemDataManager,
    required this.shopSelectionCubit,
    required this.branchSelectionCubit,
    required this.orderSelectionCubit,
  }) : super(const OrderItemDeleteState());

  final OrderItemFormManager orderItemFormManager;
  final OrderItemDataManager orderItemDataManager;
  final IOrderItemDataBuilder orderItemDataBuilder;

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  final OrderSelectionCubit orderSelectionCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteOrderItemFromForm({
    required String orderItemId,
  }) async {
    await deleteOrderItem(
      orderItemId: orderItemId,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteOrderItemByEntity({
    required OrderItemEntity orderItemEntity,
  }) async {
    await deleteOrderItem(
      orderItemId: orderItemEntity.id,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteOrderItem({
    required String? orderItemId,
  }) async {
    final OrderItemDeleteData? deleteData = _buildOrderItemDeleteData(
      orderItemId: orderItemId,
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
        // 1. Erase OrderItem document data
        orderItemDataManager.deleteOrderItemInfo(
          orderItemDeleteData: deleteData,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('OrderItemDeleteCubit | deleteOrderItem | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  OrderItemDeleteData? _buildOrderItemDeleteData({
    required String? orderItemId,
  }) {
    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? branchId = branchSelectionCubit.selectedBranch?.id;
    final String? orderId = orderSelectionCubit.selectedOrder?.id;

    return orderItemDataBuilder.buildDeleteData(
      orderItemId: orderItemId,
      shopId: shopId,
      branchId: branchId,
      orderId: orderId,
    );
  }
}
