import 'package:flutter/material.dart';
import 'package:notification/constants/notification_txt_const.dart';
import 'notification_text_field.dart';
import 'notification_form_submit_button.dart';
import 'package:notification/domain/entities/notification_entity.dart';
import 'package:notification/view_models/edit_notification_cubit/edit_notification_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:notification/views/widgets/notification_image_picker.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class NotificationEditForm extends StatelessWidget {
  const NotificationEditForm({super.key, this.notification});

  final NotificationEntity? notification;

  @override
  Widget build(BuildContext context) {
    final editNotificationCubit = context.read<EditNotificationCubit>();
    final formKey = editNotificationCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditNotificationCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editNotificationCubit.state.isUpdate || notification?.id != null
                  ? NotificationTxtConst.updateNotification
                  : NotificationTxtConst.newNotification,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- Notification Img Url Picker -------
            NotificationImagePicker(
              imgUrl: notification?.imgUrl,
              onChanged: context
                  .read<EditNotificationCubit>()
                  .imgUrlFieldCubit
                  .selectImage,
            ),

            // ----- Notification Title input Field -------
            NotificationTextField(
              labelText: NotificationTxtConst.notificationTitle,
              hintText: NotificationTxtConst.enterNotificationTitle,
              fieldCubit: editNotificationCubit.titleFieldCubit,
            ),

            // ----- Notification Message input Field -------
            NotificationTextField(
              labelText: NotificationTxtConst.notificationMessage,
              hintText: NotificationTxtConst.enterNotificationMessage,
              fieldCubit: editNotificationCubit.messageFieldCubit,
            ),

            // ----- Notification Is Read Switch Button -------
            AppSwitchCard(
              title: NotificationTxtConst.setNotificationIsRead,
              activeTxt: NotificationTxtConst.notificationIsRead,
              disableTxt: NotificationTxtConst.notificationNotIsRead,
              onChanged: (bool value) => context
                  .read<EditNotificationCubit>()
                  .isReadSwitchCubit
                  .onChanged(value),
              initSwitched: context
                  .read<EditNotificationCubit>()
                  .isReadSwitchCubit
                  .state
                  .value,
            ),

            // ----- Notification Shop ID input Field -------
            NotificationTextField(
              labelText: NotificationTxtConst.notificationShopId,
              hintText: NotificationTxtConst.enterNotificationShopId,
              fieldCubit: editNotificationCubit.shopIdFieldCubit,
            ),

            // ----- Notification Shop Name input Field -------
            NotificationTextField(
              labelText: NotificationTxtConst.notificationShopName,
              hintText: NotificationTxtConst.enterNotificationShopName,
              fieldCubit: editNotificationCubit.shopNameFieldCubit,
            ),

            // ----- Notification Shop Img Url input Field -------
            NotificationTextField(
              labelText: NotificationTxtConst.notificationShopImgUrl,
              hintText: NotificationTxtConst.enterNotificationShopImgUrl,
              fieldCubit: editNotificationCubit.shopImgUrlFieldCubit,
            ),

            const SizedBox(height: 8),

            NotificationFormSubmitButton(notificationId: notification?.id),
          ],
        ),
      ),
    );
  }
}
