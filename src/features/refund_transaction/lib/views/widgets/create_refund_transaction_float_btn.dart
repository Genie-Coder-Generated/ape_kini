import 'package:flutter/material.dart';
import 'package:refund_transaction/views/screens/refund_transaction_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:refund_transaction/view_models/edit_refund_transaction_cubit/edit_refund_transaction_cubit.dart';

class CreateRefundTransactionFloatBtn extends StatelessWidget {
  const CreateRefundTransactionFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createRefundTransactionHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const RefundTransactionEditScreen(),
        onWillPop: () => context.read<EditRefundTransactionCubit>().clear(),
      ).show(),
    );
  }
}
