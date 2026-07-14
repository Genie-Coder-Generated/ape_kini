part of 'customer_selection_cubit.dart';

abstract class CustomerSelectionState extends Equatable {
  const CustomerSelectionState();
}

class CustomerSelectInitial extends CustomerSelectionState {
  @override
  List<Object> get props => [];
}

class CustomerSelected extends CustomerSelectionState {
  final CustomerEntity customerEntity;

  const CustomerSelected(this.customerEntity);

  @override
  List<Object> get props => [customerEntity];
}

class CustomerUnSelect extends CustomerSelectionState {
  @override
  List<Object> get props => [];
}
