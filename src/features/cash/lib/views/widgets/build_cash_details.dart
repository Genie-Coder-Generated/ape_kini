import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cash/domain/entities/cash_entity.dart';
import 'package:cash/view_models/cash_selection_cubit/cash_selection_cubit.dart';
import 'package:cash/view_models/edit_cash_cubit/edit_cash_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:cash/constants/cash_txt_const.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class BuildCashDetails extends StatelessWidget {
  const BuildCashDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CashSelectionCubit, CashSelectionState>(
      builder: (context, state) {
        if (state is CashSelected) {
          final CashEntity cash = state.cashEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- Cash Notes Info -------
              Text(cash.notes ?? 'No notes Available',
                  style: AppTextStyles.titleLarge),

              // ----- Cash ClosingBalance Info -------
              Text(cash.closingBalance.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Cash Date Date Time Picker -------
              // ---- todo! make CashDatePicker widget
              AppDatePicker(
                cubit: context.read<EditCashCubit>().dateFieldCubit,
                labelText: 'Select Date',
                placeholderText: 'Tap to pick Date',
                formatter: DateFormat('yyyy-MM-dd'),
              ),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No cash selected.');
        }
      },
    );
  }
}
