import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:delivery_item/domain/entities/delivery_item_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:delivery_item/constants/delivery_item_router_path_const.dart';

// DeliveryItem selection state class
part 'delivery_item_selection_state.dart';

// Start DeliveryItem Selection Cubit from here
class DeliveryItemSelectionCubit extends Cubit<DeliveryItemSelectionState>
    implements Disposable {
  DeliveryItemSelectionCubit() : super(DeliveryItemSelectInitial());

  void selectDeliveryItem({required DeliveryItemEntity deliveryItemEntity}) {
    debugPrint(
        'SelectDeliveryItemCubit | selectDeliveryItem | ${deliveryItemEntity.toString()}');
    emit(DeliveryItemSelected(deliveryItemEntity));
  }

  void unSelectDeliveryItem() => emit(DeliveryItemUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
