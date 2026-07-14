part of 're_payment_list_cubit.dart';

abstract class RePaymentListState extends Equatable {
  const RePaymentListState();
}

class RePaymentListInitial extends RePaymentListState {
  @override
  List<Object> get props => [];
}

class RePaymentListLoading extends RePaymentListState {
  @override
  List<Object?> get props => [];
}

class RePaymentListEmpty extends RePaymentListState {
  @override
  List<Object> get props => [];
}

class RePaymentListLoaded extends RePaymentListState {
  final List<RePaymentEntity> rePaymentList;

  const RePaymentListLoaded({required this.rePaymentList});

  @override
  List<Object> get props => [rePaymentList];
}

class RePaymentListLoadingFailed extends RePaymentListState {
  final String message;

  const RePaymentListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
