part of 'save_subscription_plan_list_cubit.dart';

abstract class SaveSubscriptionPlanListState extends Equatable {
  const SaveSubscriptionPlanListState();
}

class SaveSubscriptionPlanListInitial extends SaveSubscriptionPlanListState {
  @override
  List<Object> get props => [];
}

class SubscriptionPlanSaving extends SaveSubscriptionPlanListState {
  @override
  List<Object?> get props => [];
}

class SubscriptionPlanSaved extends SaveSubscriptionPlanListState {
  final String? subscriptionPlanId;

  const SubscriptionPlanSaved({this.subscriptionPlanId});
  @override
  List<Object?> get props => [subscriptionPlanId];
}

class SubscriptionPlanListSaving extends SaveSubscriptionPlanListState {
  @override
  List<Object?> get props => [];
}

class SubscriptionPlanListSaved extends SaveSubscriptionPlanListState {
  @override
  List<Object?> get props => [];
}

class SubscriptionPlanSavingFailed extends SaveSubscriptionPlanListState {
  final String message;

  const SubscriptionPlanSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class SubscriptionPlanSubmissionFailed extends SaveSubscriptionPlanListState {
  final String message;

  const SubscriptionPlanSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
