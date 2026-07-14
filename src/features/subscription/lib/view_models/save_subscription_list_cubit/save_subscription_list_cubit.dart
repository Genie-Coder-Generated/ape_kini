import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:subscription/subscription.dart';
import 'package:subscription/applications/managers/subscription_data_manager.dart';
import 'package:subscription/domain/entities/subscription_entity.dart';
import 'package:subscription/applications/data/models/subscription_form_data.dart';

import 'package:shop/view_models/shop_selection_cubit/shop_selection_cubit.dart';

// Subscription save list item state
part 'save_subscription_list_state.dart';

// Start Subscription Save List Item Cubit from here
class SaveSubscriptionListCubit extends Cubit<SaveSubscriptionListState> {
  SaveSubscriptionListCubit({
    required this.subscriptionDataManager,
    required this.shopSelectionCubit,
  }) : super(SaveSubscriptionListInitial());

  final ShopSelectionCubit shopSelectionCubit;

  final SubscriptionDataManager subscriptionDataManager;

  Future<void> saveSubscriptions(
      {required List<SubscriptionEntity> subscriptions}) async {
    emit(SubscriptionListSaving());

    final String? shopId = shopSelectionCubit.selectedShop?.id;

    if (shopId == null || shopId.isEmpty) {
      emit(SubscriptionSubmissionFailed(message: 'Selection Data not Found'));
      return;
    }

    for (var subscriptionEntity in subscriptions) {
      emit(SubscriptionSaving());

      final SubscriptionFormData subscriptionFormData = SubscriptionFormData(
        subscriptionEntity: subscriptionEntity,
        shopId: shopId,
      );

      subscriptionDataManager.saveSubscriptionInfo(
          subscriptionFormData: subscriptionFormData);
    }

    emit(SubscriptionListSaved());
  }
}
