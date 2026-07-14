import 'package:flutter/material.dart';
import 'package:review/views/screens/review_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:review/view_models/edit_review_cubit/edit_review_cubit.dart';

class CreateReviewFloatBtn extends StatelessWidget {
  const CreateReviewFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createReviewHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const ReviewEditScreen(),
        onWillPop: () => context.read<EditReviewCubit>().clear(),
      ).show(),
    );
  }
}
