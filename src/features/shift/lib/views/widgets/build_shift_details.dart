import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shift/domain/entities/shift_entity.dart';
import 'package:shift/view_models/shift_selection_cubit/shift_selection_cubit.dart';
import 'package:shift/view_models/edit_shift_cubit/edit_shift_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:shift/constants/shift_txt_const.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class BuildShiftDetails extends StatelessWidget {
  const BuildShiftDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ShiftSelectionCubit, ShiftSelectionState>(
      builder: (context, state) {
        if (state is ShiftSelected) {
          final ShiftEntity shift = state.shiftEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- Shift Zone Info -------
              Text(shift.zone ?? 'No zone Available',
                  style: AppTextStyles.titleLarge),

              // ----- Shift TotalDeliveries Info -------
              Text(shift.totalDeliveries.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Shift TotalEarnings Info -------
              Text(shift.totalEarnings.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Shift TotalHours Info -------
              Text(shift.totalHours.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Shift ShiftDate Date Time Picker -------
              // ---- todo! make ShiftDatePicker widget
              AppDatePicker(
                cubit: context.read<EditShiftCubit>().shiftDateFieldCubit,
                labelText: 'Select Shift Date',
                placeholderText: 'Tap to pick Shift Date',
                formatter: DateFormat('yyyy-MM-dd'),
              ),

              // ----- Shift StartTime Date Time Picker -------
              // ---- todo! make ShiftDatePicker widget
              AppDatePicker(
                cubit: context.read<EditShiftCubit>().startTimeFieldCubit,
                labelText: 'Select Start Time',
                placeholderText: 'Tap to pick Start Time',
                formatter: DateFormat('yyyy-MM-dd'),
              ),

              // ----- Shift EndTime Date Time Picker -------
              // ---- todo! make ShiftDatePicker widget
              AppDatePicker(
                cubit: context.read<EditShiftCubit>().endTimeFieldCubit,
                labelText: 'Select End Time',
                placeholderText: 'Tap to pick End Time',
                formatter: DateFormat('yyyy-MM-dd'),
              ),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No shift selected.');
        }
      },
    );
  }
}
