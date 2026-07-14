import 'package:subscription/applications/data/models/subscription_delete_data.dart';
import 'package:subscription/applications/data/models/subscription_form_data.dart';
import 'package:subscription/constants/subscription_txt_const.dart';
import 'package:subscription/domain/usecases/delete_subscription.dart';
import 'package:subscription/domain/usecases/save_subscription.dart';
import 'package:subscription/domain/usecases/update_subscription.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class SubscriptionDataManager {
  final SaveSubscription saveSubscription;
  final UpdateSubscription updateSubscription;
  final DeleteSubscription deleteSubscription;

  SubscriptionDataManager({
    required this.saveSubscription,
    required this.updateSubscription,
    required this.deleteSubscription,
  });

  Future<String?> saveSubscriptionInfo({
    required SubscriptionFormData subscriptionFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveSubscription(
      subscriptionFormData,
    );

    return eitherResponse.handleReport(
      successMsg: SubscriptionTxtConst.subscriptionSavedSuccessfully,
    );
  }

  Future<void> updateSubscriptionInfo({
    required SubscriptionFormData subscriptionFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateSubscription(
      subscriptionFormData,
    );

    eitherResponse.handleReport(
      successMsg: SubscriptionTxtConst.subscriptionUpdatedSuccessfully,
    );
  }

  Future<void> deleteSubscriptionInfo({
    required SubscriptionDeleteData subscriptionDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteSubscription(
      subscriptionDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: SubscriptionTxtConst.subscriptionDeletedSuccessfully,
    );
  }
}
