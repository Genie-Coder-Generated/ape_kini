import 'package:flutter/material.dart';
import 'package:shift/constants/shift_txt_const.dart';
import 'shift_text_field.dart';
import 'shift_form_submit_button.dart';
import 'package:shift/domain/entities/shift_entity.dart';
import 'package:shift/view_models/edit_shift_cubit/edit_shift_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class ShiftEditForm extends StatelessWidget {
  const ShiftEditForm({super.key, this.shift});

  final ShiftEntity? shift;

  @override
  Widget build(BuildContext context) {
    final editShiftCubit = context.read<EditShiftCubit>();
    final formKey = editShiftCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditShiftCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editShiftCubit.state.isUpdate || shift?.id != null
                  ? ShiftTxtConst.updateShift
                  : ShiftTxtConst.newShift,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- Shift Zone input Field -------
            ShiftTextField(
              labelText: ShiftTxtConst.shiftZone,
              hintText: ShiftTxtConst.enterShiftZone,
              fieldCubit: editShiftCubit.zoneFieldCubit,
            ),

            // ----- Shift Total Deliveries input Field -------
            ShiftTextField(
              labelText: ShiftTxtConst.shiftTotalDeliveries,
              hintText: ShiftTxtConst.enterShiftTotalDeliveries,
              fieldCubit: editShiftCubit.totalDeliveriesFieldCubit,
            ),

            // ----- Shift Total Earnings input Field -------
            ShiftTextField(
              labelText: ShiftTxtConst.shiftTotalEarnings,
              hintText: ShiftTxtConst.enterShiftTotalEarnings,
              fieldCubit: editShiftCubit.totalEarningsFieldCubit,
            ),

            // ----- Shift Total Hours input Field -------
            ShiftTextField(
              labelText: ShiftTxtConst.shiftTotalHours,
              hintText: ShiftTxtConst.enterShiftTotalHours,
              fieldCubit: editShiftCubit.totalHoursFieldCubit,
            ),

            // ----- Shift Shift Date Date Time Picker -------
            AppDatePicker(
              cubit: context.read<EditShiftCubit>().shiftDateFieldCubit,
              labelText: 'Select Shift Date',
              placeholderText: 'Tap to pick Shift Date',
              formatter: DateFormat('yyyy-MM-dd'),
            ),

            // ----- Shift Start Time Date Time Picker -------
            AppDatePicker(
              cubit: context.read<EditShiftCubit>().startTimeFieldCubit,
              labelText: 'Select Start Time',
              placeholderText: 'Tap to pick Start Time',
              formatter: DateFormat('yyyy-MM-dd'),
            ),

            // ----- Shift End Time Date Time Picker -------
            AppDatePicker(
              cubit: context.read<EditShiftCubit>().endTimeFieldCubit,
              labelText: 'Select End Time',
              placeholderText: 'Tap to pick End Time',
              formatter: DateFormat('yyyy-MM-dd'),
            ),

            const SizedBox(height: 8),

            ShiftFormSubmitButton(shiftId: shift?.id),
          ],
        ),
      ),
    );
  }
}
