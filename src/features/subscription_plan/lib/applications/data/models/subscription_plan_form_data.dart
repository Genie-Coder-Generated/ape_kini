import 'package:equatable/equatable.dart';
import 'package:subscription_plan/domain/entities/subscription_plan_entity.dart';

class SubscriptionPlanFormData extends Equatable {
  final SubscriptionPlanEntity subscriptionPlanEntity;

  const SubscriptionPlanFormData({
    required this.subscriptionPlanEntity,
  });

  @override
  List<Object?> get props => [
        subscriptionPlanEntity,
      ];
}
