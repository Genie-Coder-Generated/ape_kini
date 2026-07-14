import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:review/constants/review_txt_const.dart';

import 'review_details_app_bar_action_list.dart';

class ReviewDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const ReviewDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: ReviewTxtConst.reviewDetails,
      actions: reviewDetailsAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
