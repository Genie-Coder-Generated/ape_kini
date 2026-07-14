import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:due/domain/entities/due_entity.dart';
import 'package:due/view_models/due_selection_cubit/due_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class DueListItem extends StatelessWidget {
  const DueListItem({super.key, required this.due});

  final DueEntity due;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0.2,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListTile(
          onTap: () =>
              context.read<DueSelectionCubit>().selectDue(dueEntity: due),
          leading: AppCircleAvatar(imageSource: due.imgUrl),
          title: Text(
            due.amount?.toFormattedString() ?? '',
            style: AppTextStyles.titleSmall,
          ),
          subtitle: Text(
            due.details ?? 'Details',
            style: AppTextStyles.subtitle,
          ),
        ),
      ),
    );
  }
}
