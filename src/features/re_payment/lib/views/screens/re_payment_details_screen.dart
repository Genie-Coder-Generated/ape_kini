import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:re_payment/views/widgets/create_re_payment_float_btn.dart';

import 'package:re_payment/views/widgets/re_payment_details_app_bar.dart';

import 'package:re_payment/views/widgets/build_re_payment_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:re_payment/view_models/re_payment_selection_cubit/re_payment_selection_cubit.dart';

class RePaymentDetailsScreen extends StatelessWidget {
  const RePaymentDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<RePaymentSelectionCubit>().unSelectRePayment(),
      child: Scaffold(
        appBar: const RePaymentDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildRePaymentDetails(),
        ),
        floatingActionButton: const CreateRePaymentFloatBtn(),
      ),
    );
  }
}
