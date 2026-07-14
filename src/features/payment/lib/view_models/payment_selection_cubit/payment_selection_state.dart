part of 'payment_selection_cubit.dart';

abstract class PaymentSelectionState extends Equatable {
  const PaymentSelectionState();
}

class PaymentSelectInitial extends PaymentSelectionState {
  @override
  List<Object> get props => [];
}

class PaymentSelected extends PaymentSelectionState {
  final PaymentEntity paymentEntity;

  const PaymentSelected(this.paymentEntity);

  @override
  List<Object> get props => [paymentEntity];
}

class PaymentUnSelect extends PaymentSelectionState {
  @override
  List<Object> get props => [];
}
