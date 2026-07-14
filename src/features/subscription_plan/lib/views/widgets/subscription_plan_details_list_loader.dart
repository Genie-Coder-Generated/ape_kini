import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:subscription_plan/domain/entities/subscription_plan_entity.dart';
import 'package:subscription_plan/view_models/subscription_plan_list_cubit/subscription_plan_list_cubit.dart';
import 'package:subscription_plan/views/widgets/subscription_plan_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class SubscriptionPlanDetailsListLoader extends StatelessWidget {
  const SubscriptionPlanDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () =>
          context.read<SubscriptionPlanListCubit>().loadAllSubscriptionPlans(),
      child: BlocBuilder<SubscriptionPlanListCubit, SubscriptionPlanListState>(
          bloc: context.read<SubscriptionPlanListCubit>()
            ..loadAllSubscriptionPlans(),
          buildWhen: (previous, current) => previous != current,
          builder: (context, state) {
            if (state is SubscriptionPlanListLoaded) {
              final List<SubscriptionPlanEntity> subscriptionPlans =
                  state.subscriptionPlanList;
              debugPrint(
                  'SubscriptionPlanList | subscriptionPlans length: ${subscriptionPlans.length}');

              return SubscriptionPlanDetailsListBuilder(
                  subscriptionPlans: subscriptionPlans);
            } else if (state is SubscriptionPlanListLoading) {
              return const BuildLoading();
            } else if (state is SubscriptionPlanListLoadingFailed) {
              return ErrorMsgBuilder(title: state.message);
            } else {
              return const StateMessageBuilder(
                  title: 'No SubscriptionPlan Available.');
            }
          }),
    );
  }
}
