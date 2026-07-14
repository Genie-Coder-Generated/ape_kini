import 'package:flutter/material.dart';
import 'package:admin/constants/admin_txt_const.dart';
import 'admin_text_field.dart';
import 'admin_form_submit_button.dart';
import 'package:admin/domain/entities/admin_entity.dart';
import 'package:admin/view_models/edit_admin_cubit/edit_admin_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:admin/views/widgets/admin_image_picker.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class AdminEditForm extends StatelessWidget {
  const AdminEditForm({super.key, this.admin});

  final AdminEntity? admin;

  @override
  Widget build(BuildContext context) {
    final editAdminCubit = context.read<EditAdminCubit>();
    final formKey = editAdminCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditAdminCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editAdminCubit.state.isUpdate || admin?.id != null
                  ? AdminTxtConst.updateAdmin
                  : AdminTxtConst.newAdmin,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- Admin Img Url Picker -------
            AdminImagePicker(
              imgUrl: admin?.imgUrl,
              onChanged:
                  context.read<EditAdminCubit>().imgUrlFieldCubit.selectImage,
            ),

            // ----- Admin Name input Field -------
            AdminTextField(
              labelText: AdminTxtConst.adminName,
              hintText: AdminTxtConst.enterAdminName,
              fieldCubit: editAdminCubit.nameFieldCubit,
              keyboardType: TextInputType.name,
            ),

            // ----- Admin Phone input Field -------
            AdminTextField(
              labelText: AdminTxtConst.adminPhone,
              hintText: AdminTxtConst.enterAdminPhone,
              fieldCubit: editAdminCubit.phoneFieldCubit,
              keyboardType: TextInputType.phone,
            ),

            // ----- Admin Is Available Switch Button -------
            AppSwitchCard(
              title: AdminTxtConst.setAdminIsAvailable,
              activeTxt: AdminTxtConst.adminIsAvailable,
              disableTxt: AdminTxtConst.adminNotIsAvailable,
              onChanged: (bool value) => context
                  .read<EditAdminCubit>()
                  .isAvailableSwitchCubit
                  .onChanged(value),
              initSwitched: context
                  .read<EditAdminCubit>()
                  .isAvailableSwitchCubit
                  .state
                  .value,
            ),

            // ----- Admin Address Street input Field -------
            AdminTextField(
              labelText: AdminTxtConst.adminAddressStreet,
              hintText: AdminTxtConst.enterAdminAddressStreet,
              fieldCubit: editAdminCubit.addressStreetFieldCubit,
            ),

            // ----- Admin Address City input Field -------
            AdminTextField(
              labelText: AdminTxtConst.adminAddressCity,
              hintText: AdminTxtConst.enterAdminAddressCity,
              fieldCubit: editAdminCubit.addressCityFieldCubit,
            ),

            // ----- Admin Address Area input Field -------
            AdminTextField(
              labelText: AdminTxtConst.adminAddressArea,
              hintText: AdminTxtConst.enterAdminAddressArea,
              fieldCubit: editAdminCubit.addressAreaFieldCubit,
            ),

            const SizedBox(height: 8),

            AdminFormSubmitButton(adminId: admin?.id),
          ],
        ),
      ),
    );
  }
}
