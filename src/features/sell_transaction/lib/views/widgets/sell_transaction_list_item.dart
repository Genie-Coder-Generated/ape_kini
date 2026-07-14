import 'package:data_parser/data_parser.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sell_transaction/domain/entities/sell_transaction_entity.dart';
import 'package:sell_transaction/view_models/sell_transaction_selection_cubit/sell_transaction_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class SellTransactionListItem extends StatelessWidget {
  const SellTransactionListItem({
    super.key,
    required this.sellTransaction,
  });

  final SellTransactionEntity sellTransaction;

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
              .read<SellTransactionSelectionCubit>()
              .selectSellTransaction(sellTransactionEntity: sellTransaction),
          contentPadding: const EdgeInsets.all(16.0),
          title: Text(
            sellTransaction.grossRevenue?.toFormattedString() ?? '',
            style: AppTextStyles.titleSmall,
          ),
          subtitle: Text(
            sellTransaction.totalPaid?.toFormattedString() ?? '',
            style: AppTextStyles.subtitle,
          ),
          trailing: Text(
            sellTransaction.profit?.toFormattedString() ?? '',
            style: AppTextStyles.caption,
          ),
        ),
      ),
    );
  }
}
