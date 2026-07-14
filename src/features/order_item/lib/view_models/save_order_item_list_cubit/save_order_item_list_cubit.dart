import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:order_item/order_item.dart';
import 'package:order_item/applications/managers/order_item_data_manager.dart';
import 'package:order_item/domain/entities/order_item_entity.dart';
import 'package:order_item/applications/data/models/order_item_form_data.dart';

import 'package:shop/view_models/shop_selection_cubit/shop_selection_cubit.dart';

import 'package:branch/view_models/branch_selection_cubit/branch_selection_cubit.dart';

import 'package:order/view_models/order_selection_cubit/order_selection_cubit.dart';

// OrderItem save list item state
part 'save_order_item_list_state.dart';

// Start OrderItem Save List Item Cubit from here
class SaveOrderItemListCubit extends Cubit<SaveOrderItemListState> {
  SaveOrderItemListCubit({
    required this.orderItemDataManager,
    required this.shopSelectionCubit,
    required this.branchSelectionCubit,
    required this.orderSelectionCubit,
  }) : super(SaveOrderItemListInitial());

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  final OrderSelectionCubit orderSelectionCubit;

  final OrderItemDataManager orderItemDataManager;

  Future<void> saveOrderItems(
      {required List<OrderItemEntity> orderItems}) async {
    emit(OrderItemListSaving());

    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? branchId = branchSelectionCubit.selectedBranch?.id;
    final String? orderId = orderSelectionCubit.selectedOrder?.id;

    if (shopId == null ||
        shopId.isEmpty ||
        branchId == null ||
        branchId.isEmpty ||
        orderId == null ||
        orderId.isEmpty) {
      emit(OrderItemSubmissionFailed(message: 'Selection Data not Found'));
      return;
    }

    for (var orderItemEntity in orderItems) {
      emit(OrderItemSaving());

      final OrderItemFormData orderItemFormData = OrderItemFormData(
        orderItemEntity: orderItemEntity,
        shopId: shopId,
        branchId: branchId,
        orderId: orderId,
      );

      orderItemDataManager.saveOrderItemInfo(
          orderItemFormData: orderItemFormData);
    }

    emit(OrderItemListSaved());
  }
}
