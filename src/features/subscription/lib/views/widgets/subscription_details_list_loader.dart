import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:subscription/domain/entities/subscription_entity.dart';
import 'package:subscription/view_models/subscription_list_cubit/subscription_list_cubit.dart';
import 'package:subscription/views/widgets/subscription_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class SubscriptionDetailsListLoader extends StatelessWidget {
  const SubscriptionDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () =>
          context.read<SubscriptionListCubit>().loadAllSubscriptions(),
      child: BlocBuilder<SubscriptionListCubit, SubscriptionListState>(
          bloc: context.read<SubscriptionListCubit>()..loadAllSubscriptions(),
          buildWhen: (previous, current) => previous != current,
          builder: (context, state) {
            if (state is SubscriptionListLoaded) {
              final List<SubscriptionEntity> subscriptions =
                  state.subscriptionList;
              debugPrint(
                  'SubscriptionList | subscriptions length: ${subscriptions.length}');

              return SubscriptionDetailsListBuilder(
                  subscriptions: subscriptions);
            } else if (state is SubscriptionListLoading) {
              return const BuildLoading();
            } else if (state is SubscriptionListLoadingFailed) {
              return ErrorMsgBuilder(title: state.message);
            } else {
              return const StateMessageBuilder(
                  title: 'No Subscription Available.');
            }
          }),
    );
  }
}
