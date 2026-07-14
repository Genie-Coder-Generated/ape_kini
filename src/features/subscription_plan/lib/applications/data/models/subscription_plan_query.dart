import 'package:equatable/equatable.dart';

class SubscriptionPlanQuery extends Equatable {
  final String? subscriptionPlanId;

  const SubscriptionPlanQuery({
    this.subscriptionPlanId,
  });

  @override
  List<Object?> get props => [
        subscriptionPlanId,
      ];
}
