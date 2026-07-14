import 'package:payment_transaction/domain/entities/payment_transaction_entity.dart';
import 'package:payment_transaction/view_models/payment_transaction_selection_cubit/payment_transaction_selection_cubit.dart';

extension PaymentTransactionSelectionExtension
    on PaymentTransactionSelectionCubit {
  PaymentTransactionEntity? get selectedPaymentTransaction {
    final state = this.state;
    return state is PaymentTransactionSelected
        ? state.paymentTransactionEntity
        : null;
  }
}
