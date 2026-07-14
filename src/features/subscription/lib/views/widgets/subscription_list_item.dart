import 'package:data_parser/data_parser.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:subscription/domain/entities/subscription_entity.dart';
import 'package:subscription/view_models/subscription_selection_cubit/subscription_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class SubscriptionListItem extends StatelessWidget {
  const SubscriptionListItem({
    super.key,
    required this.subscription,
  });

  final SubscriptionEntity subscription;

  @override
  Widget build(BuildContext context) {
    // ToDo! Add Your Required List Item Design
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: ListTile(
          onTap: () => context
              .read<SubscriptionSelectionCubit>()
              .selectSubscription(subscriptionEntity: subscription),
          contentPadding: const EdgeInsets.all(16.0),
          title: Text(
            subscription.planName ?? 'Plan Name',
            style: AppTextStyles.titleSmall,
          ),
          subtitle: Text(
            subscription.endAt?.toTimeAgo ?? '',
            style: AppTextStyles.subtitle,
          ),
        ),
      ),
    );
  }
}
