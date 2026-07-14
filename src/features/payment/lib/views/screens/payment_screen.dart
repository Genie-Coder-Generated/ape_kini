import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:payment/views/widgets/create_payment_float_btn.dart';

import 'package:payment/views/widgets/payment_app_bar.dart';

import 'package:payment/views/widgets/payment_list_loader.dart';

class PaymentScreen extends StatelessWidget {
  const PaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PaymentAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const PaymentListLoader(),
      ),
      floatingActionButton: const CreatePaymentFloatBtn(),
    );
  }
}
