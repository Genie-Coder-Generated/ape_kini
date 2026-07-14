import 'package:flutter/material.dart';
import 'package:earning/constants/earning_txt_const.dart';
import 'earning_text_field.dart';
import 'earning_form_submit_button.dart';
import 'package:earning/domain/entities/earning_entity.dart';
import 'package:earning/view_models/edit_earning_cubit/edit_earning_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class EarningEditForm extends StatelessWidget {
  const EarningEditForm({super.key, this.earning});

  final EarningEntity? earning;

  @override
  Widget build(BuildContext context) {
    final editEarningCubit = context.read<EditEarningCubit>();
    final formKey = editEarningCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditEarningCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editEarningCubit.state.isUpdate || earning?.id != null
                  ? EarningTxtConst.updateEarning
                  : EarningTxtConst.newEarning,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- Earning Amount input Field -------
            EarningTextField(
              labelText: EarningTxtConst.earningAmount,
              hintText: EarningTxtConst.enterEarningAmount,
              fieldCubit: editEarningCubit.amountFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Earning Processed At Date Time Picker -------
            AppDatePicker(
              cubit: context.read<EditEarningCubit>().processedAtFieldCubit,
              labelText: 'Select Processed At',
              placeholderText: 'Tap to pick Processed At',
              formatter: DateFormat('yyyy-MM-dd'),
            ),

            const SizedBox(height: 8),

            EarningFormSubmitButton(earningId: earning?.id),
          ],
        ),
      ),
    );
  }
}
