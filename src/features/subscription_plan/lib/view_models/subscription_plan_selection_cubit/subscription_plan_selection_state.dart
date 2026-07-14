part of 'subscription_plan_selection_cubit.dart';

abstract class SubscriptionPlanSelectionState extends Equatable {
  const SubscriptionPlanSelectionState();
}

class SubscriptionPlanSelectInitial extends SubscriptionPlanSelectionState {
  @override
  List<Object> get props => [];
}

class SubscriptionPlanSelected extends SubscriptionPlanSelectionState {
  final SubscriptionPlanEntity subscriptionPlanEntity;

  const SubscriptionPlanSelected(this.subscriptionPlanEntity);

  @override
  List<Object> get props => [subscriptionPlanEntity];
}

class SubscriptionPlanUnSelect extends SubscriptionPlanSelectionState {
  @override
  List<Object> get props => [];
}
