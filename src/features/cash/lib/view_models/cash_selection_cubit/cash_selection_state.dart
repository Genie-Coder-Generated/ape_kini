part of 'cash_selection_cubit.dart';

abstract class CashSelectionState extends Equatable {
  const CashSelectionState();
}

class CashSelectInitial extends CashSelectionState {
  @override
  List<Object> get props => [];
}

class CashSelected extends CashSelectionState {
  final CashEntity cashEntity;

  const CashSelected(this.cashEntity);

  @override
  List<Object> get props => [cashEntity];
}

class CashUnSelect extends CashSelectionState {
  @override
  List<Object> get props => [];
}
