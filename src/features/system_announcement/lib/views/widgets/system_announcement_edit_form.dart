import 'package:flutter/material.dart';
import 'package:system_announcement/constants/system_announcement_txt_const.dart';
import 'system_announcement_text_field.dart';
import 'system_announcement_form_submit_button.dart';
import 'package:system_announcement/domain/entities/system_announcement_entity.dart';
import 'package:system_announcement/view_models/edit_system_announcement_cubit/edit_system_announcement_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class SystemAnnouncementEditForm extends StatelessWidget {
  const SystemAnnouncementEditForm({super.key, this.systemAnnouncement});

  final SystemAnnouncementEntity? systemAnnouncement;

  @override
  Widget build(BuildContext context) {
    final editSystemAnnouncementCubit =
        context.read<EditSystemAnnouncementCubit>();
    final formKey = editSystemAnnouncementCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditSystemAnnouncementCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editSystemAnnouncementCubit.state.isUpdate ||
                      systemAnnouncement?.id != null
                  ? SystemAnnouncementTxtConst.updateSystemAnnouncement
                  : SystemAnnouncementTxtConst.newSystemAnnouncement,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- SystemAnnouncement Title input Field -------
            SystemAnnouncementTextField(
              labelText: SystemAnnouncementTxtConst.systemAnnouncementTitle,
              hintText: SystemAnnouncementTxtConst.enterSystemAnnouncementTitle,
              fieldCubit: editSystemAnnouncementCubit.titleFieldCubit,
              keyboardType: TextInputType.name,
            ),

            // ----- SystemAnnouncement Is Active Switch Button -------
            AppSwitchCard(
              title: SystemAnnouncementTxtConst.setSystemAnnouncementIsActive,
              activeTxt: SystemAnnouncementTxtConst.systemAnnouncementIsActive,
              disableTxt:
                  SystemAnnouncementTxtConst.systemAnnouncementNotIsActive,
              onChanged: (bool value) => context
                  .read<EditSystemAnnouncementCubit>()
                  .isActiveSwitchCubit
                  .onChanged(value),
              initSwitched: context
                  .read<EditSystemAnnouncementCubit>()
                  .isActiveSwitchCubit
                  .state
                  .value,
            ),

            // ----- SystemAnnouncement Start At Date Time Picker -------
            AppDatePicker(
              cubit:
                  context.read<EditSystemAnnouncementCubit>().startAtFieldCubit,
              labelText: 'Select Start At',
              placeholderText: 'Tap to pick Start At',
              formatter: DateFormat('yyyy-MM-dd'),
            ),

            // ----- SystemAnnouncement End At Date Time Picker -------
            AppDatePicker(
              cubit:
                  context.read<EditSystemAnnouncementCubit>().endAtFieldCubit,
              labelText: 'Select End At',
              placeholderText: 'Tap to pick End At',
              formatter: DateFormat('yyyy-MM-dd'),
            ),

            // ----- SystemAnnouncement Created By ID input Field -------
            SystemAnnouncementTextField(
              labelText:
                  SystemAnnouncementTxtConst.systemAnnouncementCreatedById,
              hintText:
                  SystemAnnouncementTxtConst.enterSystemAnnouncementCreatedById,
              fieldCubit: editSystemAnnouncementCubit.createdByIdFieldCubit,
            ),

            // ----- SystemAnnouncement Created By Name input Field -------
            SystemAnnouncementTextField(
              labelText:
                  SystemAnnouncementTxtConst.systemAnnouncementCreatedByName,
              hintText: SystemAnnouncementTxtConst
                  .enterSystemAnnouncementCreatedByName,
              fieldCubit: editSystemAnnouncementCubit.createdByNameFieldCubit,
            ),

            // ----- SystemAnnouncement Message input Field -------
            SystemAnnouncementTextField(
              labelText: SystemAnnouncementTxtConst.systemAnnouncementMessage,
              hintText:
                  SystemAnnouncementTxtConst.enterSystemAnnouncementMessage,
              fieldCubit: editSystemAnnouncementCubit.messageFieldCubit,
            ),

            const SizedBox(height: 8),

            SystemAnnouncementFormSubmitButton(
                systemAnnouncementId: systemAnnouncement?.id),
          ],
        ),
      ),
    );
  }
}
