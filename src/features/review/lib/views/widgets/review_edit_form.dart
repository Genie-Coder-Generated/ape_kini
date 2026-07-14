import 'package:flutter/material.dart';
import 'package:review/constants/review_txt_const.dart';
import 'review_text_field.dart';
import 'review_form_submit_button.dart';
import 'package:review/domain/entities/review_entity.dart';
import 'package:review/view_models/edit_review_cubit/edit_review_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


import 'package:review/views/widgets/review_multi_image_picker.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class ReviewEditForm extends StatelessWidget {
  const ReviewEditForm({super.key, this.review});

  final ReviewEntity? review;

  @override
  Widget build(BuildContext context) {
    final editReviewCubit = context.read<EditReviewCubit>();
    final formKey = editReviewCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditReviewCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editReviewCubit.state.isUpdate || review?.id != null
                  ? ReviewTxtConst.updateReview
                  : ReviewTxtConst.newReview,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- Review Images List Picker -------
            ReviewMultiImagePicker(
              imgUrls: review?.images,
              cubits: context.read<EditReviewCubit>().imagesFieldCubit,
            ),

            // ----- Review Title input Field -------
            ReviewTextField(
              labelText: ReviewTxtConst.reviewTitle,
              hintText: ReviewTxtConst.enterReviewTitle,
              fieldCubit: editReviewCubit.titleFieldCubit,
            ),

            // ----- Review Helpful Count input Field -------
            ReviewTextField(
              labelText: ReviewTxtConst.reviewHelpfulCount,
              hintText: ReviewTxtConst.enterReviewHelpfulCount,
              fieldCubit: editReviewCubit.helpfulCountFieldCubit,
            ),

            // ----- Review Rating input Field -------
            ReviewTextField(
              labelText: ReviewTxtConst.reviewRating,
              hintText: ReviewTxtConst.enterReviewRating,
              fieldCubit: editReviewCubit.ratingFieldCubit,
            ),

            // ----- Review Customer ID input Field -------
            ReviewTextField(
              labelText: ReviewTxtConst.reviewCustomerId,
              hintText: ReviewTxtConst.enterReviewCustomerId,
              fieldCubit: editReviewCubit.customerIdFieldCubit,
            ),

            // ----- Review Customer Name input Field -------
            ReviewTextField(
              labelText: ReviewTxtConst.reviewCustomerName,
              hintText: ReviewTxtConst.enterReviewCustomerName,
              fieldCubit: editReviewCubit.customerNameFieldCubit,
            ),

            // ----- Review Customer Img Url input Field -------
            ReviewTextField(
              labelText: ReviewTxtConst.reviewCustomerImgUrl,
              hintText: ReviewTxtConst.enterReviewCustomerImgUrl,
              fieldCubit: editReviewCubit.customerImgUrlFieldCubit,
            ),

            // ----- Review Comment input Field -------
            ReviewTextField(
              labelText: ReviewTxtConst.reviewComment,
              hintText: ReviewTxtConst.enterReviewComment,
              fieldCubit: editReviewCubit.commentFieldCubit,
            ),

            const SizedBox(height: 8),

            ReviewFormSubmitButton(reviewId: review?.id),
          ],
        ),
      ),
    );
  }
}
