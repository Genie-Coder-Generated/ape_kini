import 'package:flutter/material.dart';
import 'package:cash/constants/cash_txt_const.dart';
import 'cash_text_field.dart';
import 'cash_form_submit_button.dart';
import 'package:cash/domain/entities/cash_entity.dart';
import 'package:cash/view_models/edit_cash_cubit/edit_cash_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class CashEditForm extends StatelessWidget {
  const CashEditForm({super.key, this.cash});

  final CashEntity? cash;

  @override
  Widget build(BuildContext context) {
    final editCashCubit = context.read<EditCashCubit>();
    final formKey = editCashCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditCashCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editCashCubit.state.isUpdate || cash?.id != null
                  ? CashTxtConst.updateCash
                  : CashTxtConst.newCash,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- Cash Notes input Field -------
            CashTextField(
              labelText: CashTxtConst.cashNotes,
              hintText: CashTxtConst.enterCashNotes,
              fieldCubit: editCashCubit.notesFieldCubit,
            ),

            // ----- Cash Closing Balance input Field -------
            CashTextField(
              labelText: CashTxtConst.cashClosingBalance,
              hintText: CashTxtConst.enterCashClosingBalance,
              fieldCubit: editCashCubit.closingBalanceFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Cash Date Date Time Picker -------
            AppDatePicker(
              cubit: context.read<EditCashCubit>().dateFieldCubit,
              labelText: 'Select Date',
              placeholderText: 'Tap to pick Date',
              formatter: DateFormat('yyyy-MM-dd'),
            ),

            const SizedBox(height: 8),

            CashFormSubmitButton(cashId: cash?.id),
          ],
        ),
      ),
    );
  }
}
