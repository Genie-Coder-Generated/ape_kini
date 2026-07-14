part of 'delivery_item_selection_cubit.dart';

abstract class DeliveryItemSelectionState extends Equatable {
  const DeliveryItemSelectionState();
}

class DeliveryItemSelectInitial extends DeliveryItemSelectionState {
  @override
  List<Object> get props => [];
}

class DeliveryItemSelected extends DeliveryItemSelectionState {
  final DeliveryItemEntity deliveryItemEntity;

  const DeliveryItemSelected(this.deliveryItemEntity);

  @override
  List<Object> get props => [deliveryItemEntity];
}

class DeliveryItemUnSelect extends DeliveryItemSelectionState {
  @override
  List<Object> get props => [];
}
