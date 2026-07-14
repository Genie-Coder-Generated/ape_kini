import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:review/domain/entities/review_entity.dart';
import 'package:review/view_models/review_list_cubit/review_list_cubit.dart';
import 'package:review/views/widgets/review_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class ReviewDetailsListLoader extends StatelessWidget {
  const ReviewDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReviewListCubit, ReviewListState>(
        bloc: context.read<ReviewListCubit>()..loadAllReviews(),
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is ReviewListLoaded) {
            final List<ReviewEntity> reviews = state.reviewList;
            debugPrint('ReviewList | reviews length: ${reviews.length}');

            return ReviewDetailsListBuilder(reviews: reviews);
          } else if (state is ReviewListLoading) {
            return const BuildLoading();
          } else if (state is ReviewListLoadingFailed) {
            return ErrorMsgBuilder(title: state.message);
          } else {
            return const StateMessageBuilder(title: 'No Review Available.');
          }
        });
  }
}
