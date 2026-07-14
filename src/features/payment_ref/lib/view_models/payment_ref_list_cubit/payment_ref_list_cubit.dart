import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:payment_ref/domain/entities/payment_ref_entity.dart';
import 'package:payment_ref/applications/data/models/payment_ref_list_query.dart';
import 'package:payment_ref/payment_ref.dart';

// ----- PaymentRef List Cubit state ------
part 'payment_ref_list_state.dart';

// PaymentRef List Cubit
class PaymentRefListCubit extends Cubit<PaymentRefListState> {
  PaymentRefListCubit(
      {required this.shopSelectionCubit, required this.getStreamAllPaymentRefs})
      : super(PaymentRefListInitial());

  final GetStreamAllPaymentRefs getStreamAllPaymentRefs;

  final ShopSelectionCubit shopSelectionCubit;

  // -------- Load Stream PaymentRef List --------
  void loadAllPaymentRefs() {
    String? shopId = getShopId();
    debugPrint('PaymentRefCubit | loadAllPaymentRefs | ');
    getStreamAllPaymentRefs.loadStreamData(
      params: PaymentRefListQuery(
        shopId: shopId,
      ),
      onLoading: () => emit(PaymentRefListLoading()),
      onEmpty: () => emit(PaymentRefListEmpty()),
      onSuccess: (paymentRefList) =>
          emit(PaymentRefListLoaded(paymentRefList: paymentRefList)),
      onFailed: (message) =>
          emit(PaymentRefListLoadingFailed(message: message)),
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
