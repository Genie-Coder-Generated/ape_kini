part of 'save_subscription_list_cubit.dart';

abstract class SaveSubscriptionListState extends Equatable {
  const SaveSubscriptionListState();
}

class SaveSubscriptionListInitial extends SaveSubscriptionListState {
  @override
  List<Object> get props => [];
}

class SubscriptionSaving extends SaveSubscriptionListState {
  @override
  List<Object?> get props => [];
}

class SubscriptionSaved extends SaveSubscriptionListState {
  final String? subscriptionId;

  const SubscriptionSaved({this.subscriptionId});
  @override
  List<Object?> get props => [subscriptionId];
}

class SubscriptionListSaving extends SaveSubscriptionListState {
  @override
  List<Object?> get props => [];
}

class SubscriptionListSaved extends SaveSubscriptionListState {
  @override
  List<Object?> get props => [];
}

class SubscriptionSavingFailed extends SaveSubscriptionListState {
  final String message;

  const SubscriptionSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class SubscriptionSubmissionFailed extends SaveSubscriptionListState {
  final String message;

  const SubscriptionSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
