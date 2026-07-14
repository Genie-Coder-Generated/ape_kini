import 'package:flutter/material.dart';
import 'package:review/domain/entities/review_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:review/views/widgets/review_list_item.dart';

class ReviewListBuilder extends StatelessWidget {
  const ReviewListBuilder({super.key, required this.reviews});

  final List<ReviewEntity> reviews;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<ReviewEntity>(
      listData: reviews,
      child: (ReviewEntity review) => ReviewListItem(review: review),
    );
  }
}
