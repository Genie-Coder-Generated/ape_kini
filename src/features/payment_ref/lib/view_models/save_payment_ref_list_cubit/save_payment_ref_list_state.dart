part of 'save_payment_ref_list_cubit.dart';

abstract class SavePaymentRefListState extends Equatable {
  const SavePaymentRefListState();
}

class SavePaymentRefListInitial extends SavePaymentRefListState {
  @override
  List<Object> get props => [];
}

class PaymentRefSaving extends SavePaymentRefListState {
  @override
  List<Object?> get props => [];
}

class PaymentRefSaved extends SavePaymentRefListState {
  final String? paymentRefId;

  const PaymentRefSaved({this.paymentRefId});
  @override
  List<Object?> get props => [paymentRefId];
}

class PaymentRefListSaving extends SavePaymentRefListState {
  @override
  List<Object?> get props => [];
}

class PaymentRefListSaved extends SavePaymentRefListState {
  @override
  List<Object?> get props => [];
}

class PaymentRefSavingFailed extends SavePaymentRefListState {
  final String message;

  const PaymentRefSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class PaymentRefSubmissionFailed extends SavePaymentRefListState {
  final String message;

  const PaymentRefSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
