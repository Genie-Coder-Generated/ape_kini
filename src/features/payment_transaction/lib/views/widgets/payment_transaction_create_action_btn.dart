import 'package:flutter/material.dart';
import 'package:payment_transaction/views/widgets/payment_transaction_list_save_request_form.dart';
import 'package:reusable_icon/reusable_icon.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';

class PaymentTransactionCreateActionBtn extends StatelessWidget {
  const PaymentTransactionCreateActionBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: AppIconBtn(
        onPressed: () => AdaptiveBottomSheet<void>(
          context: context,
          title: 'Save Fake PaymentTransaction List',
          child: const PaymentTransactionListSaveRequestForm(),
        ).show(),
      ),
    );
  }
}
