import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:order_item/domain/entities/order_item_entity.dart';
import 'package:order_item/applications/data/models/order_item_list_query.dart';
import 'package:order_item/order_item.dart';

// ----- OrderItem List Cubit state ------
part 'order_item_list_state.dart';

// OrderItem List Cubit
class OrderItemListCubit extends Cubit<OrderItemListState> {
  OrderItemListCubit(
      {required this.shopSelectionCubit,
      required this.branchSelectionCubit,
      required this.orderSelectionCubit,
      required this.getStreamAllOrderItems})
      : super(OrderItemListInitial());

  final GetStreamAllOrderItems getStreamAllOrderItems;

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  final OrderSelectionCubit orderSelectionCubit;

  // -------- Load Stream OrderItem List --------
  void loadAllOrderItems() {
    String? shopId = getShopId();
    String? branchId = getBranchId();
    String? orderId = getOrderId();
    debugPrint('OrderItemCubit | loadAllOrderItems | ');
    getStreamAllOrderItems.loadStreamData(
      params: OrderItemListQuery(
        shopId: shopId,
        branchId: branchId,
        orderId: orderId,
      ),
      onLoading: () => emit(OrderItemListLoading()),
      onEmpty: () => emit(OrderItemListEmpty()),
      onSuccess: (orderItemList) =>
          emit(OrderItemListLoaded(orderItemList: orderItemList)),
      onFailed: (message) => emit(OrderItemListLoadingFailed(message: message)),
    );
  }

  // Uses Selection Cubit to get Selected ID

  String? getShopId() {
    if (shopSelectionCubit.state is ShopSelected) {
      return (shopSelectionCubit.state as ShopSelected).shopEntity.id;
    }
    return null;
  }

  String? getBranchId() {
    if (branchSelectionCubit.state is BranchSelected) {
      return (branchSelectionCubit.state as BranchSelected).branchEntity.id;
    }
    return null;
  }

  String? getOrderId() {
    if (orderSelectionCubit.state is OrderSelected) {
      return (orderSelectionCubit.state as OrderSelected).orderEntity.id;
    }
    return null;
  }
}
