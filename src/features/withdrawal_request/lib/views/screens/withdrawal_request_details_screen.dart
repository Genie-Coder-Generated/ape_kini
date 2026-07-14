import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:withdrawal_request/views/widgets/create_withdrawal_request_float_btn.dart';

import 'package:withdrawal_request/views/widgets/withdrawal_request_details_app_bar.dart';

import 'package:withdrawal_request/views/widgets/build_withdrawal_request_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:withdrawal_request/view_models/withdrawal_request_selection_cubit/withdrawal_request_selection_cubit.dart';

class WithdrawalRequestDetailsScreen extends StatelessWidget {
  const WithdrawalRequestDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) => context
          .read<WithdrawalRequestSelectionCubit>()
          .unSelectWithdrawalRequest(),
      child: Scaffold(
        appBar: const WithdrawalRequestDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildWithdrawalRequestDetails(),
        ),
        floatingActionButton: const CreateWithdrawalRequestFloatBtn(),
      ),
    );
  }
}
