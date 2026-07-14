import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:payment_ref/view_models/edit_payment_ref_cubit/edit_payment_ref_cubit.dart';
import 'package:payment_ref/view_models/payment_ref_selection_cubit/payment_ref_selection_cubit.dart';
import 'package:payment_ref/domain/entities/payment_ref_entity.dart';
import 'package:payment_ref/views/widgets/payment_ref_edit_form.dart';

class PaymentRefEditScreen extends StatelessWidget {
  const PaymentRefEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PaymentRefSelectionCubit, PaymentRefSelectionState>(
      builder: (context, state) {
        final PaymentRefEntity? paymentRef = _getSelectedPaymentRef(state);

        return WidgetInitializer<PaymentRefEntity?>(
          args: paymentRef,
          onInit: (entity) =>
              context.read<EditPaymentRefCubit>().initialize(entity),
          // PaymentRef Edit Form to Add or Update PaymentRef Info
          child: PaymentRefEditForm(paymentRef: paymentRef),
        );
      },
    );
  }

  PaymentRefEntity? _getSelectedPaymentRef(PaymentRefSelectionState state) {
    return state is PaymentRefSelected ? state.paymentRefEntity : null;
  }
}
