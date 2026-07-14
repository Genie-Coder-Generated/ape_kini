part of 'payment_ref_selection_cubit.dart';

abstract class PaymentRefSelectionState extends Equatable {
  const PaymentRefSelectionState();
}

class PaymentRefSelectInitial extends PaymentRefSelectionState {
  @override
  List<Object> get props => [];
}

class PaymentRefSelected extends PaymentRefSelectionState {
  final PaymentRefEntity paymentRefEntity;

  const PaymentRefSelected(this.paymentRefEntity);

  @override
  List<Object> get props => [paymentRefEntity];
}

class PaymentRefUnSelect extends PaymentRefSelectionState {
  @override
  List<Object> get props => [];
}
