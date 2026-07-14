import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:earning/domain/entities/earning_entity.dart';
import 'package:earning/view_models/earning_selection_cubit/earning_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class EarningListItem extends StatelessWidget {
  const EarningListItem({super.key, required this.earning});

  final EarningEntity earning;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0.2,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListTile(
          onTap: () => context
              .read<EarningSelectionCubit>()
              .selectEarning(earningEntity: earning),
          title: Text(
            earning.earningType?.name ?? 'Earning Type',
            style: AppTextStyles.titleSmall,
          ),
          subtitle: Text(
            earning.amount?.toFormattedString() ?? '',
            style: AppTextStyles.subtitle,
          ),
          trailing: Text(
            earning.createdAt?.toTimeAgo ?? '',
            style: AppTextStyles.caption,
          ),
        ),
      ),
    );
  }
}
