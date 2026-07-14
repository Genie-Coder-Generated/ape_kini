import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:refund_transaction/view_models/edit_refund_transaction_cubit/edit_refund_transaction_cubit.dart';
import 'package:refund_transaction/view_models/refund_transaction_selection_cubit/refund_transaction_selection_cubit.dart';
import 'package:refund_transaction/domain/entities/refund_transaction_entity.dart';
import 'package:refund_transaction/views/widgets/refund_transaction_edit_form.dart';

class RefundTransactionEditScreen extends StatelessWidget {
  const RefundTransactionEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RefundTransactionSelectionCubit,
        RefundTransactionSelectionState>(
      builder: (context, state) {
        final RefundTransactionEntity? refundTransaction =
            _getSelectedRefundTransaction(state);

        return WidgetInitializer<RefundTransactionEntity?>(
          args: refundTransaction,
          onInit: (entity) =>
              context.read<EditRefundTransactionCubit>().initialize(entity),
          // RefundTransaction Edit Form to Add or Update RefundTransaction Info
          child:
              RefundTransactionEditForm(refundTransaction: refundTransaction),
        );
      },
    );
  }

  RefundTransactionEntity? _getSelectedRefundTransaction(
      RefundTransactionSelectionState state) {
    return state is RefundTransactionSelected
        ? state.refundTransactionEntity
        : null;
  }
}
