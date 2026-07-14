import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user/domain/entities/user_entity.dart';
import 'package:user/view_models/user_selection_cubit/user_selection_cubit.dart';
import 'package:user/view_models/edit_user_cubit/edit_user_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:user/constants/user_txt_const.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'user_image_picker.dart';

class BuildUserDetails extends StatelessWidget {
  const BuildUserDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserSelectionCubit, UserSelectionState>(
      builder: (context, state) {
        if (state is UserSelected) {
          final UserEntity user = state.userEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- User AvatarUrl -------
              if (user.avatarUrl == null)
                UserImagePicker(imgUrl: user.avatarUrl),
              if (user.avatarUrl != null)
                AppCircleAvatar(imageSource: user.avatarUrl, radius: 100),

              // ----- User Name Info -------
              Text(user.name ?? 'No name Available',
                  style: AppTextStyles.titleLarge),

              // ----- User PreferredLanguage Info -------
              Text(user.preferredLanguage ?? 'No preferredLanguage Available',
                  style: AppTextStyles.titleLarge),

              // ----- User TotalPurchases Info -------
              Text(user.totalPurchases.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- User TotalSales Info -------
              Text(user.totalSales.toString(), style: AppTextStyles.titleLarge),

              // ----- User IsActive Switch Button -------
              AppSwitchCard(
                title: UserTxtConst.setUserIsActive,
                activeTxt: UserTxtConst.userIsActive,
                disableTxt: UserTxtConst.userNotIsActive,
                onChanged: (bool isActive) => context
                    .read<EditUserCubit>()
                    .isActiveSwitchCubit
                    .onChanged(isActive),
                initSwitched: context
                    .read<EditUserCubit>()
                    .isActiveSwitchCubit
                    .state
                    .value,
              ),

              // ----- User IsBlocked Switch Button -------
              AppSwitchCard(
                title: UserTxtConst.setUserIsBlocked,
                activeTxt: UserTxtConst.userIsBlocked,
                disableTxt: UserTxtConst.userNotIsBlocked,
                onChanged: (bool isBlocked) => context
                    .read<EditUserCubit>()
                    .isBlockedSwitchCubit
                    .onChanged(isBlocked),
                initSwitched: context
                    .read<EditUserCubit>()
                    .isBlockedSwitchCubit
                    .state
                    .value,
              ),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No user selected.');
        }
      },
    );
  }
}
