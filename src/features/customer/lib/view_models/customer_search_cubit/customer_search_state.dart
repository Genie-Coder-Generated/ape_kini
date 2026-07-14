part of 'customer_search_cubit.dart';

abstract class CustomerSearchState extends Equatable {
  const CustomerSearchState();
}

class CustomerSearchInitial extends CustomerSearchState {
  @override
  List<Object> get props => [];
}

class CustomerSearchListLoaded extends CustomerSearchState {
  final List<CustomerEntity> customerSearchList;

  const CustomerSearchListLoaded({required this.customerSearchList});

  @override
  List<Object> get props => [customerSearchList];
}
