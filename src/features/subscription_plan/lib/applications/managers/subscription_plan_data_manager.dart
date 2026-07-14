import 'package:subscription_plan/applications/data/models/subscription_plan_delete_data.dart';
import 'package:subscription_plan/applications/data/models/subscription_plan_form_data.dart';
import 'package:subscription_plan/constants/subscription_plan_txt_const.dart';
import 'package:subscription_plan/domain/usecases/delete_subscription_plan.dart';
import 'package:subscription_plan/domain/usecases/save_subscription_plan.dart';
import 'package:subscription_plan/domain/usecases/update_subscription_plan.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class SubscriptionPlanDataManager {
  final SaveSubscriptionPlan saveSubscriptionPlan;
  final UpdateSubscriptionPlan updateSubscriptionPlan;
  final DeleteSubscriptionPlan deleteSubscriptionPlan;

  SubscriptionPlanDataManager({
    required this.saveSubscriptionPlan,
    required this.updateSubscriptionPlan,
    required this.deleteSubscriptionPlan,
  });

  Future<String?> saveSubscriptionPlanInfo({
    required SubscriptionPlanFormData subscriptionPlanFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveSubscriptionPlan(
      subscriptionPlanFormData,
    );

    return eitherResponse.handleReport(
      successMsg: SubscriptionPlanTxtConst.subscriptionPlanSavedSuccessfully,
    );
  }

  Future<void> updateSubscriptionPlanInfo({
    required SubscriptionPlanFormData subscriptionPlanFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateSubscriptionPlan(
      subscriptionPlanFormData,
    );

    eitherResponse.handleReport(
      successMsg: SubscriptionPlanTxtConst.subscriptionPlanUpdatedSuccessfully,
    );
  }

  Future<void> deleteSubscriptionPlanInfo({
    required SubscriptionPlanDeleteData subscriptionPlanDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteSubscriptionPlan(
      subscriptionPlanDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: SubscriptionPlanTxtConst.subscriptionPlanDeletedSuccessfully,
    );
  }
}
