part of 'save_customer_list_cubit.dart';

abstract class SaveCustomerListState extends Equatable {
  const SaveCustomerListState();
}

class SaveCustomerListInitial extends SaveCustomerListState {
  @override
  List<Object> get props => [];
}

class CustomerSaving extends SaveCustomerListState {
  @override
  List<Object?> get props => [];
}

class CustomerSaved extends SaveCustomerListState {
  final String? customerId;

  const CustomerSaved({this.customerId});
  @override
  List<Object?> get props => [customerId];
}

class CustomerListSaving extends SaveCustomerListState {
  @override
  List<Object?> get props => [];
}

class CustomerListSaved extends SaveCustomerListState {
  @override
  List<Object?> get props => [];
}

class CustomerSavingFailed extends SaveCustomerListState {
  final String message;

  const CustomerSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class CustomerSubmissionFailed extends SaveCustomerListState {
  final String message;

  const CustomerSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
