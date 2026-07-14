part of 'subscription_plan_list_cubit.dart';

abstract class SubscriptionPlanListState extends Equatable {
  const SubscriptionPlanListState();
}

class SubscriptionPlanListInitial extends SubscriptionPlanListState {
  @override
  List<Object> get props => [];
}

class SubscriptionPlanListLoading extends SubscriptionPlanListState {
  @override
  List<Object?> get props => [];
}

class SubscriptionPlanListEmpty extends SubscriptionPlanListState {
  @override
  List<Object> get props => [];
}

class SubscriptionPlanListLoaded extends SubscriptionPlanListState {
  final List<SubscriptionPlanEntity> subscriptionPlanList;

  const SubscriptionPlanListLoaded({required this.subscriptionPlanList});

  @override
  List<Object> get props => [subscriptionPlanList];
}

class SubscriptionPlanListLoadingFailed extends SubscriptionPlanListState {
  final String message;

  const SubscriptionPlanListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
