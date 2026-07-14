import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:delivery/domain/entities/delivery_entity.dart';
import 'package:delivery/applications/data/models/delivery_list_query.dart';
import 'package:delivery/delivery.dart';

// ----- Delivery List Cubit state ------
part 'delivery_list_state.dart';

// Delivery List Cubit
class DeliveryListCubit extends Cubit<DeliveryListState> {
  DeliveryListCubit(
      {required this.shopSelectionCubit,
      required this.branchSelectionCubit,
      required this.getStreamAllDeliveries})
      : super(DeliveryListInitial());

  final GetStreamAllDeliveries getStreamAllDeliveries;

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  // -------- Load Stream Delivery List --------
  void loadAllDeliveries() {
    String? shopId = getShopId();
    String? branchId = getBranchId();
    debugPrint('DeliveryCubit | loadAllDeliveries | ');
    getStreamAllDeliveries.loadStreamData(
      params: DeliveryListQuery(
        shopId: shopId,
        branchId: branchId,
      ),
      onLoading: () => emit(DeliveryListLoading()),
      onEmpty: () => emit(DeliveryListEmpty()),
      onSuccess: (deliveryList) =>
          emit(DeliveryListLoaded(deliveryList: deliveryList)),
      onFailed: (message) => emit(DeliveryListLoadingFailed(message: message)),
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
