import 'package:flutter/material.dart';
import 'package:re_payment/views/screens/re_payment_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:re_payment/view_models/edit_re_payment_cubit/edit_re_payment_cubit.dart';

class CreateRePaymentFloatBtn extends StatelessWidget {
  const CreateRePaymentFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createRePaymentHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const RePaymentEditScreen(),
        onWillPop: () => context.read<EditRePaymentCubit>().clear(),
      ).show(),
    );
  }
}
