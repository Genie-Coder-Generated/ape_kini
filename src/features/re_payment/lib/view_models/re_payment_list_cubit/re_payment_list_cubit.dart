import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:re_payment/domain/entities/re_payment_entity.dart';
import 'package:re_payment/applications/data/models/re_payment_list_query.dart';
import 'package:re_payment/re_payment.dart';

// ----- RePayment List Cubit state ------
part 're_payment_list_state.dart';

// RePayment List Cubit
class RePaymentListCubit extends Cubit<RePaymentListState> {
  RePaymentListCubit(
      {required this.shopSelectionCubit,
      required this.customerSelectionCubit,
      required this.getStreamAllRePayments})
      : super(RePaymentListInitial());

  final GetStreamAllRePayments getStreamAllRePayments;

  final ShopSelectionCubit shopSelectionCubit;

  final CustomerSelectionCubit customerSelectionCubit;

  // -------- Load Stream RePayment List --------
  void loadAllRePayments() {
    String? shopId = getShopId();
    String? customerId = getCustomerId();
    debugPrint('RePaymentCubit | loadAllRePayments | ');
    getStreamAllRePayments.loadStreamData(
      params: RePaymentListQuery(
        shopId: shopId,
        customerId: customerId,
      ),
      onLoading: () => emit(RePaymentListLoading()),
      onEmpty: () => emit(RePaymentListEmpty()),
      onSuccess: (rePaymentList) =>
          emit(RePaymentListLoaded(rePaymentList: rePaymentList)),
      onFailed: (message) => emit(RePaymentListLoadingFailed(message: message)),
    );
  }

  // Uses Selection Cubit to get Selected ID

  String? getShopId() {
    if (shopSelectionCubit.state is ShopSelected) {
      return (shopSelectionCubit.state as ShopSelected).shopEntity.id;
    }
    return null;
  }

  String? getCustomerId() {
    if (customerSelectionCubit.state is CustomerSelected) {
      return (customerSelectionCubit.state as CustomerSelected)
          .customerEntity
          .id;
    }
    return null;
  }
}
