import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:payment/views/widgets/create_payment_float_btn.dart';

import 'package:payment/views/widgets/payment_details_app_bar.dart';

import 'package:payment/views/widgets/build_payment_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:payment/view_models/payment_selection_cubit/payment_selection_cubit.dart';

class PaymentDetailsScreen extends StatelessWidget {
  const PaymentDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<PaymentSelectionCubit>().unSelectPayment(),
      child: Scaffold(
        appBar: const PaymentDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildPaymentDetails(),
        ),
        floatingActionButton: const CreatePaymentFloatBtn(),
      ),
    );
  }
}
