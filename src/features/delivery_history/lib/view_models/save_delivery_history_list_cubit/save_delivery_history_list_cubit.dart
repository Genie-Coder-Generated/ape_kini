import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:delivery_history/delivery_history.dart';
import 'package:delivery_history/applications/managers/delivery_history_data_manager.dart';
import 'package:delivery_history/domain/entities/delivery_history_entity.dart';
import 'package:delivery_history/applications/data/models/delivery_history_form_data.dart';

import 'package:rider/view_models/rider_selection_cubit/rider_selection_cubit.dart';

// DeliveryHistory save list item state
part 'save_delivery_history_list_state.dart';

// Start DeliveryHistory Save List Item Cubit from here
class SaveDeliveryHistoryListCubit extends Cubit<SaveDeliveryHistoryListState> {
  SaveDeliveryHistoryListCubit({
    required this.deliveryHistoryDataManager,
    required this.riderSelectionCubit,
  }) : super(SaveDeliveryHistoryListInitial());

  final RiderSelectionCubit riderSelectionCubit;

  final DeliveryHistoryDataManager deliveryHistoryDataManager;

  Future<void> saveDeliveryHistories(
      {required List<DeliveryHistoryEntity> deliveryHistories}) async {
    emit(DeliveryHistoryListSaving());

    final String? riderId = riderSelectionCubit.selectedRider?.id;

    if (riderId == null || riderId.isEmpty) {
      emit(
          DeliveryHistorySubmissionFailed(message: 'Selection Data not Found'));
      return;
    }

    for (var deliveryHistoryEntity in deliveryHistories) {
      emit(DeliveryHistorySaving());

      final DeliveryHistoryFormData deliveryHistoryFormData =
          DeliveryHistoryFormData(
        deliveryHistoryEntity: deliveryHistoryEntity,
        riderId: riderId,
      );

      deliveryHistoryDataManager.saveDeliveryHistoryInfo(
          deliveryHistoryFormData: deliveryHistoryFormData);
    }

    emit(DeliveryHistoryListSaved());
  }
}
