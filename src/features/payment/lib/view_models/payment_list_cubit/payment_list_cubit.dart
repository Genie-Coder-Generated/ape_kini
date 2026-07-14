import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:payment/domain/entities/payment_entity.dart';
import 'package:payment/applications/data/models/payment_list_query.dart';
import 'package:payment/payment.dart';

// ----- Payment List Cubit state ------
part 'payment_list_state.dart';

// Payment List Cubit
class PaymentListCubit extends Cubit<PaymentListState> {
  PaymentListCubit({required this.getStreamAllPayments})
      : super(PaymentListInitial());

  final GetStreamAllPayments getStreamAllPayments;

  // -------- Load Stream Payment List --------
  void loadAllPayments() {
    debugPrint('PaymentCubit | loadAllPayments | ');
    getStreamAllPayments.loadStreamData(
      params: PaymentListQuery(),
      onLoading: () => emit(PaymentListLoading()),
      onEmpty: () => emit(PaymentListEmpty()),
      onSuccess: (paymentList) =>
          emit(PaymentListLoaded(paymentList: paymentList)),
      onFailed: (message) => emit(PaymentListLoadingFailed(message: message)),
    );
  }
}
