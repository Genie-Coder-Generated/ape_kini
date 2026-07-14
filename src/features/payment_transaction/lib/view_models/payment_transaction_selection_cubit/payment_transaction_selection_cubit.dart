import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:payment_transaction/domain/entities/payment_transaction_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:payment_transaction/constants/payment_transaction_router_path_const.dart';

// PaymentTransaction selection state class
part 'payment_transaction_selection_state.dart';

// Start PaymentTransaction Selection Cubit from here
class PaymentTransactionSelectionCubit
    extends Cubit<PaymentTransactionSelectionState> implements Disposable {
  PaymentTransactionSelectionCubit() : super(PaymentTransactionSelectInitial());

  void selectPaymentTransaction(
      {required PaymentTransactionEntity paymentTransactionEntity}) {
    debugPrint(
        'SelectPaymentTransactionCubit | selectPaymentTransaction | ${paymentTransactionEntity.toString()}');
    emit(PaymentTransactionSelected(paymentTransactionEntity));
  }

  void unSelectPaymentTransaction() => emit(PaymentTransactionUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
