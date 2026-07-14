import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:re_payment/re_payment.dart';
import 'package:re_payment/applications/managers/re_payment_data_manager.dart';
import 'package:re_payment/domain/entities/re_payment_entity.dart';
import 'package:re_payment/applications/data/models/re_payment_form_data.dart';

import 'package:shop/view_models/shop_selection_cubit/shop_selection_cubit.dart';

import 'package:customer/view_models/customer_selection_cubit/customer_selection_cubit.dart';

// RePayment save list item state
part 'save_re_payment_list_state.dart';

// Start RePayment Save List Item Cubit from here
class SaveRePaymentListCubit extends Cubit<SaveRePaymentListState> {
  SaveRePaymentListCubit({
    required this.rePaymentDataManager,
    required this.shopSelectionCubit,
    required this.customerSelectionCubit,
  }) : super(SaveRePaymentListInitial());

  final ShopSelectionCubit shopSelectionCubit;

  final CustomerSelectionCubit customerSelectionCubit;

  final RePaymentDataManager rePaymentDataManager;

  Future<void> saveRePayments(
      {required List<RePaymentEntity> rePayments}) async {
    emit(RePaymentListSaving());

    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? customerId = customerSelectionCubit.selectedCustomer?.id;

    if (shopId == null ||
        shopId.isEmpty ||
        customerId == null ||
        customerId.isEmpty) {
      emit(RePaymentSubmissionFailed(message: 'Selection Data not Found'));
      return;
    }

    for (var rePaymentEntity in rePayments) {
      emit(RePaymentSaving());

      final RePaymentFormData rePaymentFormData = RePaymentFormData(
        rePaymentEntity: rePaymentEntity,
        shopId: shopId,
        customerId: customerId,
      );

      rePaymentDataManager.saveRePaymentInfo(
          rePaymentFormData: rePaymentFormData);
    }

    emit(RePaymentListSaved());
  }
}
