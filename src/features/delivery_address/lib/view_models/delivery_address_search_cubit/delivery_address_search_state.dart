part of 'delivery_address_search_cubit.dart';

abstract class DeliveryAddressSearchState extends Equatable {
  const DeliveryAddressSearchState();
}

class DeliveryAddressSearchInitial extends DeliveryAddressSearchState {
  @override
  List<Object> get props => [];
}

class DeliveryAddressSearchListLoaded extends DeliveryAddressSearchState {
  final List<DeliveryAddressEntity> deliveryAddressSearchList;

  const DeliveryAddressSearchListLoaded(
      {required this.deliveryAddressSearchList});

  @override
  List<Object> get props => [deliveryAddressSearchList];
}
