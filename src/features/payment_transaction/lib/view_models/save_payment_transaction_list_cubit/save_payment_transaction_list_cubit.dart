import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:payment_transaction/payment_transaction.dart';
import 'package:payment_transaction/applications/managers/payment_transaction_data_manager.dart';
import 'package:payment_transaction/domain/entities/payment_transaction_entity.dart';
import 'package:payment_transaction/applications/data/models/payment_transaction_form_data.dart';

import 'package:payment/view_models/payment_selection_cubit/payment_selection_cubit.dart';

// PaymentTransaction save list item state
part 'save_payment_transaction_list_state.dart';

// Start PaymentTransaction Save List Item Cubit from here
class SavePaymentTransactionListCubit
    extends Cubit<SavePaymentTransactionListState> {
  SavePaymentTransactionListCubit({
    required this.paymentTransactionDataManager,
    required this.paymentSelectionCubit,
  }) : super(SavePaymentTransactionListInitial());

  final PaymentSelectionCubit paymentSelectionCubit;

  final PaymentTransactionDataManager paymentTransactionDataManager;

  Future<void> savePaymentTransactions(
      {required List<PaymentTransactionEntity> paymentTransactions}) async {
    emit(PaymentTransactionListSaving());

    final String? paymentId = paymentSelectionCubit.selectedPayment?.id;

    if (paymentId == null || paymentId.isEmpty) {
      emit(PaymentTransactionSubmissionFailed(
          message: 'Selection Data not Found'));
      return;
    }

    for (var paymentTransactionEntity in paymentTransactions) {
      emit(PaymentTransactionSaving());

      final PaymentTransactionFormData paymentTransactionFormData =
          PaymentTransactionFormData(
        paymentTransactionEntity: paymentTransactionEntity,
        paymentId: paymentId,
      );

      paymentTransactionDataManager.savePaymentTransactionInfo(
          paymentTransactionFormData: paymentTransactionFormData);
    }

    emit(PaymentTransactionListSaved());
  }
}
