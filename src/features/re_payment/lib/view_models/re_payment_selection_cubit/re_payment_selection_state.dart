part of 're_payment_selection_cubit.dart';

abstract class RePaymentSelectionState extends Equatable {
  const RePaymentSelectionState();
}

class RePaymentSelectInitial extends RePaymentSelectionState {
  @override
  List<Object> get props => [];
}

class RePaymentSelected extends RePaymentSelectionState {
  final RePaymentEntity rePaymentEntity;

  const RePaymentSelected(this.rePaymentEntity);

  @override
  List<Object> get props => [rePaymentEntity];
}

class RePaymentUnSelect extends RePaymentSelectionState {
  @override
  List<Object> get props => [];
}
