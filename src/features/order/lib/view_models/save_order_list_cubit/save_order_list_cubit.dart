import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:order/order.dart';
import 'package:order/applications/managers/order_data_manager.dart';
import 'package:order/domain/entities/order_entity.dart';
import 'package:order/applications/data/models/order_form_data.dart';

import 'package:shop/view_models/shop_selection_cubit/shop_selection_cubit.dart';

import 'package:branch/view_models/branch_selection_cubit/branch_selection_cubit.dart';

// Order save list item state
part 'save_order_list_state.dart';

// Start Order Save List Item Cubit from here
class SaveOrderListCubit extends Cubit<SaveOrderListState> {
  SaveOrderListCubit({
    required this.orderDataManager,
    required this.shopSelectionCubit,
    required this.branchSelectionCubit,
  }) : super(SaveOrderListInitial());

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  final OrderDataManager orderDataManager;

  Future<void> saveOrders({required List<OrderEntity> orders}) async {
    emit(OrderListSaving());

    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? branchId = branchSelectionCubit.selectedBranch?.id;

    if (shopId == null ||
        shopId.isEmpty ||
        branchId == null ||
        branchId.isEmpty) {
      emit(OrderSubmissionFailed(message: 'Selection Data not Found'));
      return;
    }

    for (var orderEntity in orders) {
      emit(OrderSaving());

      final OrderFormData orderFormData = OrderFormData(
        orderEntity: orderEntity,
        shopId: shopId,
        branchId: branchId,
      );

      orderDataManager.saveOrderInfo(orderFormData: orderFormData);
    }

    emit(OrderListSaved());
  }
}
