import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:delivery_item/domain/entities/delivery_item_entity.dart';
import 'package:delivery_item/applications/data/models/delivery_item_list_query.dart';
import 'package:delivery_item/delivery_item.dart';

// ----- DeliveryItem List Cubit state ------
part 'delivery_item_list_state.dart';

// DeliveryItem List Cubit
class DeliveryItemListCubit extends Cubit<DeliveryItemListState> {
  DeliveryItemListCubit(
      {required this.shopSelectionCubit,
      required this.branchSelectionCubit,
      required this.deliverySelectionCubit,
      required this.getStreamAllDeliveryItems})
      : super(DeliveryItemListInitial());

  final GetStreamAllDeliveryItems getStreamAllDeliveryItems;

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  final DeliverySelectionCubit deliverySelectionCubit;

  // -------- Load Stream DeliveryItem List --------
  void loadAllDeliveryItems() {
    String? shopId = getShopId();
    String? branchId = getBranchId();
    String? deliveryId = getDeliveryId();
    debugPrint('DeliveryItemCubit | loadAllDeliveryItems | ');
    getStreamAllDeliveryItems.loadStreamData(
      params: DeliveryItemListQuery(
        shopId: shopId,
        branchId: branchId,
        deliveryId: deliveryId,
      ),
      onLoading: () => emit(DeliveryItemListLoading()),
      onEmpty: () => emit(DeliveryItemListEmpty()),
      onSuccess: (deliveryItemList) =>
          emit(DeliveryItemListLoaded(deliveryItemList: deliveryItemList)),
      onFailed: (message) =>
          emit(DeliveryItemListLoadingFailed(message: message)),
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

  String? getDeliveryId() {
    if (deliverySelectionCubit.state is DeliverySelected) {
      return (deliverySelectionCubit.state as DeliverySelected)
          .deliveryEntity
          .id;
    }
    return null;
  }
}
