import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:subscription/view_models/edit_subscription_cubit/edit_subscription_cubit.dart';
import 'package:subscription/view_models/subscription_selection_cubit/subscription_selection_cubit.dart';
import 'package:subscription/domain/entities/subscription_entity.dart';
import 'package:subscription/views/widgets/subscription_edit_form.dart';

class SubscriptionEditScreen extends StatelessWidget {
  const SubscriptionEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SubscriptionSelectionCubit, SubscriptionSelectionState>(
      builder: (context, state) {
        final SubscriptionEntity? subscription =
            _getSelectedSubscription(state);

        return WidgetInitializer<SubscriptionEntity?>(
          args: subscription,
          onInit: (entity) =>
              context.read<EditSubscriptionCubit>().initialize(entity),
          // Subscription Edit Form to Add or Update Subscription Info
          child: SubscriptionEditForm(subscription: subscription),
        );
      },
    );
  }

  SubscriptionEntity? _getSelectedSubscription(
      SubscriptionSelectionState state) {
    return state is SubscriptionSelected ? state.subscriptionEntity : null;
  }
}
