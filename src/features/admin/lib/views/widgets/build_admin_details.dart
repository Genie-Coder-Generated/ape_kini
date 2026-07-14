import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:admin/domain/entities/admin_entity.dart';
import 'package:admin/view_models/admin_selection_cubit/admin_selection_cubit.dart';
import 'package:admin/view_models/edit_admin_cubit/edit_admin_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:admin/constants/admin_txt_const.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'admin_image_picker.dart';

class BuildAdminDetails extends StatelessWidget {
  const BuildAdminDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AdminSelectionCubit, AdminSelectionState>(
      builder: (context, state) {
        if (state is AdminSelected) {
          final AdminEntity admin = state.adminEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- Admin ImgUrl -------
              if (admin.imgUrl == null) AdminImagePicker(imgUrl: admin.imgUrl),
              if (admin.imgUrl != null)
                AppCircleAvatar(imageSource: admin.imgUrl, radius: 100),

              // ----- Admin Name Info -------
              Text(admin.name ?? 'No name Available',
                  style: AppTextStyles.titleLarge),

              // ----- Admin IsAvailable Switch Button -------
              AppSwitchCard(
                title: AdminTxtConst.setAdminIsAvailable,
                activeTxt: AdminTxtConst.adminIsAvailable,
                disableTxt: AdminTxtConst.adminNotIsAvailable,
                onChanged: (bool isAvailable) => context
                    .read<EditAdminCubit>()
                    .isAvailableSwitchCubit
                    .onChanged(isAvailable),
                initSwitched: context
                    .read<EditAdminCubit>()
                    .isAvailableSwitchCubit
                    .state
                    .value,
              ),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No admin selected.');
        }
      },
    );
  }
}
