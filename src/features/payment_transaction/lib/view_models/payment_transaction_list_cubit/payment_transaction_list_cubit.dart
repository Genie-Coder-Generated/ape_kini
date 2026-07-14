import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:payment_transaction/domain/entities/payment_transaction_entity.dart';
import 'package:payment_transaction/applications/data/models/payment_transaction_list_query.dart';
import 'package:payment_transaction/payment_transaction.dart';

// ----- PaymentTransaction List Cubit state ------
part 'payment_transaction_list_state.dart';

// PaymentTransaction List Cubit
class PaymentTransactionListCubit extends Cubit<PaymentTransactionListState> {
  PaymentTransactionListCubit(
      {required this.paymentSelectionCubit,
      required this.getStreamAllPaymentTransactions})
      : super(PaymentTransactionListInitial());

  final GetStreamAllPaymentTransactions getStreamAllPaymentTransactions;

  final PaymentSelectionCubit paymentSelectionCubit;

  // -------- Load Stream PaymentTransaction List --------
  void loadAllPaymentTransactions() {
    String? paymentId = getPaymentId();
    debugPrint('PaymentTransactionCubit | loadAllPaymentTransactions | ');
    getStreamAllPaymentTransactions.loadStreamData(
      params: PaymentTransactionListQuery(
        paymentId: paymentId,
      ),
      onLoading: () => emit(PaymentTransactionListLoading()),
      onEmpty: () => emit(PaymentTransactionListEmpty()),
      onSuccess: (paymentTransactionList) => emit(PaymentTransactionListLoaded(
          paymentTransactionList: paymentTransactionList)),
      onFailed: (message) =>
          emit(PaymentTransactionListLoadingFailed(message: message)),
    );
  }

  // Uses Selection Cubit to get Selected ID

  String? getPaymentId() {
    if (paymentSelectionCubit.state is PaymentSelected) {
      return (paymentSelectionCubit.state as PaymentSelected).paymentEntity.id;
    }
    return null;
  }
}
