import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:payment_transaction/views/widgets/create_payment_transaction_float_btn.dart';

import 'package:payment_transaction/views/widgets/payment_transaction_app_bar.dart';

import 'package:payment_transaction/views/widgets/payment_transaction_list_loader.dart';

class PaymentTransactionScreen extends StatelessWidget {
  const PaymentTransactionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PaymentTransactionAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const PaymentTransactionListLoader(),
      ),
      floatingActionButton: const CreatePaymentTransactionFloatBtn(),
    );
  }
}
