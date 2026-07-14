import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notification/domain/entities/notification_entity.dart';
import 'package:notification/view_models/notification_selection_cubit/notification_selection_cubit.dart';
import 'package:notification/view_models/edit_notification_cubit/edit_notification_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:notification/constants/notification_txt_const.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'notification_image_picker.dart';

class BuildNotificationDetails extends StatelessWidget {
  const BuildNotificationDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotificationSelectionCubit, NotificationSelectionState>(
      builder: (context, state) {
        if (state is NotificationSelected) {
          final NotificationEntity notification = state.notificationEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- Notification ImgUrl -------
              if (notification.imgUrl == null)
                NotificationImagePicker(imgUrl: notification.imgUrl),
              if (notification.imgUrl != null)
                AppCircleAvatar(imageSource: notification.imgUrl, radius: 100),

              // ----- Notification Title Info -------
              Text(notification.title ?? 'No title Available',
                  style: AppTextStyles.titleLarge),

              // ----- Notification Message Info -------
              Text(notification.message ?? 'No message Available',
                  style: AppTextStyles.titleLarge),

              // ----- Notification IsRead Switch Button -------
              AppSwitchCard(
                title: NotificationTxtConst.setNotificationIsRead,
                activeTxt: NotificationTxtConst.notificationIsRead,
                disableTxt: NotificationTxtConst.notificationNotIsRead,
                onChanged: (bool isRead) => context
                    .read<EditNotificationCubit>()
                    .isReadSwitchCubit
                    .onChanged(isRead),
                initSwitched: context
                    .read<EditNotificationCubit>()
                    .isReadSwitchCubit
                    .state
                    .value,
              ),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No notification selected.');
        }
      },
    );
  }
}
