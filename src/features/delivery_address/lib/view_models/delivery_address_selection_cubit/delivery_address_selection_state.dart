part of 'delivery_address_selection_cubit.dart';

abstract class DeliveryAddressSelectionState extends Equatable {
  const DeliveryAddressSelectionState();
}

class DeliveryAddressSelectInitial extends DeliveryAddressSelectionState {
  @override
  List<Object> get props => [];
}

class DeliveryAddressSelected extends DeliveryAddressSelectionState {
  final DeliveryAddressEntity deliveryAddressEntity;

  const DeliveryAddressSelected(this.deliveryAddressEntity);

  @override
  List<Object> get props => [deliveryAddressEntity];
}

class DeliveryAddressUnSelect extends DeliveryAddressSelectionState {
  @override
  List<Object> get props => [];
}
