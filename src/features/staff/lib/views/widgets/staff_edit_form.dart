import 'package:flutter/material.dart';
import 'package:staff/constants/staff_txt_const.dart';
import 'staff_text_field.dart';
import 'staff_form_submit_button.dart';
import 'package:staff/domain/entities/staff_entity.dart';
import 'package:staff/view_models/edit_staff_cubit/edit_staff_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:staff/views/widgets/staff_image_picker.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

class StaffEditForm extends StatelessWidget {
  const StaffEditForm({super.key, this.staff});

  final StaffEntity? staff;

  @override
  Widget build(BuildContext context) {
    final editStaffCubit = context.read<EditStaffCubit>();
    final formKey = editStaffCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditStaffCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editStaffCubit.state.isUpdate || staff?.userId != null
                  ? StaffTxtConst.updateStaff
                  : StaffTxtConst.newStaff,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- Staff Img Url Picker -------
            StaffImagePicker(
              imgUrl: staff?.imgUrl,
              onChanged:
                  context.read<EditStaffCubit>().imgUrlFieldCubit.selectImage,
            ),

            // ----- Staff Name input Field -------
            StaffTextField(
              labelText: StaffTxtConst.staffName,
              hintText: StaffTxtConst.enterStaffName,
              fieldCubit: editStaffCubit.nameFieldCubit,
              keyboardType: TextInputType.name,
            ),

            // ----- Staff Email input Field -------
            StaffTextField(
              labelText: StaffTxtConst.staffEmail,
              hintText: StaffTxtConst.enterStaffEmail,
              fieldCubit: editStaffCubit.emailFieldCubit,
              keyboardType: TextInputType.emailAddress,
            ),

            // ----- Staff Phone input Field -------
            StaffTextField(
              labelText: StaffTxtConst.staffPhone,
              hintText: StaffTxtConst.enterStaffPhone,
              fieldCubit: editStaffCubit.phoneFieldCubit,
              keyboardType: TextInputType.phone,
            ),

            // ----- Staff Rating input Field -------
            StaffTextField(
              labelText: StaffTxtConst.staffRating,
              hintText: StaffTxtConst.enterStaffRating,
              fieldCubit: editStaffCubit.ratingFieldCubit,
            ),

            // ----- Staff Is Online Switch Button -------
            AppSwitchCard(
              title: StaffTxtConst.setStaffIsOnline,
              activeTxt: StaffTxtConst.staffIsOnline,
              disableTxt: StaffTxtConst.staffNotIsOnline,
              onChanged: (bool value) => context
                  .read<EditStaffCubit>()
                  .isOnlineSwitchCubit
                  .onChanged(value),
              initSwitched: context
                  .read<EditStaffCubit>()
                  .isOnlineSwitchCubit
                  .state
                  .value,
            ),

            // ----- Staff Access Permission Can Sell Switch Button -------
            AppSwitchCard(
              title: StaffTxtConst.setStaffAccessPermissionCanSell,
              activeTxt: StaffTxtConst.staffAccessPermissionCanSell,
              disableTxt: StaffTxtConst.staffNotAccessPermissionCanSell,
              onChanged: (bool value) => context
                  .read<EditStaffCubit>()
                  .accessPermissionCanSellSwitchCubit
                  .onChanged(value),
              initSwitched: context
                  .read<EditStaffCubit>()
                  .accessPermissionCanSellSwitchCubit
                  .state
                  .value,
            ),

            // ----- Staff Access Permission Can Approve Orders Switch Button -------
            AppSwitchCard(
              title: StaffTxtConst.setStaffAccessPermissionCanApproveOrders,
              activeTxt: StaffTxtConst.staffAccessPermissionCanApproveOrders,
              disableTxt:
                  StaffTxtConst.staffNotAccessPermissionCanApproveOrders,
              onChanged: (bool value) => context
                  .read<EditStaffCubit>()
                  .accessPermissionCanApproveOrdersSwitchCubit
                  .onChanged(value),
              initSwitched: context
                  .read<EditStaffCubit>()
                  .accessPermissionCanApproveOrdersSwitchCubit
                  .state
                  .value,
            ),

            // ----- Staff Access Permission Can View Reports Switch Button -------
            AppSwitchCard(
              title: StaffTxtConst.setStaffAccessPermissionCanViewReports,
              activeTxt: StaffTxtConst.staffAccessPermissionCanViewReports,
              disableTxt: StaffTxtConst.staffNotAccessPermissionCanViewReports,
              onChanged: (bool value) => context
                  .read<EditStaffCubit>()
                  .accessPermissionCanViewReportsSwitchCubit
                  .onChanged(value),
              initSwitched: context
                  .read<EditStaffCubit>()
                  .accessPermissionCanViewReportsSwitchCubit
                  .state
                  .value,
            ),

            // ----- Staff Access Permission Can Manage Staff Switch Button -------
            AppSwitchCard(
              title: StaffTxtConst.setStaffAccessPermissionCanManageStaff,
              activeTxt: StaffTxtConst.staffAccessPermissionCanManageStaff,
              disableTxt: StaffTxtConst.staffNotAccessPermissionCanManageStaff,
              onChanged: (bool value) => context
                  .read<EditStaffCubit>()
                  .accessPermissionCanManageStaffSwitchCubit
                  .onChanged(value),
              initSwitched: context
                  .read<EditStaffCubit>()
                  .accessPermissionCanManageStaffSwitchCubit
                  .state
                  .value,
            ),

            const SizedBox(height: 8),

            StaffFormSubmitButton(staffId: staff?.userId),
          ],
        ),
      ),
    );
  }
}
