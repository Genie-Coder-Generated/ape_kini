import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:payment_ref/domain/entities/payment_ref_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:payment_ref/constants/payment_ref_router_path_const.dart';

// PaymentRef selection state class
part 'payment_ref_selection_state.dart';

// Start PaymentRef Selection Cubit from here
class PaymentRefSelectionCubit extends Cubit<PaymentRefSelectionState>
    implements Disposable {
  PaymentRefSelectionCubit() : super(PaymentRefSelectInitial());

  void selectPaymentRef({required PaymentRefEntity paymentRefEntity}) {
    debugPrint(
        'SelectPaymentRefCubit | selectPaymentRef | ${paymentRefEntity.toString()}');
    emit(PaymentRefSelected(paymentRefEntity));
  }

  void unSelectPaymentRef() => emit(PaymentRefUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
