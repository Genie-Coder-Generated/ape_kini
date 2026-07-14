import 'package:flutter/material.dart';
import 'package:withdrawal_request/views/screens/withdrawal_request_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:withdrawal_request/view_models/edit_withdrawal_request_cubit/edit_withdrawal_request_cubit.dart';

class CreateWithdrawalRequestFloatBtn extends StatelessWidget {
  const CreateWithdrawalRequestFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createWithdrawalRequestHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const WithdrawalRequestEditScreen(),
        onWillPop: () => context.read<EditWithdrawalRequestCubit>().clear(),
      ).show(),
    );
  }
}
