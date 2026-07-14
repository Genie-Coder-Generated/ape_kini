import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:subscription/domain/entities/subscription_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:subscription/constants/subscription_router_path_const.dart';

// Subscription selection state class
part 'subscription_selection_state.dart';

// Start Subscription Selection Cubit from here
class SubscriptionSelectionCubit extends Cubit<SubscriptionSelectionState>
    implements Disposable {
  SubscriptionSelectionCubit() : super(SubscriptionSelectInitial());

  void selectSubscription({required SubscriptionEntity subscriptionEntity}) {
    debugPrint(
        'SelectSubscriptionCubit | selectSubscription | ${subscriptionEntity.toString()}');
    emit(SubscriptionSelected(subscriptionEntity));
  }

  void unSelectSubscription() => emit(SubscriptionUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
