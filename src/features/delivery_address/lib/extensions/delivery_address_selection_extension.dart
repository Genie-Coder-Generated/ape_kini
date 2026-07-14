import 'package:delivery_address/domain/entities/delivery_address_entity.dart';
import 'package:delivery_address/view_models/delivery_address_selection_cubit/delivery_address_selection_cubit.dart';

extension DeliveryAddressSelectionExtension on DeliveryAddressSelectionCubit {
  DeliveryAddressEntity? get selectedDeliveryAddress {
    final state = this.state;
    return state is DeliveryAddressSelected
        ? state.deliveryAddressEntity
        : null;
  }
}
