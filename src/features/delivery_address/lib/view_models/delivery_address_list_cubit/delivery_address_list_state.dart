part of 'delivery_address_list_cubit.dart';

abstract class DeliveryAddressListState extends Equatable {
  const DeliveryAddressListState();
}

class DeliveryAddressListInitial extends DeliveryAddressListState {
  @override
  List<Object> get props => [];
}

class DeliveryAddressListLoading extends DeliveryAddressListState {
  @override
  List<Object?> get props => [];
}

class DeliveryAddressListEmpty extends DeliveryAddressListState {
  @override
  List<Object> get props => [];
}

class DeliveryAddressListLoaded extends DeliveryAddressListState {
  final List<DeliveryAddressEntity> deliveryAddressList;

  const DeliveryAddressListLoaded({required this.deliveryAddressList});

  @override
  List<Object> get props => [deliveryAddressList];
}

class DeliveryAddressListLoadingFailed extends DeliveryAddressListState {
  final String message;

  const DeliveryAddressListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
