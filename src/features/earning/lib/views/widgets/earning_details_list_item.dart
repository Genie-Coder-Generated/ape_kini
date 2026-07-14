import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:earning/domain/entities/earning_entity.dart';
import 'package:earning/view_models/earning_selection_cubit/earning_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class EarningDetailsListItem extends StatelessWidget {
  const EarningDetailsListItem({
    super.key,
    required this.earning,
  });

  final EarningEntity earning;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context
          .read<EarningSelectionCubit>()
          .selectEarning(earningEntity: earning),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      earning.earningType?.name ?? 'Earning Type',
                      style: AppTextStyles.titleSmall,
                    ),
                    Text(
                      earning.amount?.toFormattedString() ?? '',
                      style: AppTextStyles.subtitle,
                    ),
                  ],
                ),
              ),
              Text(
                earning.createdAt?.toTimeAgo ?? '',
                style: AppTextStyles.caption,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
