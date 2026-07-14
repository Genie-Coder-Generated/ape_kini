import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:delivery_item/delivery_item.dart';
import 'package:delivery_item/applications/managers/delivery_item_data_manager.dart';
import 'package:delivery_item/domain/entities/delivery_item_entity.dart';
import 'package:delivery_item/applications/data/models/delivery_item_form_data.dart';

import 'package:shop/view_models/shop_selection_cubit/shop_selection_cubit.dart';

import 'package:branch/view_models/branch_selection_cubit/branch_selection_cubit.dart';

import 'package:delivery/view_models/delivery_selection_cubit/delivery_selection_cubit.dart';

// DeliveryItem save list item state
part 'save_delivery_item_list_state.dart';

// Start DeliveryItem Save List Item Cubit from here
class SaveDeliveryItemListCubit extends Cubit<SaveDeliveryItemListState> {
  SaveDeliveryItemListCubit({
    required this.deliveryItemDataManager,
    required this.shopSelectionCubit,
    required this.branchSelectionCubit,
    required this.deliverySelectionCubit,
  }) : super(SaveDeliveryItemListInitial());

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  final DeliverySelectionCubit deliverySelectionCubit;

  final DeliveryItemDataManager deliveryItemDataManager;

  Future<void> saveDeliveryItems(
      {required List<DeliveryItemEntity> deliveryItems}) async {
    emit(DeliveryItemListSaving());

    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? branchId = branchSelectionCubit.selectedBranch?.id;
    final String? deliveryId = deliverySelectionCubit.selectedDelivery?.id;

    if (shopId == null ||
        shopId.isEmpty ||
        branchId == null ||
        branchId.isEmpty ||
        deliveryId == null ||
        deliveryId.isEmpty) {
      emit(DeliveryItemSubmissionFailed(message: 'Selection Data not Found'));
      return;
    }

    for (var deliveryItemEntity in deliveryItems) {
      emit(DeliveryItemSaving());

      final DeliveryItemFormData deliveryItemFormData = DeliveryItemFormData(
        deliveryItemEntity: deliveryItemEntity,
        shopId: shopId,
        branchId: branchId,
        deliveryId: deliveryId,
      );

      deliveryItemDataManager.saveDeliveryItemInfo(
          deliveryItemFormData: deliveryItemFormData);
    }

    emit(DeliveryItemListSaved());
  }
}
