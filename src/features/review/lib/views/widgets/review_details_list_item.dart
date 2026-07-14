import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:review/domain/entities/review_entity.dart';
import 'package:review/view_models/review_selection_cubit/review_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class ReviewDetailsListItem extends StatelessWidget {
  const ReviewDetailsListItem({
    super.key,
    required this.review,
  });

  final ReviewEntity review;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context
          .read<ReviewSelectionCubit>()
          .selectReview(reviewEntity: review),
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
                      review.rating?.toFormattedString() ?? '',
                      style: AppTextStyles.titleSmall,
                    ),
                    Text(
                      review.title ?? 'Title',
                      style: AppTextStyles.subtitle,
                    ),
                  ],
                ),
              ),
              Text(
                review.createdAt?.toTimeAgo ?? '',
                style: AppTextStyles.caption,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
