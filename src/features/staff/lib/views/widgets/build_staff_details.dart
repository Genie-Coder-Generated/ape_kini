import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:staff/domain/entities/staff_entity.dart';
import 'package:staff/view_models/staff_selection_cubit/staff_selection_cubit.dart';
import 'package:staff/view_models/edit_staff_cubit/edit_staff_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:staff/constants/staff_txt_const.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'staff_image_picker.dart';

class BuildStaffDetails extends StatelessWidget {
  const BuildStaffDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StaffSelectionCubit, StaffSelectionState>(
      builder: (context, state) {
        if (state is StaffSelected) {
          final StaffEntity staff = state.staffEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- Staff ImgUrl -------
              if (staff.imgUrl == null) StaffImagePicker(imgUrl: staff.imgUrl),
              if (staff.imgUrl != null)
                AppCircleAvatar(imageSource: staff.imgUrl, radius: 100),

              // ----- Staff Name Info -------
              Text(staff.name ?? 'No name Available',
                  style: AppTextStyles.titleLarge),

              // ----- Staff Rating Info -------
              Text(staff.rating.toString(), style: AppTextStyles.titleLarge),

              // ----- Staff IsOnline Switch Button -------
              AppSwitchCard(
                title: StaffTxtConst.setStaffIsOnline,
                activeTxt: StaffTxtConst.staffIsOnline,
                disableTxt: StaffTxtConst.staffNotIsOnline,
                onChanged: (bool isOnline) => context
                    .read<EditStaffCubit>()
                    .isOnlineSwitchCubit
                    .onChanged(isOnline),
                initSwitched: context
                    .read<EditStaffCubit>()
                    .isOnlineSwitchCubit
                    .state
                    .value,
              ),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No staff selected.');
        }
      },
    );
  }
}
