import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:review/assets/mock_data/fake_review_data.dart';
import 'package:review/view_models/save_review_list_cubit/save_review_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class ReviewListSaveRequestForm extends StatelessWidget {
  const ReviewListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () => context
            .read<SaveReviewListCubit>()
            .saveReviews(reviews: fakeReviews),
      ),
    );
  }
}
