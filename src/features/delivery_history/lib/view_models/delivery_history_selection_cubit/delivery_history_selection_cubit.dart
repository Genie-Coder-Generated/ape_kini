import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:delivery_history/domain/entities/delivery_history_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:delivery_history/constants/delivery_history_router_path_const.dart';

// DeliveryHistory selection state class
part 'delivery_history_selection_state.dart';

// Start DeliveryHistory Selection Cubit from here
class DeliveryHistorySelectionCubit extends Cubit<DeliveryHistorySelectionState>
    implements Disposable {
  DeliveryHistorySelectionCubit() : super(DeliveryHistorySelectInitial());

  void selectDeliveryHistory(
      {required DeliveryHistoryEntity deliveryHistoryEntity}) {
    debugPrint(
        'SelectDeliveryHistoryCubit | selectDeliveryHistory | ${deliveryHistoryEntity.toString()}');
    emit(DeliveryHistorySelected(deliveryHistoryEntity));
  }

  void unSelectDeliveryHistory() => emit(DeliveryHistoryUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
