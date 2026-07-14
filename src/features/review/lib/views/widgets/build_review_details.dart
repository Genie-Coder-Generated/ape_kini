import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:review/domain/entities/review_entity.dart';
import 'package:review/view_models/review_selection_cubit/review_selection_cubit.dart';
import 'package:review/view_models/edit_review_cubit/edit_review_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:review/constants/review_txt_const.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'review_image_picker.dart';

class BuildReviewDetails extends StatelessWidget {
  const BuildReviewDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReviewSelectionCubit, ReviewSelectionState>(
      builder: (context, state) {
        if (state is ReviewSelected) {
          final ReviewEntity review = state.reviewEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (review.images != null)
                AppCircleAvatar(imageSource: review.images?.first, radius: 100),

              // ----- Review Title Info -------
              Text(review.title ?? 'No title Available',
                  style: AppTextStyles.titleLarge),

              // ----- Review HelpfulCount Info -------
              Text(review.helpfulCount.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Review Rating Info -------
              Text(review.rating.toString(), style: AppTextStyles.titleLarge),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No review selected.');
        }
      },
    );
  }
}
