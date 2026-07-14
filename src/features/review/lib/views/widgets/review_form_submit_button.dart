import 'package:review/constants/review_txt_const.dart';
import 'package:review/view_models/edit_review_cubit/edit_review_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class ReviewFormSubmitButton extends StatelessWidget {
  final String? reviewId;

  const ReviewFormSubmitButton({super.key, required this.reviewId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditReviewCubit, EditReviewState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditReviewCubit>();

        return AppButton(
          title: reviewId == null ? ReviewTxtConst.save : ReviewTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () => cubit.submitReviewForm(reviewId: reviewId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditReviewState state) {
    if (state.formStatus is SubmissionSuccess) {
      Navigator.pop(context); // Close bottom sheet
    } else if (state.formStatus is SubmissionFailed) {
      final error = (state.formStatus as SubmissionFailed).message;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(error)));
    }
  }
}
