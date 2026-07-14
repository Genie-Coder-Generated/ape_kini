part of 'subscription_list_cubit.dart';

abstract class SubscriptionListState extends Equatable {
  const SubscriptionListState();
}

class SubscriptionListInitial extends SubscriptionListState {
  @override
  List<Object> get props => [];
}

class SubscriptionListLoading extends SubscriptionListState {
  @override
  List<Object?> get props => [];
}

class SubscriptionListEmpty extends SubscriptionListState {
  @override
  List<Object> get props => [];
}

class SubscriptionListLoaded extends SubscriptionListState {
  final List<SubscriptionEntity> subscriptionList;

  const SubscriptionListLoaded({required this.subscriptionList});

  @override
  List<Object> get props => [subscriptionList];
}

class SubscriptionListLoadingFailed extends SubscriptionListState {
  final String message;

  const SubscriptionListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
