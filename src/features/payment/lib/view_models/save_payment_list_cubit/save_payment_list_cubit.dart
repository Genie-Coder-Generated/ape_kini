import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:payment/payment.dart';
import 'package:payment/applications/managers/payment_data_manager.dart';
import 'package:payment/domain/entities/payment_entity.dart';
import 'package:payment/applications/data/models/payment_form_data.dart';

// Payment save list item state
part 'save_payment_list_state.dart';

// Start Payment Save List Item Cubit from here
class SavePaymentListCubit extends Cubit<SavePaymentListState> {
  SavePaymentListCubit({
    required this.paymentDataManager,
  }) : super(SavePaymentListInitial());

  final PaymentDataManager paymentDataManager;

  Future<void> savePayments({required List<PaymentEntity> payments}) async {
    emit(PaymentListSaving());

    for (var paymentEntity in payments) {
      emit(PaymentSaving());

      final PaymentFormData paymentFormData = PaymentFormData(
        paymentEntity: paymentEntity,
      );

      paymentDataManager.savePaymentInfo(paymentFormData: paymentFormData);
    }

    emit(PaymentListSaved());
  }
}
