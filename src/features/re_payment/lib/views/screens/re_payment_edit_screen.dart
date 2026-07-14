import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:re_payment/view_models/edit_re_payment_cubit/edit_re_payment_cubit.dart';
import 'package:re_payment/view_models/re_payment_selection_cubit/re_payment_selection_cubit.dart';
import 'package:re_payment/domain/entities/re_payment_entity.dart';
import 'package:re_payment/views/widgets/re_payment_edit_form.dart';

class RePaymentEditScreen extends StatelessWidget {
  const RePaymentEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RePaymentSelectionCubit, RePaymentSelectionState>(
      builder: (context, state) {
        final RePaymentEntity? rePayment = _getSelectedRePayment(state);

        return WidgetInitializer<RePaymentEntity?>(
          args: rePayment,
          onInit: (entity) =>
              context.read<EditRePaymentCubit>().initialize(entity),
          // RePayment Edit Form to Add or Update RePayment Info
          child: RePaymentEditForm(rePayment: rePayment),
        );
      },
    );
  }

  RePaymentEntity? _getSelectedRePayment(RePaymentSelectionState state) {
    return state is RePaymentSelected ? state.rePaymentEntity : null;
  }
}
