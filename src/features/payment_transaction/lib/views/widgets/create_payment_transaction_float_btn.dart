import 'package:flutter/material.dart';
import 'package:payment_transaction/views/screens/payment_transaction_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:payment_transaction/view_models/edit_payment_transaction_cubit/edit_payment_transaction_cubit.dart';

class CreatePaymentTransactionFloatBtn extends StatelessWidget {
  const CreatePaymentTransactionFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createPaymentTransactionHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const PaymentTransactionEditScreen(),
        onWillPop: () => context.read<EditPaymentTransactionCubit>().clear(),
      ).show(),
    );
  }
}
