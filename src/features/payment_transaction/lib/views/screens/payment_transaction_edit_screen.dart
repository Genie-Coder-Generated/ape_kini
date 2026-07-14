import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:payment_transaction/view_models/edit_payment_transaction_cubit/edit_payment_transaction_cubit.dart';
import 'package:payment_transaction/view_models/payment_transaction_selection_cubit/payment_transaction_selection_cubit.dart';
import 'package:payment_transaction/domain/entities/payment_transaction_entity.dart';
import 'package:payment_transaction/views/widgets/payment_transaction_edit_form.dart';

class PaymentTransactionEditScreen extends StatelessWidget {
  const PaymentTransactionEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PaymentTransactionSelectionCubit,
        PaymentTransactionSelectionState>(
      builder: (context, state) {
        final PaymentTransactionEntity? paymentTransaction =
            _getSelectedPaymentTransaction(state);

        return WidgetInitializer<PaymentTransactionEntity?>(
          args: paymentTransaction,
          onInit: (entity) =>
              context.read<EditPaymentTransactionCubit>().initialize(entity),
          // PaymentTransaction Edit Form to Add or Update PaymentTransaction Info
          child: PaymentTransactionEditForm(
              paymentTransaction: paymentTransaction),
        );
      },
    );
  }

  PaymentTransactionEntity? _getSelectedPaymentTransaction(
      PaymentTransactionSelectionState state) {
    return state is PaymentTransactionSelected
        ? state.paymentTransactionEntity
        : null;
  }
}
