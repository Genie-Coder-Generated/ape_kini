import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shift/domain/entities/shift_entity.dart';
import 'package:shift/view_models/shift_selection_cubit/shift_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class ShiftListItem extends StatelessWidget {
  const ShiftListItem({super.key, required this.shift});

  final ShiftEntity shift;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0.2,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListTile(
          onTap: () => context
              .read<ShiftSelectionCubit>()
              .selectShift(shiftEntity: shift),
          title: Text(
            shift.shiftDate?.toTimeAgo ?? '',
            style: AppTextStyles.titleSmall,
          ),
          subtitle: Text(
            shift.status?.name ?? 'Status',
            style: AppTextStyles.subtitle,
          ),
          trailing: Text(
            shift.createdAt?.toTimeAgo ?? '',
            style: AppTextStyles.caption,
          ),
        ),
      ),
    );
  }
}
