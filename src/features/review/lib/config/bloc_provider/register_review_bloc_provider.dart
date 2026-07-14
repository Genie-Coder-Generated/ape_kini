import 'package:review/view_models/review_list_cubit/review_list_cubit.dart';
import 'package:review/view_models/review_selection_cubit/review_selection_cubit.dart';
import 'package:review/view_models/edit_review_cubit/edit_review_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:review/review.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:review/view_models/save_review_list_cubit/save_review_list_cubit.dart';



abstract final class ReviewBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- Review Bloc Provider ------
    BlocProvider<ReviewSelectionCubit>.value(
      value: sl<ReviewSelectionCubit>(),
    ),
    BlocProvider<EditReviewCubit>(
      create: (BuildContext context) => sl<EditReviewCubit>(),
    ),
    BlocProvider<ReviewListCubit>(
      create: (BuildContext context) => sl<ReviewListCubit>(),
    ),
    BlocProvider<SaveReviewListCubit>(
      create: (BuildContext context) => sl<SaveReviewListCubit>(),
    ),
    
  ];
}