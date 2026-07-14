import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:subscription/domain/entities/subscription_entity.dart';
import 'package:subscription/view_models/subscription_selection_cubit/subscription_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class SubscriptionDetailsListItem extends StatelessWidget {
  const SubscriptionDetailsListItem({
    super.key,
    required this.subscription,
  });

  final SubscriptionEntity subscription;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context
          .read<SubscriptionSelectionCubit>()
          .selectSubscription(subscriptionEntity: subscription),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      subscription.planName ?? 'Plan Name',
                      style: AppTextStyles.titleSmall,
                    ),
                    Text(
                      subscription.endAt?.toTimeAgo ?? '',
                      style: AppTextStyles.subtitle,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
