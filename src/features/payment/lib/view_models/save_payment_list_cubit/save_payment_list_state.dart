part of 'save_payment_list_cubit.dart';

abstract class SavePaymentListState extends Equatable {
  const SavePaymentListState();
}

class SavePaymentListInitial extends SavePaymentListState {
  @override
  List<Object> get props => [];
}

class PaymentSaving extends SavePaymentListState {
  @override
  List<Object?> get props => [];
}

class PaymentSaved extends SavePaymentListState {
  final String? paymentId;

  const PaymentSaved({this.paymentId});
  @override
  List<Object?> get props => [paymentId];
}

class PaymentListSaving extends SavePaymentListState {
  @override
  List<Object?> get props => [];
}

class PaymentListSaved extends SavePaymentListState {
  @override
  List<Object?> get props => [];
}

class PaymentSavingFailed extends SavePaymentListState {
  final String message;

  const PaymentSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class PaymentSubmissionFailed extends SavePaymentListState {
  final String message;

  const PaymentSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
