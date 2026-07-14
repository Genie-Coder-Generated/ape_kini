import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:payment/domain/entities/payment_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:payment/constants/payment_router_path_const.dart';

// Payment selection state class
part 'payment_selection_state.dart';

// Start Payment Selection Cubit from here
class PaymentSelectionCubit extends Cubit<PaymentSelectionState>
    implements Disposable {
  PaymentSelectionCubit() : super(PaymentSelectInitial());

  void selectPayment({required PaymentEntity paymentEntity}) {
    debugPrint(
        'SelectPaymentCubit | selectPayment | ${paymentEntity.toString()}');
    emit(PaymentSelected(paymentEntity));
  }

  void unSelectPayment() => emit(PaymentUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
