part of 'delivery_selection_cubit.dart';

abstract class DeliverySelectionState extends Equatable {
  const DeliverySelectionState();
}

class DeliverySelectInitial extends DeliverySelectionState {
  @override
  List<Object> get props => [];
}

class DeliverySelected extends DeliverySelectionState {
  final DeliveryEntity deliveryEntity;

  const DeliverySelected(this.deliveryEntity);

  @override
  List<Object> get props => [deliveryEntity];
}

class DeliveryUnSelect extends DeliverySelectionState {
  @override
  List<Object> get props => [];
}
