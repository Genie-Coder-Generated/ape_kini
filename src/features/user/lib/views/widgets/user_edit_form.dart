import 'package:flutter/material.dart';
import 'package:user/constants/user_txt_const.dart';
import 'user_text_field.dart';
import 'user_form_submit_button.dart';
import 'package:user/domain/entities/user_entity.dart';
import 'package:user/view_models/edit_user_cubit/edit_user_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:location_reader/views/widgets/location_picker.dart';

import 'package:user/views/widgets/user_image_picker.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class UserEditForm extends StatelessWidget {
  const UserEditForm({super.key, this.user});

  final UserEntity? user;

  @override
  Widget build(BuildContext context) {
    final editUserCubit = context.read<EditUserCubit>();
    final formKey = editUserCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditUserCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editUserCubit.state.isUpdate || user?.uid != null
                  ? UserTxtConst.updateUser
                  : UserTxtConst.newUser,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- User Avatar Url Picker -------
            UserImagePicker(
              imgUrl: user?.avatarUrl,
              onChanged:
                  context.read<EditUserCubit>().avatarUrlFieldCubit.selectImage,
            ),

            // ----- User Name input Field -------
            UserTextField(
              labelText: UserTxtConst.userName,
              hintText: UserTxtConst.enterUserName,
              fieldCubit: editUserCubit.nameFieldCubit,
              keyboardType: TextInputType.name,
            ),

            // ----- User Preferred Language input Field -------
            UserTextField(
              labelText: UserTxtConst.userPreferredLanguage,
              hintText: UserTxtConst.enterUserPreferredLanguage,
              fieldCubit: editUserCubit.preferredLanguageFieldCubit,
            ),

            // ----- User Email input Field -------
            UserTextField(
              labelText: UserTxtConst.userEmail,
              hintText: UserTxtConst.enterUserEmail,
              fieldCubit: editUserCubit.emailFieldCubit,
              keyboardType: TextInputType.emailAddress,
            ),

            // ----- User Mobile input Field -------
            UserTextField(
              labelText: UserTxtConst.userMobile,
              hintText: UserTxtConst.enterUserMobile,
              fieldCubit: editUserCubit.mobileFieldCubit,
              keyboardType: TextInputType.phone,
            ),

            // ----- User Total Purchases input Field -------
            UserTextField(
              labelText: UserTxtConst.userTotalPurchases,
              hintText: UserTxtConst.enterUserTotalPurchases,
              fieldCubit: editUserCubit.totalPurchasesFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- User Total Sales input Field -------
            UserTextField(
              labelText: UserTxtConst.userTotalSales,
              hintText: UserTxtConst.enterUserTotalSales,
              fieldCubit: editUserCubit.totalSalesFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- User Is Active Switch Button -------
            AppSwitchCard(
              title: UserTxtConst.setUserIsActive,
              activeTxt: UserTxtConst.userIsActive,
              disableTxt: UserTxtConst.userNotIsActive,
              onChanged: (bool value) => context
                  .read<EditUserCubit>()
                  .isActiveSwitchCubit
                  .onChanged(value),
              initSwitched:
                  context.read<EditUserCubit>().isActiveSwitchCubit.state.value,
            ),

            // ----- User Is Blocked Switch Button -------
            AppSwitchCard(
              title: UserTxtConst.setUserIsBlocked,
              activeTxt: UserTxtConst.userIsBlocked,
              disableTxt: UserTxtConst.userNotIsBlocked,
              onChanged: (bool value) => context
                  .read<EditUserCubit>()
                  .isBlockedSwitchCubit
                  .onChanged(value),
              initSwitched: context
                  .read<EditUserCubit>()
                  .isBlockedSwitchCubit
                  .state
                  .value,
            ),

            // Pick current location
            const LocationPicker(),

            const SizedBox(height: 8),

            UserFormSubmitButton(userId: user?.uid),
          ],
        ),
      ),
    );
  }
}
