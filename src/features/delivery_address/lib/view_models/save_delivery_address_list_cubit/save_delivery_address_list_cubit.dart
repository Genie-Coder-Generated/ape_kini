import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:delivery_address/delivery_address.dart';
import 'package:delivery_address/applications/managers/delivery_address_data_manager.dart';
import 'package:delivery_address/domain/entities/delivery_address_entity.dart';
import 'package:delivery_address/applications/data/models/delivery_address_form_data.dart';

// DeliveryAddress save list item state
part 'save_delivery_address_list_state.dart';

// Start DeliveryAddress Save List Item Cubit from here
class SaveDeliveryAddressListCubit extends Cubit<SaveDeliveryAddressListState> {
  SaveDeliveryAddressListCubit({
    required this.deliveryAddressDataManager,
  }) : super(SaveDeliveryAddressListInitial());

  final DeliveryAddressDataManager deliveryAddressDataManager;

  Future<void> saveDeliveryAddresss(
      {required List<DeliveryAddressEntity> deliveryAddresss}) async {
    emit(DeliveryAddressListSaving());

    for (var deliveryAddressEntity in deliveryAddresss) {
      emit(DeliveryAddressSaving());

      final DeliveryAddressFormData deliveryAddressFormData =
          DeliveryAddressFormData(
        deliveryAddressEntity: deliveryAddressEntity,
      );

      deliveryAddressDataManager.saveDeliveryAddressInfo(
          deliveryAddressFormData: deliveryAddressFormData);
    }

    emit(DeliveryAddressListSaved());
  }
}
