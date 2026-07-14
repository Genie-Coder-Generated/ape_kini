import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:delivery/delivery.dart';
import 'package:delivery/applications/managers/delivery_data_manager.dart';
import 'package:delivery/domain/entities/delivery_entity.dart';
import 'package:delivery/applications/data/models/delivery_form_data.dart';

import 'package:shop/view_models/shop_selection_cubit/shop_selection_cubit.dart';

import 'package:branch/view_models/branch_selection_cubit/branch_selection_cubit.dart';

// Delivery save list item state
part 'save_delivery_list_state.dart';

// Start Delivery Save List Item Cubit from here
class SaveDeliveryListCubit extends Cubit<SaveDeliveryListState> {
  SaveDeliveryListCubit({
    required this.deliveryDataManager,
    required this.shopSelectionCubit,
    required this.branchSelectionCubit,
  }) : super(SaveDeliveryListInitial());

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  final DeliveryDataManager deliveryDataManager;

  Future<void> saveDeliveries(
      {required List<DeliveryEntity> deliveries}) async {
    emit(DeliveryListSaving());

    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? branchId = branchSelectionCubit.selectedBranch?.id;

    if (shopId == null ||
        shopId.isEmpty ||
        branchId == null ||
        branchId.isEmpty) {
      emit(DeliverySubmissionFailed(message: 'Selection Data not Found'));
      return;
    }

    for (var deliveryEntity in deliveries) {
      emit(DeliverySaving());

      final DeliveryFormData deliveryFormData = DeliveryFormData(
        deliveryEntity: deliveryEntity,
        shopId: shopId,
        branchId: branchId,
      );

      deliveryDataManager.saveDeliveryInfo(deliveryFormData: deliveryFormData);
    }

    emit(DeliveryListSaved());
  }
}
