import 'package:data_parser/data_parser.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cash/domain/entities/cash_entity.dart';
import 'package:cash/view_models/cash_selection_cubit/cash_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class CashListItem extends StatelessWidget {
  const CashListItem({
    super.key,
    required this.cash,
  });

  final CashEntity cash;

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
          onTap: () =>
              context.read<CashSelectionCubit>().selectCash(cashEntity: cash),
          contentPadding: const EdgeInsets.all(16.0),
          subtitle: Text(
            cash.notes ?? 'Notes',
            style: AppTextStyles.subtitle,
          ),
          trailing: Text(
            cash.closingBalance?.toFormattedString() ?? '',
            style: AppTextStyles.caption,
          ),
        ),
      ),
    );
  }
}
