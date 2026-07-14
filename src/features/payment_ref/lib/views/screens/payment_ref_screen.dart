import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:payment_ref/views/widgets/create_payment_ref_float_btn.dart';

import 'package:payment_ref/views/widgets/payment_ref_app_bar.dart';

import 'package:payment_ref/views/widgets/payment_ref_list_loader.dart';

class PaymentRefScreen extends StatelessWidget {
  const PaymentRefScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PaymentRefAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const PaymentRefListLoader(),
      ),
      floatingActionButton: const CreatePaymentRefFloatBtn(),
    );
  }
}
