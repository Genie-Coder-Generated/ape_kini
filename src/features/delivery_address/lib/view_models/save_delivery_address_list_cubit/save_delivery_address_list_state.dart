part of 'save_delivery_address_list_cubit.dart';

abstract class SaveDeliveryAddressListState extends Equatable {
  const SaveDeliveryAddressListState();
}

class SaveDeliveryAddressListInitial extends SaveDeliveryAddressListState {
  @override
  List<Object> get props => [];
}

class DeliveryAddressSaving extends SaveDeliveryAddressListState {
  @override
  List<Object?> get props => [];
}

class DeliveryAddressSaved extends SaveDeliveryAddressListState {
  final String? deliveryAddressId;

  const DeliveryAddressSaved({this.deliveryAddressId});
  @override
  List<Object?> get props => [deliveryAddressId];
}

class DeliveryAddressListSaving extends SaveDeliveryAddressListState {
  @override
  List<Object?> get props => [];
}

class DeliveryAddressListSaved extends SaveDeliveryAddressListState {
  @override
  List<Object?> get props => [];
}

class DeliveryAddressSavingFailed extends SaveDeliveryAddressListState {
  final String message;

  const DeliveryAddressSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class DeliveryAddressSubmissionFailed extends SaveDeliveryAddressListState {
  final String message;

  const DeliveryAddressSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
