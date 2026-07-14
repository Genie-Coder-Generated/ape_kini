import 'package:flutter/material.dart';
import 'package:branch/constants/branch_txt_const.dart';
import 'branch_text_field.dart';
import 'branch_form_submit_button.dart';
import 'package:branch/domain/entities/branch_entity.dart';
import 'package:branch/view_models/edit_branch_cubit/edit_branch_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

class BranchEditForm extends StatelessWidget {
  const BranchEditForm({super.key, this.branch});

  final BranchEntity? branch;

  @override
  Widget build(BuildContext context) {
    final editBranchCubit = context.read<EditBranchCubit>();
    final formKey = editBranchCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditBranchCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editBranchCubit.state.isUpdate || branch?.id != null
                  ? BranchTxtConst.updateBranch
                  : BranchTxtConst.newBranch,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- Branch Branch Name input Field -------
            BranchTextField(
              labelText: BranchTxtConst.branchBranchName,
              hintText: BranchTxtConst.enterBranchBranchName,
              fieldCubit: editBranchCubit.branchNameFieldCubit,
              keyboardType: TextInputType.name,
            ),

            // ----- Branch Branch Code input Field -------
            BranchTextField(
              labelText: BranchTxtConst.branchBranchCode,
              hintText: BranchTxtConst.enterBranchBranchCode,
              fieldCubit: editBranchCubit.branchCodeFieldCubit,
            ),

            // ----- Branch Phone input Field -------
            BranchTextField(
              labelText: BranchTxtConst.branchPhone,
              hintText: BranchTxtConst.enterBranchPhone,
              fieldCubit: editBranchCubit.phoneFieldCubit,
              keyboardType: TextInputType.phone,
            ),

            // ----- Branch Is Main Branch Switch Button -------
            AppSwitchCard(
              title: BranchTxtConst.setBranchIsMainBranch,
              activeTxt: BranchTxtConst.branchIsMainBranch,
              disableTxt: BranchTxtConst.branchNotIsMainBranch,
              onChanged: (bool value) => context
                  .read<EditBranchCubit>()
                  .isMainBranchSwitchCubit
                  .onChanged(value),
              initSwitched: context
                  .read<EditBranchCubit>()
                  .isMainBranchSwitchCubit
                  .state
                  .value,
            ),

            // ----- Branch Address Street input Field -------
            BranchTextField(
              labelText: BranchTxtConst.branchAddressStreet,
              hintText: BranchTxtConst.enterBranchAddressStreet,
              fieldCubit: editBranchCubit.addressStreetFieldCubit,
            ),

            // ----- Branch Address City input Field -------
            BranchTextField(
              labelText: BranchTxtConst.branchAddressCity,
              hintText: BranchTxtConst.enterBranchAddressCity,
              fieldCubit: editBranchCubit.addressCityFieldCubit,
            ),

            // ----- Branch Address Area input Field -------
            BranchTextField(
              labelText: BranchTxtConst.branchAddressArea,
              hintText: BranchTxtConst.enterBranchAddressArea,
              fieldCubit: editBranchCubit.addressAreaFieldCubit,
            ),

            // ----- Branch Manager ID input Field -------
            BranchTextField(
              labelText: BranchTxtConst.branchManagerId,
              hintText: BranchTxtConst.enterBranchManagerId,
              fieldCubit: editBranchCubit.managerIdFieldCubit,
            ),

            // ----- Branch Manager Name input Field -------
            BranchTextField(
              labelText: BranchTxtConst.branchManagerName,
              hintText: BranchTxtConst.enterBranchManagerName,
              fieldCubit: editBranchCubit.managerNameFieldCubit,
            ),

            // ----- Branch Manager Img Url input Field -------
            BranchTextField(
              labelText: BranchTxtConst.branchManagerImgUrl,
              hintText: BranchTxtConst.enterBranchManagerImgUrl,
              fieldCubit: editBranchCubit.managerImgUrlFieldCubit,
            ),

            // ----- Branch Operating Hours Day input Field -------
            BranchTextField(
              labelText: BranchTxtConst.branchOperatingHoursDay,
              hintText: BranchTxtConst.enterBranchOperatingHoursDay,
              fieldCubit: editBranchCubit.operatingHoursDayFieldCubit,
            ),

            // ----- Branch Operating Hours Open Time input Field -------
            BranchTextField(
              labelText: BranchTxtConst.branchOperatingHoursOpenTime,
              hintText: BranchTxtConst.enterBranchOperatingHoursOpenTime,
              fieldCubit: editBranchCubit.operatingHoursOpenTimeFieldCubit,
            ),

            // ----- Branch Operating Hours Close Time input Field -------
            BranchTextField(
              labelText: BranchTxtConst.branchOperatingHoursCloseTime,
              hintText: BranchTxtConst.enterBranchOperatingHoursCloseTime,
              fieldCubit: editBranchCubit.operatingHoursCloseTimeFieldCubit,
            ),

            // ----- Branch Operating Hours Is Closed Switch Button -------
            AppSwitchCard(
              title: BranchTxtConst.setBranchOperatingHoursIsClosed,
              activeTxt: BranchTxtConst.branchOperatingHoursIsClosed,
              disableTxt: BranchTxtConst.branchNotOperatingHoursIsClosed,
              onChanged: (bool value) => context
                  .read<EditBranchCubit>()
                  .operatingHoursIsClosedSwitchCubit
                  .onChanged(value),
              initSwitched: context
                  .read<EditBranchCubit>()
                  .operatingHoursIsClosedSwitchCubit
                  .state
                  .value,
            ),

            const SizedBox(height: 8),

            BranchFormSubmitButton(branchId: branch?.id),
          ],
        ),
      ),
    );
  }
}
