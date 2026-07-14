import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:system_announcement/domain/entities/system_announcement_entity.dart';
import 'package:system_announcement/view_models/system_announcement_selection_cubit/system_announcement_selection_cubit.dart';
import 'package:system_announcement/view_models/edit_system_announcement_cubit/edit_system_announcement_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:system_announcement/constants/system_announcement_txt_const.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class BuildSystemAnnouncementDetails extends StatelessWidget {
  const BuildSystemAnnouncementDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SystemAnnouncementSelectionCubit,
        SystemAnnouncementSelectionState>(
      builder: (context, state) {
        if (state is SystemAnnouncementSelected) {
          final SystemAnnouncementEntity systemAnnouncement =
              state.systemAnnouncementEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- SystemAnnouncement Title Info -------
              Text(systemAnnouncement.title ?? 'No title Available',
                  style: AppTextStyles.titleLarge),

              // ----- SystemAnnouncement IsActive Switch Button -------
              AppSwitchCard(
                title: SystemAnnouncementTxtConst.setSystemAnnouncementIsActive,
                activeTxt:
                    SystemAnnouncementTxtConst.systemAnnouncementIsActive,
                disableTxt:
                    SystemAnnouncementTxtConst.systemAnnouncementNotIsActive,
                onChanged: (bool isActive) => context
                    .read<EditSystemAnnouncementCubit>()
                    .isActiveSwitchCubit
                    .onChanged(isActive),
                initSwitched: context
                    .read<EditSystemAnnouncementCubit>()
                    .isActiveSwitchCubit
                    .state
                    .value,
              ),

              // ----- SystemAnnouncement StartAt Date Time Picker -------
              // ---- todo! make SystemAnnouncementDatePicker widget
              AppDatePicker(
                cubit: context
                    .read<EditSystemAnnouncementCubit>()
                    .startAtFieldCubit,
                labelText: 'Select Start At',
                placeholderText: 'Tap to pick Start At',
                formatter: DateFormat('yyyy-MM-dd'),
              ),

              // ----- SystemAnnouncement EndAt Date Time Picker -------
              // ---- todo! make SystemAnnouncementDatePicker widget
              AppDatePicker(
                cubit:
                    context.read<EditSystemAnnouncementCubit>().endAtFieldCubit,
                labelText: 'Select End At',
                placeholderText: 'Tap to pick End At',
                formatter: DateFormat('yyyy-MM-dd'),
              ),
            ],
          );
        } else {
          return const StateMessageBuilder(
              title: 'No systemAnnouncement selected.');
        }
      },
    );
  }
}
