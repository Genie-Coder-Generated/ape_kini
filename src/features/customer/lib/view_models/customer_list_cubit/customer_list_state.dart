part of 'customer_list_cubit.dart';

abstract class CustomerListState extends Equatable {
  const CustomerListState();
}

class CustomerListInitial extends CustomerListState {
  @override
  List<Object> get props => [];
}

class CustomerListLoading extends CustomerListState {
  @override
  List<Object?> get props => [];
}

class CustomerListEmpty extends CustomerListState {
  @override
  List<Object> get props => [];
}

class CustomerListLoaded extends CustomerListState {
  final List<CustomerEntity> customerList;

  const CustomerListLoaded({required this.customerList});

  @override
  List<Object> get props => [customerList];
}

class CustomerListLoadingFailed extends CustomerListState {
  final String message;

  const CustomerListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
