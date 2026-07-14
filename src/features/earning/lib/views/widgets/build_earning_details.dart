import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:earning/domain/entities/earning_entity.dart';
import 'package:earning/view_models/earning_selection_cubit/earning_selection_cubit.dart';
import 'package:earning/view_models/edit_earning_cubit/edit_earning_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:earning/constants/earning_txt_const.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class BuildEarningDetails extends StatelessWidget {
  const BuildEarningDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EarningSelectionCubit, EarningSelectionState>(
      builder: (context, state) {
        if (state is EarningSelected) {
          final EarningEntity earning = state.earningEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- Earning Amount Info -------
              Text(earning.amount.toString(), style: AppTextStyles.titleLarge),

              // ----- Earning ProcessedAt Date Time Picker -------
              // ---- todo! make EarningDatePicker widget
              AppDatePicker(
                cubit: context.read<EditEarningCubit>().processedAtFieldCubit,
                labelText: 'Select Processed At',
                placeholderText: 'Tap to pick Processed At',
                formatter: DateFormat('yyyy-MM-dd'),
              ),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No earning selected.');
        }
      },
    );
  }
}
