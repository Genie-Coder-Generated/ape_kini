part of 'payment_list_cubit.dart';

abstract class PaymentListState extends Equatable {
  const PaymentListState();
}

class PaymentListInitial extends PaymentListState {
  @override
  List<Object> get props => [];
}

class PaymentListLoading extends PaymentListState {
  @override
  List<Object?> get props => [];
}

class PaymentListEmpty extends PaymentListState {
  @override
  List<Object> get props => [];
}

class PaymentListLoaded extends PaymentListState {
  final List<PaymentEntity> paymentList;

  const PaymentListLoaded({required this.paymentList});

  @override
  List<Object> get props => [paymentList];
}

class PaymentListLoadingFailed extends PaymentListState {
  final String message;

  const PaymentListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
