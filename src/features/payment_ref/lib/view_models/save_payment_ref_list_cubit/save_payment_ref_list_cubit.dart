import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:payment_ref/payment_ref.dart';
import 'package:payment_ref/applications/managers/payment_ref_data_manager.dart';
import 'package:payment_ref/domain/entities/payment_ref_entity.dart';
import 'package:payment_ref/applications/data/models/payment_ref_form_data.dart';

import 'package:shop/view_models/shop_selection_cubit/shop_selection_cubit.dart';

// PaymentRef save list item state
part 'save_payment_ref_list_state.dart';

// Start PaymentRef Save List Item Cubit from here
class SavePaymentRefListCubit extends Cubit<SavePaymentRefListState> {
  SavePaymentRefListCubit({
    required this.paymentRefDataManager,
    required this.shopSelectionCubit,
  }) : super(SavePaymentRefListInitial());

  final ShopSelectionCubit shopSelectionCubit;

  final PaymentRefDataManager paymentRefDataManager;

  Future<void> savePaymentRefs(
      {required List<PaymentRefEntity> paymentRefs}) async {
    emit(PaymentRefListSaving());

    final String? shopId = shopSelectionCubit.selectedShop?.id;

    if (shopId == null || shopId.isEmpty) {
      emit(PaymentRefSubmissionFailed(message: 'Selection Data not Found'));
      return;
    }

    for (var paymentRefEntity in paymentRefs) {
      emit(PaymentRefSaving());

      final PaymentRefFormData paymentRefFormData = PaymentRefFormData(
        paymentRefEntity: paymentRefEntity,
        shopId: shopId,
      );

      paymentRefDataManager.savePaymentRefInfo(
          paymentRefFormData: paymentRefFormData);
    }

    emit(PaymentRefListSaved());
  }
}
