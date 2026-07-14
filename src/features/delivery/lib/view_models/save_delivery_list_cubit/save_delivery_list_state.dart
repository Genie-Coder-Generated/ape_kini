part of 'save_delivery_list_cubit.dart';

abstract class SaveDeliveryListState extends Equatable {
  const SaveDeliveryListState();
}

class SaveDeliveryListInitial extends SaveDeliveryListState {
  @override
  List<Object> get props => [];
}

class DeliverySaving extends SaveDeliveryListState {
  @override
  List<Object?> get props => [];
}

class DeliverySaved extends SaveDeliveryListState {
  final String? deliveryId;

  const DeliverySaved({this.deliveryId});
  @override
  List<Object?> get props => [deliveryId];
}

class DeliveryListSaving extends SaveDeliveryListState {
  @override
  List<Object?> get props => [];
}

class DeliveryListSaved extends SaveDeliveryListState {
  @override
  List<Object?> get props => [];
}

class DeliverySavingFailed extends SaveDeliveryListState {
  final String message;

  const DeliverySavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class DeliverySubmissionFailed extends SaveDeliveryListState {
  final String message;

  const DeliverySubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
