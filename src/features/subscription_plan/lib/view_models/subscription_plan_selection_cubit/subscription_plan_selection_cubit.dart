import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:subscription_plan/domain/entities/subscription_plan_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:subscription_plan/constants/subscription_plan_router_path_const.dart';

// SubscriptionPlan selection state class
part 'subscription_plan_selection_state.dart';

// Start SubscriptionPlan Selection Cubit from here
class SubscriptionPlanSelectionCubit
    extends Cubit<SubscriptionPlanSelectionState> implements Disposable {
  SubscriptionPlanSelectionCubit() : super(SubscriptionPlanSelectInitial());

  void selectSubscriptionPlan(
      {required SubscriptionPlanEntity subscriptionPlanEntity}) {
    debugPrint(
        'SelectSubscriptionPlanCubit | selectSubscriptionPlan | ${subscriptionPlanEntity.toString()}');
    emit(SubscriptionPlanSelected(subscriptionPlanEntity));
  }

  void unSelectSubscriptionPlan() => emit(SubscriptionPlanUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
