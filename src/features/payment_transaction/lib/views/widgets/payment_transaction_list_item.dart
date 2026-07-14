import 'package:data_parser/data_parser.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:payment_transaction/domain/entities/payment_transaction_entity.dart';
import 'package:payment_transaction/view_models/payment_transaction_selection_cubit/payment_transaction_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class PaymentTransactionListItem extends StatelessWidget {
  const PaymentTransactionListItem({
    super.key,
    required this.paymentTransaction,
  });

  final PaymentTransactionEntity paymentTransaction;

  @override
  Widget build(BuildContext context) {
    // ToDo! Add Your Required List Item Design
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: ListTile(
          onTap: () => context
              .read<PaymentTransactionSelectionCubit>()
              .selectPaymentTransaction(
                  paymentTransactionEntity: paymentTransaction),
          contentPadding: const EdgeInsets.all(16.0),
        ),
      ),
    );
  }
}
