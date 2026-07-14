import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:withdrawal_request/assets/mock_data/fake_withdrawal_request_data.dart';
import 'package:withdrawal_request/view_models/save_withdrawal_request_list_cubit/save_withdrawal_request_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class WithdrawalRequestListSaveRequestForm extends StatelessWidget {
  const WithdrawalRequestListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () => context
            .read<SaveWithdrawalRequestListCubit>()
            .saveWithdrawalRequests(withdrawalRequests: fakeWithdrawalRequests),
      ),
    );
  }
}
