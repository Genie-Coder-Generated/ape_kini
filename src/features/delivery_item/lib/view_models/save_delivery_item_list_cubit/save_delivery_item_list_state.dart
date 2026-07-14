part of 'save_delivery_item_list_cubit.dart';

abstract class SaveDeliveryItemListState extends Equatable {
  const SaveDeliveryItemListState();
}

class SaveDeliveryItemListInitial extends SaveDeliveryItemListState {
  @override
  List<Object> get props => [];
}

class DeliveryItemSaving extends SaveDeliveryItemListState {
  @override
  List<Object?> get props => [];
}

class DeliveryItemSaved extends SaveDeliveryItemListState {
  final String? deliveryItemId;

  const DeliveryItemSaved({this.deliveryItemId});
  @override
  List<Object?> get props => [deliveryItemId];
}

class DeliveryItemListSaving extends SaveDeliveryItemListState {
  @override
  List<Object?> get props => [];
}

class DeliveryItemListSaved extends SaveDeliveryItemListState {
  @override
  List<Object?> get props => [];
}

class DeliveryItemSavingFailed extends SaveDeliveryItemListState {
  final String message;

  const DeliveryItemSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class DeliveryItemSubmissionFailed extends SaveDeliveryItemListState {
  final String message;

  const DeliveryItemSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
