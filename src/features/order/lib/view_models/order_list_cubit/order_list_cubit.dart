import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:order/domain/entities/order_entity.dart';
import 'package:order/applications/data/models/order_list_query.dart';
import 'package:order/order.dart';

// ----- Order List Cubit state ------
part 'order_list_state.dart';

// Order List Cubit
class OrderListCubit extends Cubit<OrderListState> {
  OrderListCubit(
      {required this.shopSelectionCubit,
      required this.branchSelectionCubit,
      required this.getStreamAllOrders})
      : super(OrderListInitial());

  final GetStreamAllOrders getStreamAllOrders;

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  // -------- Load Stream Order List --------
  void loadAllOrders() {
    String? shopId = getShopId();
    String? branchId = getBranchId();
    debugPrint('OrderCubit | loadAllOrders | ');
    getStreamAllOrders.loadStreamData(
      params: OrderListQuery(
        shopId: shopId,
        branchId: branchId,
      ),
      onLoading: () => emit(OrderListLoading()),
      onEmpty: () => emit(OrderListEmpty()),
      onSuccess: (orderList) => emit(OrderListLoaded(orderList: orderList)),
      onFailed: (message) => emit(OrderListLoadingFailed(message: message)),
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
}
