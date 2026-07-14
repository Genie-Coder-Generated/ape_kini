part of 'payment_ref_list_cubit.dart';

abstract class PaymentRefListState extends Equatable {
  const PaymentRefListState();
}

class PaymentRefListInitial extends PaymentRefListState {
  @override
  List<Object> get props => [];
}

class PaymentRefListLoading extends PaymentRefListState {
  @override
  List<Object?> get props => [];
}

class PaymentRefListEmpty extends PaymentRefListState {
  @override
  List<Object> get props => [];
}

class PaymentRefListLoaded extends PaymentRefListState {
  final List<PaymentRefEntity> paymentRefList;

  const PaymentRefListLoaded({required this.paymentRefList});

  @override
  List<Object> get props => [paymentRefList];
}

class PaymentRefListLoadingFailed extends PaymentRefListState {
  final String message;

  const PaymentRefListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
