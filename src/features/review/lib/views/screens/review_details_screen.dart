import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:review/views/widgets/create_review_float_btn.dart';

import 'package:review/views/widgets/review_details_app_bar.dart';

import 'package:review/views/widgets/build_review_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:review/view_models/review_selection_cubit/review_selection_cubit.dart';

class ReviewDetailsScreen extends StatelessWidget {
  const ReviewDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<ReviewSelectionCubit>().unSelectReview(),
      child: Scaffold(
        appBar: const ReviewDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildReviewDetails(),
        ),
        floatingActionButton: const CreateReviewFloatBtn(),
      ),
    );
  }
}
