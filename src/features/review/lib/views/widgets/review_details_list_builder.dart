import 'package:flutter/material.dart';
import 'package:review/domain/entities/review_entity.dart';
import 'package:review/views/widgets/review_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class ReviewDetailsListBuilder extends StatelessWidget {
  const ReviewDetailsListBuilder({super.key, required this.reviews});

  final List<ReviewEntity> reviews;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<ReviewEntity>(
      child: Column(
        children: reviews
            .map((ReviewEntity review) => ReviewDetailsListItem(review: review))
            .toList(),
      ),
    );
  }
}
