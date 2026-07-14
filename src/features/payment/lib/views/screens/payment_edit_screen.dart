import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:payment/view_models/edit_payment_cubit/edit_payment_cubit.dart';
import 'package:payment/view_models/payment_selection_cubit/payment_selection_cubit.dart';
import 'package:payment/domain/entities/payment_entity.dart';
import 'package:payment/views/widgets/payment_edit_form.dart';

class PaymentEditScreen extends StatelessWidget {
  const PaymentEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PaymentSelectionCubit, PaymentSelectionState>(
      builder: (context, state) {
        final PaymentEntity? payment = _getSelectedPayment(state);

        return WidgetInitializer<PaymentEntity?>(
          args: payment,
          onInit: (entity) =>
              context.read<EditPaymentCubit>().initialize(entity),
          // Payment Edit Form to Add or Update Payment Info
          child: PaymentEditForm(payment: payment),
        );
      },
    );
  }

  PaymentEntity? _getSelectedPayment(PaymentSelectionState state) {
    return state is PaymentSelected ? state.paymentEntity : null;
  }
}
