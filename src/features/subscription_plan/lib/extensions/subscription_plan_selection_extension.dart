import 'package:subscription_plan/domain/entities/subscription_plan_entity.dart';
import 'package:subscription_plan/view_models/subscription_plan_selection_cubit/subscription_plan_selection_cubit.dart';

extension SubscriptionPlanSelectionExtension on SubscriptionPlanSelectionCubit {
  SubscriptionPlanEntity? get selectedSubscriptionPlan {
    final state = this.state;
    return state is SubscriptionPlanSelected
        ? state.subscriptionPlanEntity
        : null;
  }
}
