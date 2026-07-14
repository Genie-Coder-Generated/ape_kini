import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:subscription_plan/subscription_plan.dart';
import 'package:subscription_plan/applications/managers/subscription_plan_data_manager.dart';
import 'package:subscription_plan/domain/entities/subscription_plan_entity.dart';
import 'package:subscription_plan/applications/data/models/subscription_plan_form_data.dart';

// SubscriptionPlan save list item state
part 'save_subscription_plan_list_state.dart';

// Start SubscriptionPlan Save List Item Cubit from here
class SaveSubscriptionPlanListCubit
    extends Cubit<SaveSubscriptionPlanListState> {
  SaveSubscriptionPlanListCubit({
    required this.subscriptionPlanDataManager,
  }) : super(SaveSubscriptionPlanListInitial());

  final SubscriptionPlanDataManager subscriptionPlanDataManager;

  Future<void> saveSubscriptionPlans(
      {required List<SubscriptionPlanEntity> subscriptionPlans}) async {
    emit(SubscriptionPlanListSaving());

    for (var subscriptionPlanEntity in subscriptionPlans) {
      emit(SubscriptionPlanSaving());

      final SubscriptionPlanFormData subscriptionPlanFormData =
          SubscriptionPlanFormData(
        subscriptionPlanEntity: subscriptionPlanEntity,
      );

      subscriptionPlanDataManager.saveSubscriptionPlanInfo(
          subscriptionPlanFormData: subscriptionPlanFormData);
    }

    emit(SubscriptionPlanListSaved());
  }
}
