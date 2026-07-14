import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:subscription/domain/entities/subscription_entity.dart';
import 'package:subscription/applications/data/models/subscription_list_query.dart';
import 'package:subscription/subscription.dart';

// ----- Subscription List Cubit state ------
part 'subscription_list_state.dart';

// Subscription List Cubit
class SubscriptionListCubit extends Cubit<SubscriptionListState> {
  SubscriptionListCubit(
      {required this.shopSelectionCubit, required this.getAllSubscriptions})
      : super(SubscriptionListInitial());

  final GetAllSubscriptions getAllSubscriptions;

  final ShopSelectionCubit shopSelectionCubit;

  // One Time Load Subscription List
  Future<void> loadAllSubscriptions() async {
    String? shopId = getShopId();
    debugPrint('SubscriptionCubit | loadAllSubscriptions | ');
    getAllSubscriptions.loadFutureData(
      params: SubscriptionListQuery(
        shopId: shopId,
      ),
      onLoading: () => emit(SubscriptionListLoading()),
      onEmpty: () => emit(SubscriptionListEmpty()),
      onSuccess: (subscriptionList) =>
          emit(SubscriptionListLoaded(subscriptionList: subscriptionList)),
      onFailed: (message) =>
          emit(SubscriptionListLoadingFailed(message: message)),
    );
  }

  // Uses Selection Cubit to get Selected ID

  String? getShopId() {
    if (shopSelectionCubit.state is ShopSelected) {
      return (shopSelectionCubit.state as ShopSelected).shopEntity.id;
    }
    return null;
  }
}
