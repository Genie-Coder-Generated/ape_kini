import 'package:app_constants/constants/image_path_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:revenue/domain/entities/revenue_entity.dart';
import 'package:revenue/view_models/revenue_selection_cubit/revenue_selection_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

import 'package:reusable_app_bar/views/widgets/avatar_title_sub_title_builder.dart';

class RevenueDetailsProfileBuilder extends StatelessWidget {
  const RevenueDetailsProfileBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RevenueSelectionCubit, RevenueSelectionState>(
        builder: (context, selectionState) {
      final RevenueEntity? revenue = selectionState is RevenueSelected
          ? selectionState.revenueEntity
          : null;

      return ProfileHeader(
        avatarRadius: 25,
        titleTxtStyle: AppTextStyles.white16,
      );
    });
  }
}
