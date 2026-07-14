import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:review/views/widgets/create_review_float_btn.dart';

import 'package:review/views/widgets/review_app_bar.dart';

import 'package:review/views/widgets/review_list_loader.dart';

class ReviewScreen extends StatelessWidget {
  const ReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ReviewAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const ReviewListLoader(),
      ),
      floatingActionButton: const CreateReviewFloatBtn(),
    );
  }
}
