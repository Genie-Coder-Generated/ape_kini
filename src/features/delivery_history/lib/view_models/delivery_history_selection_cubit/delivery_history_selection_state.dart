part of 'delivery_history_selection_cubit.dart';

abstract class DeliveryHistorySelectionState extends Equatable {
  const DeliveryHistorySelectionState();
}

class DeliveryHistorySelectInitial extends DeliveryHistorySelectionState {
  @override
  List<Object> get props => [];
}

class DeliveryHistorySelected extends DeliveryHistorySelectionState {
  final DeliveryHistoryEntity deliveryHistoryEntity;

  const DeliveryHistorySelected(this.deliveryHistoryEntity);

  @override
  List<Object> get props => [deliveryHistoryEntity];
}

class DeliveryHistoryUnSelect extends DeliveryHistorySelectionState {
  @override
  List<Object> get props => [];
}
