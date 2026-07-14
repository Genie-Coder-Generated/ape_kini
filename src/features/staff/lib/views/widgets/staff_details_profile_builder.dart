import 'package:app_constants/constants/image_path_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:staff/domain/entities/staff_entity.dart';
import 'package:staff/view_models/staff_selection_cubit/staff_selection_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

import 'package:reusable_app_bar/views/widgets/avatar_title_sub_title_builder.dart';

class StaffDetailsProfileBuilder extends StatelessWidget {
  const StaffDetailsProfileBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StaffSelectionCubit, StaffSelectionState>(
        builder: (context, selectionState) {
      final StaffEntity? staff =
          selectionState is StaffSelected ? selectionState.staffEntity : null;

      return ProfileHeader(
        avatarRadius: 25,
        titleTxtStyle: AppTextStyles.white16,
      );
    });
  }
}
