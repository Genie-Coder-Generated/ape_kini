import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:refund_transaction/views/widgets/create_refund_transaction_float_btn.dart';

import 'package:refund_transaction/views/widgets/refund_transaction_details_app_bar.dart';

import 'package:refund_transaction/views/widgets/build_refund_transaction_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:refund_transaction/view_models/refund_transaction_selection_cubit/refund_transaction_selection_cubit.dart';

class RefundTransactionDetailsScreen extends StatelessWidget {
  const RefundTransactionDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) => context
          .read<RefundTransactionSelectionCubit>()
          .unSelectRefundTransaction(),
      child: Scaffold(
        appBar: const RefundTransactionDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildRefundTransactionDetails(),
        ),
        floatingActionButton: const CreateRefundTransactionFloatBtn(),
      ),
    );
  }
}
