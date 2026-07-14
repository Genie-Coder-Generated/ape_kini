part of 'subscription_selection_cubit.dart';

abstract class SubscriptionSelectionState extends Equatable {
  const SubscriptionSelectionState();
}

class SubscriptionSelectInitial extends SubscriptionSelectionState {
  @override
  List<Object> get props => [];
}

class SubscriptionSelected extends SubscriptionSelectionState {
  final SubscriptionEntity subscriptionEntity;

  const SubscriptionSelected(this.subscriptionEntity);

  @override
  List<Object> get props => [subscriptionEntity];
}

class SubscriptionUnSelect extends SubscriptionSelectionState {
  @override
  List<Object> get props => [];
}
