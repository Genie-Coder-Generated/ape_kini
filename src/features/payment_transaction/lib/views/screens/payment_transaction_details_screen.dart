import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:payment_transaction/views/widgets/create_payment_transaction_float_btn.dart';

import 'package:payment_transaction/views/widgets/payment_transaction_details_app_bar.dart';

import 'package:payment_transaction/views/widgets/build_payment_transaction_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:payment_transaction/view_models/payment_transaction_selection_cubit/payment_transaction_selection_cubit.dart';

class PaymentTransactionDetailsScreen extends StatelessWidget {
  const PaymentTransactionDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) => context
          .read<PaymentTransactionSelectionCubit>()
          .unSelectPaymentTransaction(),
      child: Scaffold(
        appBar: const PaymentTransactionDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildPaymentTransactionDetails(),
        ),
        floatingActionButton: const CreatePaymentTransactionFloatBtn(),
      ),
    );
  }
}
