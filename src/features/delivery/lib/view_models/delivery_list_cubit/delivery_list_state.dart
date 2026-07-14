part of 'delivery_list_cubit.dart';

abstract class DeliveryListState extends Equatable {
  const DeliveryListState();
}

class DeliveryListInitial extends DeliveryListState {
  @override
  List<Object> get props => [];
}

class DeliveryListLoading extends DeliveryListState {
  @override
  List<Object?> get props => [];
}

class DeliveryListEmpty extends DeliveryListState {
  @override
  List<Object> get props => [];
}

class DeliveryListLoaded extends DeliveryListState {
  final List<DeliveryEntity> deliveryList;

  const DeliveryListLoaded({required this.deliveryList});

  @override
  List<Object> get props => [deliveryList];
}

class DeliveryListLoadingFailed extends DeliveryListState {
  final String message;

  const DeliveryListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
