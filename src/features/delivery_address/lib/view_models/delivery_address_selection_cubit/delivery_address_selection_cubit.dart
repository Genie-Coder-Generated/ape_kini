import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:delivery_address/domain/entities/delivery_address_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:delivery_address/constants/delivery_address_router_path_const.dart';

// DeliveryAddress selection state class
part 'delivery_address_selection_state.dart';

// Start DeliveryAddress Selection Cubit from here
class DeliveryAddressSelectionCubit extends Cubit<DeliveryAddressSelectionState>
    implements Disposable {
  DeliveryAddressSelectionCubit() : super(DeliveryAddressSelectInitial());

  void selectDeliveryAddress(
      {required DeliveryAddressEntity deliveryAddressEntity}) {
    debugPrint(
        'SelectDeliveryAddressCubit | selectDeliveryAddress | ${deliveryAddressEntity.toString()}');
    emit(DeliveryAddressSelected(deliveryAddressEntity));
  }

  void unSelectDeliveryAddress() => emit(DeliveryAddressUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
