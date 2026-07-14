import 'package:flutter/material.dart';
import 'package:payment/views/screens/payment_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:payment/view_models/edit_payment_cubit/edit_payment_cubit.dart';

class CreatePaymentFloatBtn extends StatelessWidget {
  const CreatePaymentFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createPaymentHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const PaymentEditScreen(),
        onWillPop: () => context.read<EditPaymentCubit>().clear(),
      ).show(),
    );
  }
}
