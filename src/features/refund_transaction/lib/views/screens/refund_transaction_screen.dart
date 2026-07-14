import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:refund_transaction/views/widgets/create_refund_transaction_float_btn.dart';

import 'package:refund_transaction/views/widgets/refund_transaction_app_bar.dart';

import 'package:refund_transaction/views/widgets/refund_transaction_list_loader.dart';

class RefundTransactionScreen extends StatelessWidget {
  const RefundTransactionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const RefundTransactionAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const RefundTransactionListLoader(),
      ),
      floatingActionButton: const CreateRefundTransactionFloatBtn(),
    );
  }
}
