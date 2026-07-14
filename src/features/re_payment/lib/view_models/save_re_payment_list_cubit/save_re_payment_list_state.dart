part of 'save_re_payment_list_cubit.dart';

abstract class SaveRePaymentListState extends Equatable {
  const SaveRePaymentListState();
}

class SaveRePaymentListInitial extends SaveRePaymentListState {
  @override
  List<Object> get props => [];
}

class RePaymentSaving extends SaveRePaymentListState {
  @override
  List<Object?> get props => [];
}

class RePaymentSaved extends SaveRePaymentListState {
  final String? rePaymentId;

  const RePaymentSaved({this.rePaymentId});
  @override
  List<Object?> get props => [rePaymentId];
}

class RePaymentListSaving extends SaveRePaymentListState {
  @override
  List<Object?> get props => [];
}

class RePaymentListSaved extends SaveRePaymentListState {
  @override
  List<Object?> get props => [];
}

class RePaymentSavingFailed extends SaveRePaymentListState {
  final String message;

  const RePaymentSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class RePaymentSubmissionFailed extends SaveRePaymentListState {
  final String message;

  const RePaymentSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
