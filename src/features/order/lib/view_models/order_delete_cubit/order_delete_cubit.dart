import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:order/order.dart';
import 'package:order/applications/data/models/order_delete_data.dart';
import 'package:order/applications/managers/order_data_manager.dart';
import 'package:order/applications/data/builders/i_builder/i_order_data_builder.dart';
import 'package:order/applications/managers/order_form_manager.dart';
import 'package:order/domain/entities/order_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

part 'order_delete_state.dart';

class OrderDeleteCubit extends Cubit<OrderDeleteState> {
  OrderDeleteCubit({
    required this.orderFormManager,
    required this.orderDataBuilder,
    required this.orderDataManager,
    required this.shopSelectionCubit,
    required this.branchSelectionCubit,
  }) : super(const OrderDeleteState());

  final OrderFormManager orderFormManager;
  final OrderDataManager orderDataManager;
  final IOrderDataBuilder orderDataBuilder;

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteOrderFromForm({
    required String orderId,
  }) async {
    await deleteOrder(
      orderId: orderId,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteOrderByEntity({
    required OrderEntity orderEntity,
  }) async {
    await deleteOrder(
      orderId: orderEntity.id,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteOrder({
    required String? orderId,
  }) async {
    final OrderDeleteData? deleteData = _buildOrderDeleteData(
      orderId: orderId,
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
        // 1. Erase Order document data
        orderDataManager.deleteOrderInfo(
          orderDeleteData: deleteData,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('OrderDeleteCubit | deleteOrder | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  OrderDeleteData? _buildOrderDeleteData({
    required String? orderId,
  }) {
    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? branchId = branchSelectionCubit.selectedBranch?.id;

    return orderDataBuilder.buildDeleteData(
      orderId: orderId,
      shopId: shopId,
      branchId: branchId,
    );
  }
}
