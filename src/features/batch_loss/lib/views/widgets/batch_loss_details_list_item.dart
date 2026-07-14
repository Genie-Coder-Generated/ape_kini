import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:batch_loss/domain/entities/batch_loss_entity.dart';
import 'package:batch_loss/view_models/batch_loss_selection_cubit/batch_loss_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class BatchLossDetailsListItem extends StatelessWidget {
  const BatchLossDetailsListItem({
    super.key,
    required this.batchLoss,
  });

  final BatchLossEntity batchLoss;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context
          .read<BatchLossSelectionCubit>()
          .selectBatchLoss(batchLossEntity: batchLoss),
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
                      batchLoss.quantityInBaseUnit?.toFormattedString() ?? '',
                      style: AppTextStyles.subtitle,
                    ),
                  ],
                ),
              ),
              Text(
                batchLoss.lossAmount?.toFormattedString() ?? '',
                style: AppTextStyles.caption,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
