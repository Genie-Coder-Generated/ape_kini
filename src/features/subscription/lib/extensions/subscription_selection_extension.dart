import 'package:subscription/domain/entities/subscription_entity.dart';
import 'package:subscription/view_models/subscription_selection_cubit/subscription_selection_cubit.dart';

extension SubscriptionSelectionExtension on SubscriptionSelectionCubit {
  SubscriptionEntity? get selectedSubscription {
    final state = this.state;
    return state is SubscriptionSelected ? state.subscriptionEntity : null;
  }
}
