import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:payment_ref/views/widgets/create_payment_ref_float_btn.dart';

import 'package:payment_ref/views/widgets/payment_ref_details_app_bar.dart';

import 'package:payment_ref/views/widgets/build_payment_ref_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:payment_ref/view_models/payment_ref_selection_cubit/payment_ref_selection_cubit.dart';

class PaymentRefDetailsScreen extends StatelessWidget {
  const PaymentRefDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<PaymentRefSelectionCubit>().unSelectPaymentRef(),
      child: Scaffold(
        appBar: const PaymentRefDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildPaymentRefDetails(),
        ),
        floatingActionButton: const CreatePaymentRefFloatBtn(),
      ),
    );
  }
}
