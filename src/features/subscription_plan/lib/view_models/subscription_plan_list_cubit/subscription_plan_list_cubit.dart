import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:subscription_plan/domain/entities/subscription_plan_entity.dart';
import 'package:subscription_plan/applications/data/models/subscription_plan_list_query.dart';
import 'package:subscription_plan/subscription_plan.dart';

// ----- SubscriptionPlan List Cubit state ------
part 'subscription_plan_list_state.dart';

// SubscriptionPlan List Cubit
class SubscriptionPlanListCubit extends Cubit<SubscriptionPlanListState> {
  SubscriptionPlanListCubit({required this.getAllSubscriptionPlans})
      : super(SubscriptionPlanListInitial());

  final GetAllSubscriptionPlans getAllSubscriptionPlans;

  // One Time Load SubscriptionPlan List
  Future<void> loadAllSubscriptionPlans() async {
    debugPrint('SubscriptionPlanCubit | loadAllSubscriptionPlans | ');
    getAllSubscriptionPlans.loadFutureData(
      params: SubscriptionPlanListQuery(),
      onLoading: () => emit(SubscriptionPlanListLoading()),
      onEmpty: () => emit(SubscriptionPlanListEmpty()),
      onSuccess: (subscriptionPlanList) => emit(SubscriptionPlanListLoaded(
          subscriptionPlanList: subscriptionPlanList)),
      onFailed: (message) =>
          emit(SubscriptionPlanListLoadingFailed(message: message)),
    );
  }
}
