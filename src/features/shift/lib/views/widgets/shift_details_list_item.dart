import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shift/domain/entities/shift_entity.dart';
import 'package:shift/view_models/shift_selection_cubit/shift_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class ShiftDetailsListItem extends StatelessWidget {
  const ShiftDetailsListItem({
    super.key,
    required this.shift,
  });

  final ShiftEntity shift;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () =>
          context.read<ShiftSelectionCubit>().selectShift(shiftEntity: shift),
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
                      shift.shiftDate?.toTimeAgo ?? '',
                      style: AppTextStyles.titleSmall,
                    ),
                    Text(
                      shift.status?.name ?? 'Status',
                      style: AppTextStyles.subtitle,
                    ),
                  ],
                ),
              ),
              Text(
                shift.createdAt?.toTimeAgo ?? '',
                style: AppTextStyles.caption,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
