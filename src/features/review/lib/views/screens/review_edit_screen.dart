import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:review/view_models/edit_review_cubit/edit_review_cubit.dart';
import 'package:review/view_models/review_selection_cubit/review_selection_cubit.dart';
import 'package:review/domain/entities/review_entity.dart';
import 'package:review/views/widgets/review_edit_form.dart';

class ReviewEditScreen extends StatelessWidget {
  const ReviewEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReviewSelectionCubit, ReviewSelectionState>(
      builder: (context, state) {
        final ReviewEntity? review = _getSelectedReview(state);

        return WidgetInitializer<ReviewEntity?>(
          args: review,
          onInit: (entity) =>
              context.read<EditReviewCubit>().initialize(entity),
          // Review Edit Form to Add or Update Review Info
          child: ReviewEditForm(review: review),
        );
      },
    );
  }

  ReviewEntity? _getSelectedReview(ReviewSelectionState state) {
    return state is ReviewSelected ? state.reviewEntity : null;
  }
}
