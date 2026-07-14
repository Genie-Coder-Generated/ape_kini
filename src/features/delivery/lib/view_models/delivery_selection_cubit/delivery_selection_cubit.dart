import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:delivery/domain/entities/delivery_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:delivery/constants/delivery_router_path_const.dart';

// Delivery selection state class
part 'delivery_selection_state.dart';

// Start Delivery Selection Cubit from here
class DeliverySelectionCubit extends Cubit<DeliverySelectionState>
    implements Disposable {
  DeliverySelectionCubit() : super(DeliverySelectInitial());

  void selectDelivery({required DeliveryEntity deliveryEntity}) {
    debugPrint(
        'SelectDeliveryCubit | selectDelivery | ${deliveryEntity.toString()}');
    emit(DeliverySelected(deliveryEntity));
  }

  void unSelectDelivery() => emit(DeliveryUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
