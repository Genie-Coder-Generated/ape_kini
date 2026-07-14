import 'package:flutter/material.dart';
import 'package:payment_ref/views/screens/payment_ref_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:payment_ref/view_models/edit_payment_ref_cubit/edit_payment_ref_cubit.dart';

class CreatePaymentRefFloatBtn extends StatelessWidget {
  const CreatePaymentRefFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createPaymentRefHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const PaymentRefEditScreen(),
        onWillPop: () => context.read<EditPaymentRefCubit>().clear(),
      ).show(),
    );
  }
}
