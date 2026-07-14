import 'package:refund_transaction/domain/entities/refund_transaction_entity.dart';
import 'package:refund_transaction/view_models/refund_transaction_selection_cubit/refund_transaction_selection_cubit.dart';

extension RefundTransactionSelectionExtension
    on RefundTransactionSelectionCubit {
  RefundTransactionEntity? get selectedRefundTransaction {
    final state = this.state;
    return state is RefundTransactionSelected
        ? state.refundTransactionEntity
        : null;
  }
}
